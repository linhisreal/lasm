--!strict
-- The AVX-512 operations generated code doesn't do inline. State is only in the caller's words:
-- vectors come as 32-bit words, low first, and masks as two words.
local Avx512Float = require("./Avx512Float")
local Float = require("./Float")
local Int64 = require("./Int64")

type Lane = Avx512Float.Lane
type Method = (...number) -> ...number

--- Methods by name. Operations by lane take the number of lanes, an immediate and a control word,
--- then their sources, and return the result's words and the exceptions raised.
export type Avx512 = { [string]: Method }

local TWO_32 = 4294967296
local TWO_31 = 2147483648
local MAX = 0xFFFFFFFF

local band, bor, bxor, btest = bit32.band, bit32.bor, bit32.bxor, bit32.btest
local extract, lshift, rshift = bit32.extract, bit32.lshift, bit32.rshift

-- Element `i` of the vector whose words start at `t[from + 1]`.
local function get(t: { number }, from: number, bits: number, i: number): (number, number)
	if bits == 32 then
		return t[from + i + 1], 0
	elseif bits == 64 then
		return t[from + 2 * i + 1], t[from + 2 * i + 2]
	end
	local per = 32 // bits
	return extract(t[from + i // per + 1], i % per * bits, bits), 0
end

local function put(t: { number }, bits: number, i: number, lo: number, hi: number)
	if bits == 32 then
		t[i + 1] = lo
	elseif bits == 64 then
		t[2 * i + 1], t[2 * i + 2] = lo, hi
	else
		local per = 32 // bits
		local word = i // per + 1
		t[word] = (if i % per == 0 then 0 else t[word]) + lo * 2 ^ (i % per * bits)
	end
end

local function wordsOf(n: number, bits: number): number
	return math.max(1, math.ceil(n * bits / 32))
end

local function bitOf(lo: number, hi: number, i: number): boolean
	return if i < 32 then btest(lo, lshift(1, i)) else btest(hi, lshift(1, i - 32))
end

-- Runs `f` on each lane of up to three sources of the given widths.
local function lanewise(f: Lane, sources: { number }, to: number): Method
	local a, b, c = sources[1], sources[2] or 0, sources[3] or 0
	return function(n: number, imm: number, word: number, ...: number): ...number
		local t = { ... }
		local out = table.create(17, 0)
		local flags = 0
		local second = wordsOf(n, a)
		local third = second + (if b > 0 then wordsOf(n, b) else 0)
		for i = 0, n - 1 do
			local alo, ahi = get(t, 0, a, i)
			local blo, bhi, clo, chi = 0, 0, 0, 0
			if b > 0 then
				blo, bhi = get(t, second, b, i)
				if c > 0 then
					clo, chi = get(t, third, c, i)
				end
			end
			local lo, hi, raised = f(imm, word, alo, ahi, blo, bhi, clo, chi)
			put(out, to, i, lo, hi)
			flags = bor(flags, raised)
		end
		local words = wordsOf(n, to)
		out[words + 1] = flags
		return table.unpack(out, 1, words + 1)
	end
end

-- Gives a mask instead: one bit a lane.
local function testing(f: Lane, bits: number): Method
	return function(n: number, imm: number, word: number, ...: number): ...number
		local t = { ... }
		local second = wordsOf(n, bits)
		local two = #t > second
		local masks = { 0, 0 }
		local flags = 0
		for i = 0, n - 1 do
			local alo, ahi = get(t, 0, bits, i)
			local blo, bhi = 0, 0
			if two then
				blo, bhi = get(t, second, bits, i)
			end
			local on, _, raised = f(imm, word, alo, ahi, blo, bhi, 0, 0)
			if on ~= 0 then
				masks[i // 32 + 1] += lshift(1, i % 32)
			end
			flags = bor(flags, raised)
		end
		return masks[1], masks[2], flags
	end
end

local function less(alo: number, ahi: number, blo: number, bhi: number): boolean
	return if ahi == bhi then alo < blo else ahi < bhi
end

local function plain(f: (number, number, number, number, number) -> (number, number)): Lane
	return function(imm, _, alo, ahi, blo, bhi)
		local lo, hi = f(alo, ahi, blo, bhi, imm)
		return lo, hi, 0
	end
end

local function signed(x: number, bits: number): number
	return if x >= 2 ^ (bits - 1) then x - 2 ^ bits else x
end

-- Shifts `hi:lo`, two elements of `bits` bits, and keeps one: the top for a left shift.
local function funnel(
	left: boolean,
	bits: number,
	first: { number },
	second: { number },
	by: number
): (number, number)
	by %= bits
	if by == 0 then
		return first[1], first[2]
	elseif bits == 64 then
		if left then
			local lo, hi = Int64.shl(first[1], first[2], by, 64)
			local down, up = Int64.shr(second[1], second[2], 64 - by, 64)
			return bor(lo, down), bor(hi, up)
		end
		local lo, hi = Int64.shr(first[1], first[2], by, 64)
		local down, up = Int64.shl(second[1], second[2], 64 - by, 64)
		return bor(lo, down), bor(hi, up)
	end
	local size = 2 ^ bits
	if left then
		return band(lshift(first[1], by), size - 1) + rshift(second[1], bits - by), 0
	end
	return rshift(first[1], by) + band(lshift(second[1], bits - by), size - 1), 0
end

local LIMB = 2 ^ 26

-- The low or high 52 bits of the product of two 52-bit numbers, added to 64 bits.
local function madd52(high: boolean): Lane
	return function(_, _, slo, shi, alo, ahi, blo, bhi)
		local a, b = band(ahi, 0xFFFFF) * TWO_32 + alo, band(bhi, 0xFFFFF) * TWO_32 + blo
		local a1, b1 = a // LIMB, b // LIMB
		local a0, b0 = a % LIMB, b % LIMB
		local middle = a0 * b1 + a1 * b0
		local low = a0 * b0 + middle % LIMB * LIMB
		local r = if high then a1 * b1 + middle // LIMB + low // 2 ^ 52 else low % 2 ^ 52
		local lo = slo + r % TWO_32
		return lo % TWO_32, (shi + r // TWO_32 + lo // TWO_32) % TWO_32, 0
	end
end

local function population(x: number): number
	x -= band(rshift(x, 1), 0x55555555)
	x = band(x, 0x33333333) + band(rshift(x, 2), 0x33333333)
	x = band(x + rshift(x, 4), 0x0F0F0F0F)
	return x * 0x01010101 % TWO_32 // 0x1000000 % 64
end

local METHODS: { [string]: Method } = {}

for name, f in Avx512Float.lanes do
	local count = if string.match(name, "^fc?maddc")
			or string.match(name, "^fma16")
			or string.match(name, "^fixup")
			or string.match(name, "^dotbf")
		then 3
		elseif string.match(name, "to") or string.match(name, "^sqrt") or string.match(
			name,
			"^getexp"
		) or string.match(name, "^getmant") or string.match(name, "^rndscale") or string.match(
			name,
			"^reduce"
		) or string.match(name, "^rcp") or string.match(name, "^rsqrt") then 1
		else 2
	local from, to = string.match(name, "^t?[fiu](%d+)to%a+(%d+)$")
	local width = string.match(name, "(%d+)$")
	local a = tonumber(from or width) :: number
	METHODS[name] = lanewise(f, table.create(count, a), tonumber(to or width) :: number)
end
METHODS.order16 = lanewise(Avx512Float.lanes.order16, { 16, 16 }, 32)
for name, f in Avx512Float.tests do
	METHODS[name] = testing(f, tonumber(string.match(name, "%d+$")) :: number)
end

-- `fma16` with the signs of odd lanes in bits 2 and 3.
local fma16 = Avx512Float.lanes.fma16
function METHODS.fma16(n: number, imm: number, word: number, ...: number): ...number
	local even, odd = imm % 4, imm // 4
	if even == odd or n == 1 then
		return lanewise(fma16, { 16, 16, 16 }, 16)(n, even, word, ...)
	end
	local lane = 1
	return lanewise(function(_, w, a, _, b, _, z)
		lane = 1 - lane
		return fma16(if lane == 0 then even else odd, w, a, 0, b, 0, z, 0)
	end, { 16, 16, 16 }, 16)(n, 0, word, ...)
end

local function binary(name: string, bits: number, f)
	METHODS[name .. bits] = lanewise(plain(f), { bits, bits }, bits)
end

local function unary(name: string, bits: number, f)
	METHODS[name .. bits] = lanewise(plain(f), { bits }, bits)
end

unary("abs", 64, function(lo, hi)
	if hi < TWO_31 then
		return lo, hi
	end
	return (TWO_32 - lo) % TWO_32, (TWO_32 - hi - (if lo ~= 0 then 1 else 0)) % TWO_32
end)
for name, wanted in { min = true, max = false } :: { [string]: boolean } do
	binary(name, 64, function(alo, ahi, blo, bhi)
		if less(alo, bxor(ahi, TWO_31), blo, bxor(bhi, TWO_31)) == wanted then
			return alo, ahi
		end
		return blo, bhi
	end)
	binary(name .. "u", 64, function(alo, ahi, blo, bhi)
		if less(alo, ahi, blo, bhi) == wanted then
			return alo, ahi
		end
		return blo, bhi
	end)
end
binary("mul", 64, function(alo, ahi, blo, bhi)
	local lo, hi = Int64.mulu(alo, ahi, blo, bhi)
	return lo, hi
end)

binary("shl", 16, function(a, _, by)
	return if by > 15 then 0 else band(lshift(a, by), 0xFFFF), 0
end)
binary("shr", 16, function(a, _, by)
	return if by > 15 then 0 else rshift(a, by), 0
end)
binary("sar", 16, function(a, _, by)
	return signed(a, 16) // 2 ^ math.min(by, 15) % 65536, 0
end)

local function sar64(lo: number, hi: number, by: number): (number, number)
	if by > 63 then
		local fill = if hi >= TWO_31 then MAX else 0
		return fill, fill
	end
	return Int64.sar(lo, hi, by, 64)
end
binary("sar", 64, function(alo, ahi, blo, bhi)
	return sar64(alo, ahi, if bhi > 0 then 64 else blo)
end)

--- `vpsraq` by one count for every lane.
function METHODS.sarall64(n: number, lo: number, hi: number, ...: number): ...number
	local t = { ... }
	local by = if hi > 0 then 64 else lo
	for i = 0, n - 1 do
		t[2 * i + 1], t[2 * i + 2] = sar64(t[2 * i + 1], t[2 * i + 2], by)
	end
	return table.unpack(t, 1, 2 * n)
end

for _, bits in { 32, 64 } do
	for name, back in { rol = false, ror = true } :: { [string]: boolean } do
		local function rotate(lo: number, hi: number, by: number): (number, number)
			by %= bits
			by = if back then (bits - by) % bits else by
			return funnel(true, bits, { lo, hi }, { lo, hi }, by)
		end
		binary(name, bits, function(lo, hi, by)
			return rotate(lo, hi, by)
		end)
		unary(name .. "i", bits, function(lo, hi, _, _, imm)
			return rotate(lo, hi, imm)
		end)
	end
end
for _, bits in { 16, 32, 64 } do
	for name, left in { shld = true, shrd = false } :: { [string]: boolean } do
		METHODS[`{name}i{bits}`] = lanewise(function(imm, _, alo, ahi, blo, bhi)
			local lo, hi = funnel(left, bits, { alo, ahi }, { blo, bhi }, imm)
			return lo, hi, 0
		end, { bits, bits }, bits)
		METHODS[name .. bits] = lanewise(function(_, _, alo, ahi, blo, bhi, by)
			local lo, hi = funnel(left, bits, { alo, ahi }, { blo, bhi }, by)
			return lo, hi, 0
		end, { bits, bits, bits }, bits)
	end
end

unary("lzcnt", 32, function(x)
	return bit32.countlz(x), 0
end)
unary("lzcnt", 64, function(lo, hi)
	return if hi > 0 then bit32.countlz(hi) else 32 + bit32.countlz(lo), 0
end)
for _, bits in { 8, 16, 32, 64 } do
	unary("popcnt", bits, function(lo, hi)
		return population(lo) + population(hi), 0
	end)
end
METHODS.maddlo64 = lanewise(madd52(false), { 64, 64, 64 }, 64)
METHODS.maddhi64 = lanewise(madd52(true), { 64, 64, 64 }, 64)

-- Eight unaligned bytes of the second source, at the bit offsets in the first.
binary("multishift", 64, function(alo, ahi, blo, bhi)
	local out = { 0, 0 }
	for i = 0, 7 do
		local at = extract(if i < 4 then alo else ahi, i % 4 * 8, 6)
		local lo = funnel(false, 64, { blo, bhi }, { blo, bhi }, at)
		out[i // 4 + 1] += lo % 256 * 256 ^ (i % 4)
	end
	return out[1], out[2]
end)

METHODS.f32tobf16 = lanewise(Avx512Float.lanes.f32tobf16, { 32 }, 16)

local function keepOrder(x: number, bits: number, isSigned: boolean): number
	return if isSigned then bxor(x, 2 ^ (math.min(bits, 32) - 1)) else x
end

local INTEGER_TESTS: { (order: number) -> boolean } = {
	function(o)
		return o == 2
	end,
	function(o)
		return o == 1
	end,
	function(o)
		return o ~= 0
	end,
	function()
		return false
	end,
	function(o)
		return o ~= 2
	end,
	function(o)
		return o ~= 1
	end,
	function(o)
		return o == 0
	end,
	function()
		return true
	end,
}

for _, bits in { 8, 16, 32, 64 } do
	for sign, isSigned in { s = true, u = false } :: { [string]: boolean } do
		METHODS[`test{sign}{bits}`] = testing(function(imm, _, alo, ahi, blo, bhi)
			local order
			if alo == blo and ahi == bhi then
				order = 2
			elseif bits == 64 then
				ahi, bhi = keepOrder(ahi, 64, isSigned), keepOrder(bhi, 64, isSigned)
				order = if less(alo, ahi, blo, bhi) then 1 else 0
			else
				local a, b = keepOrder(alo, bits, isSigned), keepOrder(blo, bits, isSigned)
				order = if a < b then 1 else 0
			end
			return if INTEGER_TESTS[imm + 1](order) then 1 else 0, 0, 0
		end, bits)
	end
end

--- `vpshufbitqmb`: the bits of each quadword that eight bytes name.
METHODS.bits = function(n: number, _: number, _: number, ...: number): ...number
	local t = { ... }
	local masks = { 0, 0 }
	for i = 0, n - 1 do
		local at = get(t, n // 4, 8, i) % 64
		if extract(t[i // 8 * 2 + at // 32 + 1], at % 32) == 1 then
			masks[i // 32 + 1] += lshift(1, i % 32)
		end
	end
	return masks[1], masks[2]
end

for _, bits in { 32, 64 } do
	--- For each lane, which lanes below it are equal to it.
	METHODS["conflict" .. bits] = function(n: number, _: number, _: number, ...: number): ...number
		local t = { ... }
		local out = table.create(16, 0)
		for i = 0, n - 1 do
			local lo, hi = get(t, 0, bits, i)
			local found = 0
			for j = 0, i - 1 do
				local olo, ohi = get(t, 0, bits, j)
				if lo == olo and hi == ohi then
					found += 2 ^ j
				end
			end
			put(out, bits, i, found, 0)
		end
		return table.unpack(out, 1, wordsOf(n, bits))
	end
	--- Which lanes of each source are anywhere in the other.
	METHODS["intersect" .. bits] = function(n: number, _: number, _: number, ...: number): ...number
		local t = { ... }
		local first, second = 0, 0
		for i = 0, n - 1 do
			local lo, hi = get(t, 0, bits, i)
			for j = 0, n - 1 do
				local olo, ohi = get(t, wordsOf(n, bits), bits, j)
				if lo == olo and hi == ohi then
					first = bor(first, 2 ^ i)
					second = bor(second, 2 ^ j)
				end
			end
		end
		return first, second
	end
end

for _, bits in { 8, 16, 32, 64 } do
	--- Picks elements of a table of one or two vectors by index.
	METHODS["permute" .. bits] = function(n: number, _: number, _: number, ...: number): ...number
		local t = { ... }
		local words = wordsOf(n, bits)
		local size = if #t > 2 * words then 2 * n else n
		local out = table.create(16, 0)
		for i = 0, n - 1 do
			local lo, hi = get(t, words, bits, get(t, 0, bits, i) % size)
			put(out, bits, i, lo, hi)
		end
		return table.unpack(out, 1, words)
	end
end

-- The immediate is 0 to cut, 1 to saturate signed and 2 unsigned.
for _, from in { 16, 32, 64 } do
	for _, to in { 8, 16, 32 } do
		if to >= from then
			continue
		end
		local size = 2 ^ to
		METHODS[`narrow{from}to{to}`] = lanewise(function(mode, _, lo, hi)
			if mode == 0 then
				return lo % size, 0, 0
			elseif mode == 2 then
				return if hi > 0 or lo >= size then size - 1 else lo, 0, 0
			end
			local value = if from == 64 then signed(hi, 32) * TWO_32 + lo else signed(lo, from)
			return math.clamp(value, -size / 2, size / 2 - 1) % size, 0, 0
		end, { from }, to)
	end
end

--- `vdbpsadbw`: sums of differences between four bytes of the first source and bytes at two
--- offsets of a shuffled second one, `n` 128-bit lanes.
METHODS.sad = function(n: number, imm: number, _: number, ...: number): ...number
	local t = { ... }
	local out = table.create(16, 0)
	for lane = 0, n - 1 do
		local shuffled = {}
		for i = 0, 3 do
			shuffled[i + 1] = t[4 * (n + lane) + extract(imm, 2 * i, 2) + 1]
		end
		for i = 0, 7 do
			-- Pairs of results share a block of the first source.
			local a, b = i // 2 * 4, i // 4 * 8 + i % 4
			local sum = 0
			for k = 0, 3 do
				sum += math.abs(get(t, 4 * lane, 8, a + k) - get(shuffled, 0, 8, b + k))
			end
			put(out, 16, 8 * lane + i, sum, 0)
		end
	end
	return table.unpack(out, 1, 4 * n)
end

function METHODS.compress(bits: number, klo: number, khi: number, n: number, ...: number): ...number
	local t = { ... }
	local words = wordsOf(n, bits)
	local out = table.create(16, 0)
	local at = 0
	for i = 0, n - 1 do
		if bitOf(klo, khi, i) then
			local lo, hi = get(t, 0, bits, i)
			put(out, bits, at, lo, hi)
			at += 1
		end
	end
	for i = at, n - 1 do
		local lo, hi = get(t, words, bits, i)
		put(out, bits, i, lo, hi)
	end
	return table.unpack(out, 1, words)
end

function METHODS.expand(bits: number, klo: number, khi: number, n: number, ...: number): ...number
	local t = { ... }
	local words = wordsOf(n, bits)
	local out = table.create(16, 0)
	local at = 0
	for i = 0, n - 1 do
		local lo, hi
		if bitOf(klo, khi, i) then
			lo, hi = get(t, 0, bits, at)
			at += 1
		else
			lo, hi = get(t, words, bits, i)
		end
		put(out, bits, i, lo, hi)
	end
	return table.unpack(out, 1, words)
end

--- The operations of a program, with those that touch memory. A lane that is off reads and
--- writes nothing, so it can't fault.
local function new(
	mem: buffer,
	at: (number, number, number) -> number,
	atStore: (number, number, number) -> number
): Avx512
	local unit = table.clone(METHODS)

	local function read(where: number, size: number): (number, number)
		if size == 4 then
			return buffer.readu32(mem, where), 0
		elseif size == 8 then
			return buffer.readu32(mem, where), buffer.readu32(mem, where + 4)
		elseif size == 1 then
			return buffer.readu8(mem, where), 0
		end
		return buffer.readu16(mem, where), 0
	end

	local function write(where: number, size: number, lo: number, hi: number)
		if size == 1 then
			buffer.writeu8(mem, where, lo)
		elseif size == 2 then
			buffer.writeu16(mem, where, lo)
		else
			buffer.writeu32(mem, where, lo)
			if size == 8 then
				buffer.writeu32(mem, where + 4, hi)
			end
		end
	end

	-- Whether each of a mask's `n` bits is on, for one access of all lanes.
	local function whole(klo: number, khi: number, n: number): boolean
		if n > 32 then
			return klo == MAX and band(khi, 2 ^ (n - 32) - 1) == 2 ^ (n - 32) - 1
		end
		return band(klo, 2 ^ n - 1) == 2 ^ n - 1
	end

	--- `bytes` bytes in elements of `size`, with 0 for those that are off.
	function unit.load(
		base: number,
		offset: number,
		size: number,
		klo: number,
		khi: number,
		bytes: number
	): ...number
		local n = bytes // size
		local out = table.create(16, 0)
		if whole(klo, khi, n) then
			local where = at(base, offset, bytes)
			if bytes < 4 then
				return (read(where, bytes))
			end
			for i = 1, bytes // 4 do
				out[i] = buffer.readu32(mem, where + 4 * i - 4)
			end
			return table.unpack(out, 1, bytes // 4)
		end
		for i = 0, n - 1 do
			local lo, hi = 0, 0
			if bitOf(klo, khi, i) then
				lo, hi = read(at(base, offset + size * i, size), size)
			end
			put(out, 8 * size, i, lo, hi)
		end
		return table.unpack(out, 1, math.max(1, bytes // 4))
	end

	function unit.store(
		base: number,
		offset: number,
		size: number,
		klo: number,
		khi: number,
		bytes: number,
		...: number
	): ...number
		local t = { ... }
		for i = 0, bytes // size - 1 do
			if bitOf(klo, khi, i) then
				local lo, hi = get(t, 0, 8 * size, i)
				write(atStore(base, offset + size * i, size), size, lo, hi)
			end
		end
		return
	end

	function unit.compressStore(
		base: number,
		offset: number,
		bits: number,
		klo: number,
		khi: number,
		n: number,
		...: number
	): ...number
		local t = { ... }
		local size, done = bits // 8, 0
		for i = 0, n - 1 do
			if bitOf(klo, khi, i) then
				local lo, hi = get(t, 0, bits, i)
				write(atStore(base, offset + size * done, size), size, lo, hi)
				done += 1
			end
		end
		return
	end

	function unit.expandLoad(
		base: number,
		offset: number,
		bits: number,
		klo: number,
		khi: number,
		n: number,
		...: number
	): ...number
		local t = { ... }
		local out = table.create(16, 0)
		local size, done = bits // 8, 0
		for i = 0, n - 1 do
			local lo, hi
			if bitOf(klo, khi, i) then
				lo, hi = read(at(base, offset + size * done, size), size)
				done += 1
			else
				lo, hi = get(t, 0, bits, i)
			end
			put(out, bits, i, lo, hi)
		end
		return table.unpack(out, 1, wordsOf(n, bits))
	end

	-- Adds a signed index to a 64-bit base. `pc` is 0 for programs that don't check addresses.
	local function address(
		blo: number,
		bhi: number,
		scale: number,
		ilo: number,
		ihi: number,
		pc: number
	): number
		local lo = blo + ilo * scale
		if pc ~= 0 then
			local hi = (bhi + ihi * scale + lo // TWO_32) % TWO_32
			if hi ~= 0 then
				error(string.format("memory address past 4 GiB at 0x%08x", pc), 0)
			end
		end
		return lo % TWO_32
	end

	local function each(
		f: (i: number, where: number) -> (),
		blo: number,
		bhi: number,
		scale: number,
		bits: number,
		n: number,
		klo: number,
		khi: number,
		pc: number,
		t: { number }
	)
		for i = 0, n - 1 do
			if bitOf(klo, khi, i) then
				local ilo, ihi = get(t, 0, bits, i)
				if bits == 32 then
					ihi = if ilo >= TWO_31 then MAX else 0
				end
				f(i, address(blo, bhi, scale, ilo, ihi, pc))
			end
		end
	end

	--- Four turns on `n` lanes, each with the next register and the next of four elements of
	--- memory. The words are the sum, then the four registers. `own` is the register that is also
	--- the sum, if one is, for the integer kinds, whose turns see it change. Kind 0 is a fused
	--- multiply-add, 1 a dot product of halves and 2 one that saturates.
	function unit.four(
		kind: number,
		n: number,
		k: number,
		neg: number,
		word: number,
		own: number,
		m0: number,
		m1: number,
		m2: number,
		m3: number,
		...: number
	): ...number
		local t = { ... }
		local by = { m0, m1, m2, m3 }
		local out = table.move(t, 1, n, 1, table.create(n + 1, 0))
		local w = if word == 0 then nil else word
		local flags = 0
		for turn, b in by do
			local low, high = signed(b % 65536, 16), signed(b // 65536, 16)
			for i = 1, n do
				if not bitOf(k, 0, i - 1) then
					continue
				end
				local a = if turn == own then out[i] else t[turn * n + i]
				if kind == 0 then
					local r, raised = Float.fma32(a, b, out[i], neg, w)
					out[i], flags = r, bor(flags, raised)
				else
					local dot = signed(a % 65536, 16) * low + signed(a // 65536, 16) * high
					local sum = signed(out[i], 32) + dot
					if kind == 2 then
						sum = math.clamp(sum, -TWO_31, TWO_31 - 1)
					end
					out[i] = sum % TWO_32
				end
			end
		end
		out[n + 1] = flags
		return table.unpack(out, 1, n + 1)
	end

	--- The sources are the indexes, then the destination's old elements.
	function unit.gather(
		blo: number,
		bhi: number,
		scale: number,
		index: number,
		bits: number,
		n: number,
		klo: number,
		khi: number,
		pc: number,
		...: number
	): ...number
		local t = { ... }
		local out = table.move(t, wordsOf(n, index) + 1, #t, 1, table.create(16, 0))
		each(function(i, where)
			local lo, hi = read(at(where, 0, bits // 8), bits // 8)
			put(out, bits, i, lo, hi)
		end, blo, bhi, scale, index, n, klo, khi, pc, t)
		return table.unpack(out, 1, wordsOf(n, bits))
	end

	function unit.scatter(
		blo: number,
		bhi: number,
		scale: number,
		index: number,
		bits: number,
		n: number,
		klo: number,
		khi: number,
		pc: number,
		...: number
	): ...number
		local t = { ... }
		each(function(i, where)
			local lo, hi = get(t, wordsOf(n, index), bits, i)
			write(atStore(where, 0, bits // 8), bits // 8, lo, hi)
		end, blo, bhi, scale, index, n, klo, khi, pc, t)
		return
	end

	return unit
end

return { new = new }
