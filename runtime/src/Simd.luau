--!strict
local Crypto = require("./Crypto")
local Int32 = require("./Int32")
local Int64 = require("./Int64")

local TWO_32 = 4294967296

type Op = (...number) -> ...number

local Simd: { [string]: Op } = {}

local function split(w: { number }, bits: number, from: number?): { number }
	local out = {}
	local base = from or 0
	local per = 32 // bits
	for i = 0, 128 // bits - 1 do
		local word = w[base + i // per + 1]
		out[i + 1] = if bits == 32 then word else bit32.extract(word, (i % per) * bits, bits)
	end
	return out
end

local function join(e: { number }, bits: number): ...number
	local w = { 0, 0, 0, 0 }
	local size = 2 ^ bits
	local per = 32 // bits
	for i, v in e do
		v %= size
		local k = (i - 1) // per + 1
		if bits == 32 then
			w[k] = v
		else
			w[k] = bit32.replace(w[k], v, ((i - 1) % per) * bits, bits)
		end
	end
	return w[1], w[2], w[3], w[4]
end

local function signed(x: number, bits: number): number
	return if x >= 2 ^ (bits - 1) then x - 2 ^ bits else x
end

local function saturate(x: number, bits: number, unsigned: boolean): number
	local lo, hi = -(2 ^ (bits - 1)), 2 ^ (bits - 1) - 1
	if unsigned then
		lo, hi = 0, 2 ^ bits - 1
	end
	return math.clamp(x, lo, hi)
end

local function args(...: number): ({ number }, { number }, { number })
	local all = { ... }
	return all, { all[1], all[2], all[3], all[4] }, { all[5], all[6], all[7], all[8] }
end

local function pairwise(name: string, widths: { number }, f: (number, number, number) -> number)
	for _, bits in widths do
		Simd[name .. bits] = function(...: number): ...number
			local _, a, b = args(...)
			local ea = split(a, bits)
			local eb = if b[1] then split(b, bits) else ea
			local e = {}
			for i in ea do
				e[i] = f(ea[i], eb[i], bits)
			end
			return join(e, bits)
		end
	end
end

-- 64-bit elements work on word pairs, low first.
local function wide(name: string, f: (number, number, number, number) -> (number, number))
	Simd[name .. 64] = function(...: number): ...number
		local _, a, b = args(...)
		local lo0, hi0 = f(a[1], a[2], b[1], b[2])
		local lo1, hi1 = f(a[3], a[4], b[3], b[4])
		return lo0, hi0, lo1, hi1
	end
end

local function add64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = alo + blo
	return lo % TWO_32, (ahi + bhi + lo // TWO_32) % TWO_32
end

local function sub64(alo: number, ahi: number, blo: number, bhi: number): (number, number)
	local lo = alo - blo
	return lo % TWO_32, (ahi - bhi + (if lo < 0 then -1 else 0)) % TWO_32
end

local function less64(alo: number, ahi: number, blo: number, bhi: number): boolean
	local sa, sb = signed(ahi, 32), signed(bhi, 32)
	return sa < sb or (sa == sb and alo < blo)
end

local function shift64(kind: string, lo: number, hi: number, n: number): (number, number)
	if n >= 64 then
		return 0, 0
	elseif n >= 32 then
		return if kind == "shl" then 0 else bit32.rshift(hi, n - 32),
			if kind == "shl" then bit32.lshift(lo, n - 32) else 0
	elseif n == 0 then
		return lo, hi
	elseif kind == "shl" then
		return bit32.lshift(lo, n), bit32.bor(bit32.lshift(hi, n), bit32.rshift(lo, 32 - n))
	end
	return bit32.bor(bit32.rshift(lo, n), bit32.lshift(hi, 32 - n)), bit32.rshift(hi, n)
end

local function shift(kind: string, v: number, n: number, bits: number): number
	if kind == "sar" then
		return signed(v, bits) // 2 ^ math.min(n, bits - 1)
	elseif n >= bits then
		return 0
	elseif kind == "shl" then
		return v * 2 ^ n
	end
	return v // 2 ^ n
end

pairwise("add", { 8, 16, 32 }, function(p, q)
	return p + q
end)
wide("add", add64)
pairwise("sub", { 8, 16, 32 }, function(p, q)
	return p - q
end)
wide("sub", sub64)
pairwise("adds", { 8, 16, 32 }, function(p, q, bits)
	return saturate(signed(p, bits) + signed(q, bits), bits, false)
end)
pairwise("subs", { 8, 16, 32 }, function(p, q, bits)
	return saturate(signed(p, bits) - signed(q, bits), bits, false)
end)
pairwise("addu", { 8, 16 }, function(p, q, bits)
	return saturate(p + q, bits, true)
end)
pairwise("subu", { 8, 16 }, function(p, q, bits)
	return saturate(p - q, bits, true)
end)
pairwise("mullo", { 16, 32 }, function(p, q, bits)
	return if bits == 32 then Int32.mul(p, q) else p * q
end)
pairwise("mulhi", { 16 }, function(p, q, bits)
	return signed(p, bits) * signed(q, bits) // 2 ^ bits
end)
pairwise("mulhiu", { 16 }, function(p, q, bits)
	return p * q // 2 ^ bits
end)
pairwise("mulhrs", { 16 }, function(p, q, bits)
	return (signed(p, bits) * signed(q, bits) // 2 ^ 14 + 1) // 2
end)
pairwise("eq", { 8, 16, 32 }, function(p, q)
	return if p == q then -1 else 0
end)
wide("eq", function(alo, ahi, blo, bhi)
	local v = if alo == blo and ahi == bhi then 0xFFFFFFFF else 0
	return v, v
end)
pairwise("gt", { 8, 16, 32 }, function(p, q, bits)
	return if signed(p, bits) > signed(q, bits) then -1 else 0
end)
wide("gt", function(alo, ahi, blo, bhi)
	local v = if less64(blo, bhi, alo, ahi) then 0xFFFFFFFF else 0
	return v, v
end)
pairwise("min", { 8, 16, 32 }, function(p, q, bits)
	return if signed(p, bits) < signed(q, bits) then p else q
end)
pairwise("max", { 8, 16, 32 }, function(p, q, bits)
	return if signed(p, bits) > signed(q, bits) then p else q
end)
pairwise("minu", { 8, 16, 32 }, function(p, q)
	return math.min(p, q)
end)
pairwise("maxu", { 8, 16, 32 }, function(p, q)
	return math.max(p, q)
end)
pairwise("abs", { 8, 16, 32 }, function(p, _, bits)
	return math.abs(signed(p, bits))
end)
pairwise("sign", { 8, 16, 32 }, function(p, q, bits)
	local s = signed(q, bits)
	return if s < 0 then -p elseif s == 0 then 0 else p
end)
pairwise("avg", { 8, 16 }, function(p, q)
	return (p + q + 1) // 2
end)

local function widening(name: string, bits: number, f: ({ number }, { number }, number) -> number)
	Simd[name .. bits] = function(...: number): ...number
		local _, a, b = args(...)
		local ea, eb = split(a, bits), split(b, bits)
		local e = {}
		for i = 1, #ea // 2 do
			e[i] = f(ea, eb, i)
		end
		return join(e, bits * 2)
	end
end

widening("maddwd", 16, function(ea, eb, i)
	return signed(ea[2 * i - 1], 16) * signed(eb[2 * i - 1], 16)
		+ signed(ea[2 * i], 16) * signed(eb[2 * i], 16)
end)
widening("maddubs", 8, function(ea, eb, i)
	return saturate(
		ea[2 * i - 1] * signed(eb[2 * i - 1], 8) + ea[2 * i] * signed(eb[2 * i], 8),
		16,
		false
	)
end)

local function mulwide(name: string, sign: boolean)
	Simd[name .. 32] = function(...: number): ...number
		local _, a, b = args(...)
		local out = {}
		for i = 0, 1 do
			local p, q = a[2 * i + 1], b[2 * i + 1]
			local lo, hi
			if sign then
				lo, hi = Int64.muls(
					p,
					if p >= 2 ^ 31 then 0xFFFFFFFF else 0,
					q,
					if q >= 2 ^ 31 then 0xFFFFFFFF else 0
				)
			else
				lo, hi = Int64.mulu(p, 0, q, 0)
			end
			out[2 * i + 1], out[2 * i + 2] = lo, hi
		end
		return out[1], out[2], out[3], out[4]
	end
end

mulwide("mulwide", false)
mulwide("mulwides", true)

Simd.sad8 = function(...: number): ...number
	local _, a, b = args(...)
	local ea, eb = split(a, 8), split(b, 8)
	local sums = { 0, 0 }
	for i = 1, 16 do
		local h = (i - 1) // 8 + 1
		sums[h] += math.abs(ea[i] - eb[i])
	end
	return sums[1], 0, sums[2], 0
end

local function shifts(kind: string)
	for _, bits in { 16, 32 } do
		Simd[kind .. bits] = function(...: number): ...number
			local all = { ... }
			local n = if all[6] ~= 0 then math.huge else all[5]
			local e = split(all, bits)
			for i in e do
				e[i] = shift(kind, e[i], n, bits)
			end
			return join(e, bits)
		end
	end
	if kind ~= "sar" then
		Simd[kind .. 64] = function(...: number): ...number
			local all = { ... }
			local n = if all[6] ~= 0 then 64 else math.min(all[5], 64)
			local lo0, hi0 = shift64(kind, all[1], all[2], n)
			local lo1, hi1 = shift64(kind, all[3], all[4], n)
			return lo0, hi0, lo1, hi1
		end
	end
	local per = kind .. "v"
	pairwise(per, { 32 }, function(p, q, bits)
		return shift(kind, p, q, bits)
	end)
	if kind ~= "sar" then
		wide(per, function(alo, ahi, blo, bhi)
			return shift64(kind, alo, ahi, if bhi ~= 0 then 64 else math.min(blo, 64))
		end)
	end
end

shifts("shl")
shifts("shr")
shifts("sar")

local function bytes(...: number): { number }
	return split({ ... }, 8)
end

Simd.shlbytes8 = function(...: number): ...number
	local all = { ... }
	local e, n, out = bytes(...), all[5], {}
	for i = 1, 16 do
		out[i] = if i - n >= 1 then e[i - n] else 0
	end
	return join(out, 8)
end

Simd.shrbytes8 = function(...: number): ...number
	local all = { ... }
	local e, n, out = bytes(...), all[5], {}
	for i = 1, 16 do
		out[i] = e[i + n] or 0
	end
	return join(out, 8)
end

local function pack(name: string, unsigned: boolean)
	for _, bits in { 16, 32 } do
		Simd[name .. bits] = function(...: number): ...number
			local _, a, b = args(...)
			local e = {}
			for _, v in split(a, bits) do
				table.insert(e, saturate(signed(v, bits), bits // 2, unsigned))
			end
			for _, v in split(b, bits) do
				table.insert(e, saturate(signed(v, bits), bits // 2, unsigned))
			end
			return join(e, bits // 2)
		end
	end
end

pack("packs", false)
pack("packu", true)

local function interleave(name: string, high: boolean)
	for _, bits in { 8, 16, 32, 64 } do
		Simd[name .. bits] = function(...: number): ...number
			local _, a, b = args(...)
			local unit = math.min(bits, 32)
			local ea, eb = split(a, unit), split(b, unit)
			local step = bits // unit
			local half = #ea // 2
			local start = if high then half else 0
			local e = {}
			for i = start, start + half - 1, step do
				for k = 1, step do
					table.insert(e, ea[i + k])
				end
				for k = 1, step do
					table.insert(e, eb[i + k])
				end
			end
			return join(e, unit)
		end
	end
end

interleave("unpacklo", false)
interleave("unpackhi", true)

Simd.shufflebytes8 = function(...: number): ...number
	local _, a, b = args(...)
	local ea, eb = split(a, 8), split(b, 8)
	local e = {}
	for i = 1, 16 do
		e[i] = if eb[i] >= 0x80 then 0 else ea[eb[i] % 16 + 1]
	end
	return join(e, 8)
end

Simd.alignright8 = function(...: number): ...number
	local all, a, b = args(...)
	local both = split(b, 8)
	for _, v in split(a, 8) do
		table.insert(both, v)
	end
	local e = {}
	for i = 1, 16 do
		e[i] = both[i + all[9]] or 0
	end
	return join(e, 8)
end

local function shuffle(name: string, base: number)
	Simd[name .. 16] = function(...: number): ...number
		local all = { ... }
		local e = split(all, 16)
		local out = table.clone(e)
		for i = 0, 3 do
			out[base + i + 1] = e[base + bit32.extract(all[5], 2 * i, 2) + 1]
		end
		return join(out, 16)
	end
end

shuffle("shufflelow", 0)
shuffle("shufflehigh", 4)

local function horizontal(name: string, widths: { number }, sub: boolean, sat: boolean)
	for _, bits in widths do
		Simd[name .. bits] = function(...: number): ...number
			local _, a, b = args(...)
			local both = split(a, bits)
			for _, v in split(b, bits) do
				table.insert(both, v)
			end
			local e = {}
			for i = 1, #both // 2 do
				local p, q = signed(both[2 * i - 1], bits), signed(both[2 * i], bits)
				local r = if sub then p - q else p + q
				e[i] = if sat then saturate(r, bits, false) else r
			end
			return join(e, bits)
		end
	end
end

horizontal("hadd", { 16, 32 }, false, false)
horizontal("hsub", { 16, 32 }, true, false)
horizontal("hadds", { 16 }, false, true)
horizontal("hsubs", { 16 }, true, true)

for _, bits in { 8, 32, 64 } do
	Simd["movemask" .. bits] = function(...: number): ...number
		local unit = math.min(bits, 32)
		local e = split({ ... }, unit)
		local step = bits // unit
		local mask = 0
		for i = step, #e, step do
			if e[i] >= 2 ^ (unit - 1) then
				mask += 2 ^ (i // step - 1)
			end
		end
		return mask
	end
end

local function extend(name: string, sign: boolean)
	for _, bits in { 8, 16, 32 } do
		Simd[name .. bits] = function(...: number): ...number
			local all = { ... }
			local e = split(all, bits)
			local to, first = all[5], all[6]
			local out = {}
			for i = 1, 128 // to do
				local v = e[first + i]
				if sign then
					v = signed(v, bits)
				end
				if to == 64 then
					table.insert(out, v % TWO_32)
					table.insert(out, if v < 0 then 0xFFFFFFFF else 0)
				else
					table.insert(out, v)
				end
			end
			return join(out, math.min(to, 32))
		end
	end
end

extend("extends", true)
extend("extendu", false)

-- Picks whole 32-bit words, so a 64-bit element moves as two of them.
local function pick(
	bits: number,
	choose: (number) -> boolean,
	a: { number },
	b: { number }
): ...number
	local unit = math.min(bits, 32)
	local ea, eb = split(a, unit), split(b, unit)
	local step = bits // unit
	local e = {}
	for i in ea do
		e[i] = if choose((i - 1) // step) then eb[i] else ea[i]
	end
	return join(e, unit)
end

for _, bits in { 8, 16, 32, 64 } do
	Simd["blend" .. bits] = function(...: number): ...number
		local all, a, b = args(...)
		return pick(bits, function(i)
			return bit32.extract(all[9], i) == 1
		end, a, b)
	end
	Simd["blendv" .. bits] = function(...: number): ...number
		local all, a, b = args(...)
		local unit = math.min(bits, 32)
		local m = split({ all[9], all[10], all[11], all[12] }, unit)
		local step = bits // unit
		return pick(bits, function(i)
			return m[(i + 1) * step] >= 2 ^ (unit - 1)
		end, a, b)
	end
end

Simd.permutev32 = function(...: number): ...number
	local _, a, c = args(...)
	return a[c[1] % 4 + 1], a[c[2] % 4 + 1], a[c[3] % 4 + 1], a[c[4] % 4 + 1]
end

Simd.permutev64 = function(...: number): ...number
	local _, a, c = args(...)
	local x, y = bit32.extract(c[1], 1), bit32.extract(c[3], 1)
	return a[2 * x + 1], a[2 * x + 2], a[2 * y + 1], a[2 * y + 2]
end

Simd.permute832 = function(...: number): ...number
	local all = { ... }
	local out = {}
	for i = 1, 8 do
		out[i] = all[all[8 + i] % 8 + 1]
	end
	return table.unpack(out)
end

for _, bits in { 8, 16, 32, 64 } do
	Simd["insert" .. bits] = function(...: number): ...number
		local all = { ... }
		local n = 128 // bits
		local index = all[7] % n
		if bits == 64 then
			local w = { all[1], all[2], all[3], all[4] }
			w[2 * index + 1], w[2 * index + 2] = all[5], all[6]
			return w[1], w[2], w[3], w[4]
		end
		local e = split(all, bits)
		e[index + 1] = all[5] % 2 ^ bits
		return join(e, bits)
	end
	Simd["extract" .. bits] = function(...: number): ...number
		local all = { ... }
		local n = 128 // bits
		local index = all[5] % n
		if bits == 64 then
			return all[2 * index + 1], all[2 * index + 2]
		end
		return split(all, bits)[index + 1], 0
	end
end

for _, bits in { 8, 32, 64 } do
	Simd["test" .. bits] = function(...: number): ...number
		local all = { ... }
		local n = #all // 2
		local zf, cf = 1, 1
		for i = 1, n do
			local x, y = all[i], all[n + i]
			local care = if bits == 32 or (bits == 64 and i % 2 == 0)
				then 0x80000000
				elseif bits == 64 then 0
				else 0xFFFFFFFF
			if bit32.band(x, y, care) ~= 0 then
				zf = 0
			end
			if bit32.band(bit32.bnot(x), y, care) ~= 0 then
				cf = 0
			end
		end
		return 2 * zf + cf
	end
end

Simd.minpos16 = function(...: number): ...number
	local e = split({ ... }, 16)
	local best = 1
	for i = 2, 8 do
		if e[i] < e[best] then
			best = i
		end
	end
	return e[best] + (best - 1) * 65536, 0, 0, 0
end

Simd.mpsad8 = function(...: number): ...number
	local all, a, b = args(...)
	local x, y = split(a, 8), split(b, 8)
	local from, block = 4 * bit32.extract(all[9], 2), 4 * bit32.extract(all[9], 0, 2)
	local sums = {}
	for i = 1, 8 do
		local sum = 0
		for j = 0, 3 do
			sum += math.abs(x[from + i + j] - y[block + j + 1])
		end
		sums[i] = sum
	end
	return join(sums, 16)
end

local function compareStrings(bits: number): Op
	local n = 128 // bits
	return function(...: number): ...number
		local all, a, b = args(...)
		local imm = all[11]
		local x, y = split(a, bits), split(b, bits)
		local function length(e: { number }, explicit: number): number
			if bit32.btest(imm, 0x100) then
				local at = table.find(e, 0)
				return if at then at - 1 else n
			end
			return math.min(math.abs(signed(explicit, 32)), n)
		end
		local la, lb = length(x, all[9]), length(y, all[10])
		local function value(v: number): number
			return if bit32.btest(imm, 2) then signed(v, bits) else v
		end
		local aggregation = bit32.extract(imm, 2, 2)
		local function pair(i: number, j: number): boolean
			local va, vb = i < la, j < lb
			if va and vb then
				if aggregation == 1 then
					return if i % 2 == 0
						then value(y[j + 1]) >= value(x[i + 1])
						else value(y[j + 1]) <= value(x[i + 1])
				end
				return x[i + 1] == y[j + 1]
			elseif not va and not vb then
				return aggregation >= 2
			elseif not va then
				return aggregation == 3
			end
			return false
		end
		local res = 0
		for j = 0, n - 1 do
			local hit
			if aggregation == 0 then
				hit = false
				for i = 0, n - 1 do
					hit = hit or pair(i, j)
				end
			elseif aggregation == 1 then
				hit = false
				for i = 0, n - 1, 2 do
					hit = hit or (pair(i, j) and pair(i + 1, j))
				end
			elseif aggregation == 2 then
				hit = pair(j, j)
			else
				hit = true
				for i = 0, n - 1 - j do
					hit = hit and pair(i, j + i)
				end
			end
			if hit then
				res += 2 ^ j
			end
		end
		local polarity = bit32.extract(imm, 4, 2)
		if polarity == 1 then
			res = bit32.bxor(res, 2 ^ n - 1)
		elseif polarity == 3 then
			res = bit32.bxor(res, 2 ^ lb - 1)
		end
		local index = n
		if res ~= 0 then
			index = if bit32.btest(imm, 0x40) then 31 - bit32.countlz(res) else bit32.countrz(res)
		end
		local m0, m1, m2, m3 = res, 0, 0, 0
		if bit32.btest(imm, 0x40) then
			local e = {}
			for j = 0, n - 1 do
				e[j + 1] = if bit32.btest(res, 2 ^ j) then 2 ^ bits - 1 else 0
			end
			m0, m1, m2, m3 = join(e, bits)
		end
		local flags = (if res ~= 0 then 1 else 0)
			+ (if lb < n then 2 else 0)
			+ (if la < n then 4 else 0)
			+ 8 * bit32.band(res, 1)
		return m0, m1, m2, m3, index, flags
	end
end

Simd.cmpstr8 = compareStrings(8)
Simd.cmpstr16 = compareStrings(16)

local function gmul(a: number, b: number): number
	local p = 0
	while b ~= 0 do
		if bit32.btest(b, 1) then
			p = bit32.bxor(p, a)
		end
		a = bit32.band(bit32.bxor(a * 2, if a >= 0x80 then 0x1B else 0), 0xFF)
		b //= 2
	end
	return p
end

local SBOX, INV_SBOX, INVERSE = {}, {}, {}
for x = 0, 255 do
	local inv = 0
	for y = 1, 255 do
		if gmul(x, y) == 1 then
			inv = y
		end
	end
	INVERSE[x] = inv
	local s = inv
	for k = 1, 4 do
		s = bit32.bxor(s, bit32.band(bit32.lrotate(inv * 0x1010101, k), 0xFF))
	end
	s = bit32.bxor(s, 0x63)
	SBOX[x] = s
	INV_SBOX[s] = x
end

-- Every byte times 2 in AES's field.
local function double(w: number): number
	local high = bit32.band(bit32.rshift(w, 7), 0x1010101)
	return bit32.bxor(bit32.lshift(bit32.band(w, 0x7F7F7F7F), 1), high * 0x1B)
end

local function mix(w: number): number
	local twice = double(w)
	return bit32.bxor(
		twice,
		bit32.rrotate(bit32.bxor(w, twice), 8),
		bit32.rrotate(w, 16),
		bit32.rrotate(w, 24)
	)
end

local function unmix(w: number): number
	return mix(bit32.bxor(w, double(double(bit32.bxor(w, bit32.rrotate(w, 16))))))
end

local function aes(decrypt: boolean, last: boolean): Op
	return function(...: number): ...number
		local _, a, key = args(...)
		local state, s = split(a, 8), {}
		for c = 0, 3 do
			for r = 0, 3 do
				local from = if decrypt then (c - r) % 4 else (c + r) % 4
				local x = state[4 * from + r + 1]
				s[4 * c + r + 1] = if decrypt then INV_SBOX[x] else SBOX[x]
			end
		end
		local k0: number, k1: number, k2: number, k3: number = join(s, 8)
		if not last then
			local f = if decrypt then unmix else mix
			k0, k1, k2, k3 = f(k0), f(k1), f(k2), f(k3)
		end
		return bit32.bxor(k0, key[1]),
			bit32.bxor(k1, key[2]),
			bit32.bxor(k2, key[3]),
			bit32.bxor(k3, key[4])
	end
end

Simd.aesenc8 = aes(false, false)
Simd.aesenclast8 = aes(false, true)
Simd.aesdec8 = aes(true, false)
Simd.aesdeclast8 = aes(true, true)

Simd.aesmc8 = function(a: number, b: number, c: number, d: number): ...number
	return mix(a), mix(b), mix(c), mix(d)
end

Simd.aesimc8 = function(a: number, b: number, c: number, d: number): ...number
	return unmix(a), unmix(b), unmix(c), unmix(d)
end

Simd.aeskeygen8 = function(...: number): ...number
	local all = { ... }
	local function sub(w: number): number
		local e = split({ w, 0, 0, 0 }, 8)
		return SBOX[e[1]] + SBOX[e[2]] * 0x100 + SBOX[e[3]] * 0x10000 + SBOX[e[4]] * 0x1000000
	end
	local x1, x3 = sub(all[2]), sub(all[4])
	return x1,
		bit32.bxor(bit32.rrotate(x1, 8), all[5]),
		x3,
		bit32.bxor(bit32.rrotate(x3, 8), all[5])
end

local function clmul32(a: number, b: number): (number, number)
	local lo, hi = 0, 0
	for i = 0, 31 do
		if bit32.btest(b, 2 ^ i) then
			lo = bit32.bxor(lo, bit32.lshift(a, i))
			if i > 0 then
				hi = bit32.bxor(hi, bit32.rshift(a, 32 - i))
			end
		end
	end
	return lo, hi
end

Simd.clmul64 = function(...: number): ...number
	local all, a, b = args(...)
	local i = if bit32.btest(all[9], 1) then 3 else 1
	local j = if bit32.btest(all[9], 0x10) then 3 else 1
	local x0, x1, y0, y1 = a[i], a[i + 1], b[j], b[j + 1]
	local w0, w1 = clmul32(x0, y0)
	local p0, p1 = clmul32(x0, y1)
	local q0, q1 = clmul32(x1, y0)
	local w2, w3 = clmul32(x1, y1)
	return w0, bit32.bxor(w1, p0, q0), bit32.bxor(w2, p1, q1), w3
end

Simd.gfmul8 = function(...: number): ...number
	local all = { ... }
	local out = {}
	for i = 1, 4 do
		local a, b, r = all[i], all[i + 4], 0
		for bit = 7, 0, -1 do
			local set = bit32.band(bit32.rshift(b, bit), 0x1010101) * 0xFF
			r = bit32.bxor(double(r), bit32.band(a, set))
		end
		out[i] = r
	end
	return out[1], out[2], out[3], out[4]
end

-- Row 7 - i of the matrix, its byte 7 - i, gives bit i.
local function affine(inverse: boolean): Op
	return function(...: number): ...number
		local all, a, m = args(...)
		local x, rows = split(a, 8), split(m, 8)
		for i = 1, 16 do
			local v, first = x[i], if i > 8 then 16 else 8
			if inverse then
				v = INVERSE[v]
			end
			local r = 0
			for bit = 0, 7 do
				local w = bit32.band(rows[first - bit], v)
				w = bit32.bxor(w, w // 16)
				r += bit32.band(bit32.rshift(0x6996, w % 16), 1) * 2 ^ bit
			end
			x[i] = bit32.bxor(r, bit32.band(all[9], 0xFF))
		end
		return join(x, 8)
	end
end

Simd.gfaffine8 = affine(false)
Simd.gfaffineinverse8 = affine(true)

for name, op in Crypto do
	Simd[name] = op
end

return Simd
