--!strict
-- SVE's integer instructions on long vectors, done to all of a vector at once on plain numbers: the
-- lanes are unpacked into tables, which saves several calls for each. Only for lanes whose results
-- a double holds exactly.
local ArmState = require("./ArmState")
local Int32 = require("./Int32")
local ScalableCode = require("./ScalableCode")
local ScalableMemory = require("./ScalableMemory")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Numbers = { number }
-- What a lane becomes: from two operands' lanes and the lane as it was.
type Element = (a: number, b: number, c: number) -> number
-- The function, and whether the first operand's lanes, the second's and the old ones are signed.
type Way = { f: Element, a: boolean, b: boolean, c: boolean }

local TWO_32 = 4294967296
local PART = ScalableState.PART
local band, bor, bxor, extract = bit32.band, bit32.bor, bit32.bxor, bit32.extract

local REVERSED: { [string]: string } = {}
for name in string.gmatch("asr lsl lsr shsub uhsub sqsub uqsub srshl urshl sqrshl uqrshl", "%a+") do
	REVERSED[name .. "r"] = name
end
REVERSED.sqshlr, REVERSED.uqshlr, REVERSED.sdivr, REVERSED.udivr = "sqshl", "uqshl", "sdiv", "udiv"

-- `a` times 2^`by`, or shifted right by minus that.
local function moved(a: number, by: number, rounds: boolean): number
	by = math.clamp(by, -64, 64)
	if by >= 0 then
		return a * 2 ^ by
	end
	return (a + (if rounds then 2 ^ (-by - 1) else 0)) // 2 ^ -by
end

local function count(x: number): number
	x -= band(bit32.rshift(x, 1), 0x55555555)
	x = band(x, 0x33333333) + band(bit32.rshift(x, 2), 0x33333333)
	x = band(x + bit32.rshift(x, 4), 0x0F0F0F0F)
	return (x + x // 0x100 + x // 0x10000 + x // 0x1000000) % 0x40
end

local function turned(x: number): number
	x = band(bit32.rshift(x, 1), 0x55555555) + band(x, 0x55555555) * 2
	x = band(bit32.rshift(x, 2), 0x33333333) + band(x, 0x33333333) * 4
	x = band(bit32.rshift(x, 4), 0x0F0F0F0F) + band(x, 0x0F0F0F0F) * 16
	return bit32.byteswap(x)
end

local function towardZero(x: number): number
	return if x < 0 then math.ceil(x) else math.floor(x)
end

-- What two operands of `bits` bits give, by the instruction's name.
local function ways(bits: number): { [string]: Way }
	local size = 2 ^ bits
	local all: { [string]: Way } = {}
	local function way(name: string, signed: boolean, f: Element)
		all[name] = { f = f, a = signed, b = signed, c = signed }
	end
	for _, s in { "s", "u" } do
		local signed = s == "s"
		local least, most =
			if signed then -size / 2 else 0, if signed then size / 2 - 1 else size - 1
		way(s .. "max", signed, function(a, b)
			return math.max(a, b)
		end)
		way(s .. "min", signed, function(a, b)
			return math.min(a, b)
		end)
		way(s .. "abd", signed, function(a, b)
			return math.abs(a - b)
		end)
		way(s .. "aba", signed, function(a, b, c)
			return c + math.abs(a - b)
		end)
		way(s .. "hadd", signed, function(a, b)
			return (a + b) // 2
		end)
		way(s .. "rhadd", signed, function(a, b)
			return (a + b + 1) // 2
		end)
		way(s .. "hsub", signed, function(a, b)
			return (a - b) // 2
		end)
		way(s .. "qadd", signed, function(a, b)
			return math.clamp(a + b, least, most)
		end)
		way(s .. "qsub", signed, function(a, b)
			return math.clamp(a - b, least, most)
		end)
		way(s .. "clamp", signed, function(a, b, c)
			return math.min(math.max(c, a), b)
		end)
		way(s .. "div", signed, function(a, b)
			return if b == 0 then 0 else towardZero(a / b)
		end)
		for _, r in { "", "r" } do
			local rounds = r == "r"
			way(s .. "q" .. r .. "shl", signed, function(a, b)
				return math.clamp(moved(a, b, rounds), least, most)
			end)
			all[s .. "q" .. r .. "shl"].b = true
			way(s .. r .. "shr", signed, function(a, b)
				return moved(a, -b, rounds)
			end)
			way(s .. r .. "sra", signed, function(a, b, c)
				return c + moved(a, -b, rounds)
			end)
		end
		way(s .. "rshl", signed, function(a, b)
			return moved(a, b, true) % size
		end)
		all[s .. "rshl"].b = true
		if bits < 32 then
			way(s .. "mulh", signed, function(a, b)
				return a * b // size
			end)
		end
	end
	local least, most = -size / 2, size / 2 - 1
	way("suqadd", true, function(a, b)
		return math.clamp(a + b, least, most)
	end)
	all.suqadd.b = false
	way("usqadd", false, function(a, b)
		return math.clamp(a + b, 0, size - 1)
	end)
	all.usqadd.b = true
	way("asr", true, function(a, b)
		return a // 2 ^ math.min(b, 63)
	end)
	all.asr.b = false
	way("lsl", false, function(a, b)
		return if b < bits then a * 2 ^ b % size else 0
	end)
	way("lsr", false, function(a, b)
		return if b < bits then a // 2 ^ b else 0
	end)
	way("asrd", true, function(a, b)
		return if b == bits then 0 elseif a < 0 then (a + 2 ^ b - 1) // 2 ^ b else a // 2 ^ b
	end)
	way("sqshlu", true, function(a, b)
		return math.clamp(a * 2 ^ b, 0, size - 1)
	end)
	way("sri", false, function(a, b, c)
		return a // 2 ^ b + c - c % 2 ^ (bits - b)
	end)
	way("sli", false, function(a, b, c)
		return a * 2 ^ b % size + c % 2 ^ b
	end)
	-- Those without an index have a quicker way.
	way("mul", false, function(a, b)
		return Int32.mul(a, b)
	end)
	way("mla", false, function(a, b, c)
		return c + Int32.mul(a, b)
	end)
	way("mls", false, function(a, b, c)
		return c - Int32.mul(a, b)
	end)
	if bits < 32 then
		for name, half in { sqdmulh = 0, sqrdmulh = size / 2 } :: { [string]: number } do
			way(name, true, function(a, b)
				return math.clamp((2 * a * b + half) // size, least, most)
			end)
		end
		for name, sign in { sqrdmlah = 1, sqrdmlsh = -1 } :: { [string]: number } do
			way(name, true, function(a, b, c)
				return math.clamp((c * size + 2 * sign * a * b + size / 2) // size, least, most)
			end)
		end
	end
	return all
end

local WAYS = { [8] = ways(8), [16] = ways(16), [32] = ways(32) }

-- What one operand gives, and whether its lanes are signed.
local function single(name: string, bits: number): (((number) -> number)?, boolean)
	local size = 2 ^ bits
	if name == "abs" then
		return math.abs, true
	elseif name == "neg" then
		return function(a)
			return -a
		end, true
	elseif name == "sqabs" or name == "sqneg" then
		local most = size / 2 - 1
		return function(a)
			return math.min(if a < 0 or name == "sqneg" then -a else a, most)
		end,
			true
	elseif name == "cnot" then
		return function(a)
			return if a == 0 then 1 else 0
		end, false
	elseif name == "cnt" then
		return count, false
	elseif name == "clz" then
		return function(a)
			return bit32.countlz(a) - 32 + bits
		end, false
	elseif name == "cls" then
		return function(a)
			return bit32.countlz(if a < 0 then -a - 1 else a) - 33 + bits
		end,
			true
	elseif name == "rbit" then
		return function(a)
			return turned(a) // 2 ^ (32 - bits)
		end, false
	elseif name == "revb" then
		return function(a)
			return bit32.byteswap(a) // 2 ^ (32 - bits)
		end, false
	elseif name == "revh" then
		return function(a)
			return bit32.lrotate(a, 16)
		end, false
	end
	local sign, letter = string.match(name, "^([su])xt([bh])$")
	if sign then
		local from = if letter == "b" then 0x100 else 0x10000
		return function(a)
			a %= from
			return if sign == "s" and a >= from / 2 then a - from else a
		end,
			false
	end
	return nil, false
end

-- Results twice as wide as the operands' lanes, or as one's with `w`.
local function widened(kind: string, bits: number): (Element?, boolean)
	local least, most = -2 ^ (bits - 1), 2 ^ (bits - 1) - 1
	if kind == "add" or kind == "addw" then
		return function(a, b)
			return a + b
		end, false
	elseif kind == "sub" or kind == "subw" then
		return function(a, b)
			return a - b
		end, false
	elseif kind == "abd" then
		return function(a, b)
			return math.abs(a - b)
		end, false
	elseif bits == 64 then
		return nil, false
	elseif kind == "aba" then
		return function(a, b, c)
			return c + math.abs(a - b)
		end, true
	elseif kind == "mul" then
		return function(a, b)
			return a * b
		end, false
	elseif kind == "mla" then
		return function(a, b, c)
			return c + a * b
		end, true
	elseif kind == "mls" then
		return function(a, b, c)
			return c - a * b
		end, true
	elseif kind == "qdmul" then
		return function(a, b)
			return math.min(2 * a * b, most)
		end, false
	elseif kind == "qdmla" then
		return function(a, b, c)
			return math.clamp(c + math.min(2 * a * b, most), least, most)
		end,
			true
	elseif kind == "qdmls" then
		return function(a, b, c)
			return math.clamp(c - math.min(2 * a * b, most), least, most)
		end,
			true
	end
	return nil, false
end

-- Results half as wide: from two operands, or one and a number to shift it by.
local function narrowed(base: string, bits: number, by: number): (Element?, boolean)
	local size = 2 ^ bits
	local up, op = string.match(base, "^(r?)(%a%a%a)hn$")
	if op == "add" or op == "sub" then
		local sign, half = if op == "add" then 1 else -1, if up == "r" then size / 2 else 0
		return function(a, b)
			return (a + sign * b + half) // size % size
		end, false
	end
	local from, unsigned = string.match(base, "^([su])qxt(u?)n$")
	local rounds = ""
	if from then
		by = 0
	else
		from, rounds, unsigned = string.match(base, "^([su]?)q?(r?)shr(u?)n$")
	end
	if not from then
		return nil, false
	end
	local half, unit = if rounds == "r" then 2 ^ (by - 1) else 0, 2 ^ by
	if from == "" then
		return function(a)
			return (a + half) // unit % size
		end, false
	end
	local signed = from == "s" and unsigned == ""
	local least, most = if signed then -size / 2 else 0, if signed then size / 2 - 1 else size - 1
	return function(a)
		return math.clamp((a + half) // unit, least, most)
	end, from == "s"
end

local ScalableNumbers = {}

--- Gives the step for an instruction, or nil if it has no such way; `general` does the same for
--- what a step can't.
function ScalableNumbers.new(
	state: ScalableState.State,
	memory: ScalableMemory.Memory
): (name: string, ops: { Operand }, general: Step) -> Step?
	local r, cpu, words, slot, full = state.r, state.cpu, state.words, state.slot, state.full
	local m, SIZE = cpu.m, state.size
	local bytes = buffer.create(SIZE)
	local left: Numbers, right: Numbers, old: Numbers, out: Numbers = {}, {}, {}, {}

	-- The lanes of the vector at slot `at`, into `to` from after `past` on.
	local function loadLanes(to: Numbers, at: number, bits: number, signed: boolean, past: number?)
		local k = past or 0
		if bits == 32 then
			for _, w in words do
				k += 1
				local x = r[at + w]
				to[k] = if signed and x >= 0x80000000 then x - TWO_32 else x
			end
			return
		end
		for i, w in words do
			buffer.writeu32(bytes, 4 * i - 4, r[at + w])
		end
		if bits == 8 then
			if signed then
				for i = 0, SIZE - 1 do
					to[k + i + 1] = buffer.readi8(bytes, i)
				end
			else
				for i = 0, SIZE - 1 do
					to[k + i + 1] = buffer.readu8(bytes, i)
				end
			end
		elseif signed then
			for i = 0, SIZE // 2 - 1 do
				to[k + i + 1] = buffer.readi16(bytes, 2 * i)
			end
		else
			for i = 0, SIZE // 2 - 1 do
				to[k + i + 1] = buffer.readu16(bytes, 2 * i)
			end
		end
	end

	-- The other way round; what doesn't fit a lane wraps.
	local function storeLanes(at: number, from: Numbers, bits: number)
		if bits == 64 then
			for i = 1, #words, 2 do
				local x, to = from[(i + 1) // 2], at + words[i]
				r[to], r[to + 1] = x % TWO_32, x // TWO_32 % TWO_32
			end
			return
		elseif bits == 32 then
			for i, w in words do
				r[at + w] = from[i] % TWO_32
			end
			return
		elseif bits == 16 then
			for i = 0, SIZE // 2 - 1 do
				buffer.writeu16(bytes, 2 * i, from[i + 1])
			end
		else
			for i = 0, SIZE - 1 do
				buffer.writeu8(bytes, i, from[i + 1])
			end
		end
		for i, w in words do
			r[at + w] = buffer.readu32(bytes, 4 * i - 4)
		end
	end

	-- What fills a table with an operand's lanes. An index is one of each 128 bits.
	local function reading(op: Operand, bits: number, signed: boolean): ((to: Numbers) -> ())?
		if op.kind == "imm" then
			local x = if op.hi > 0 then op.lo - TWO_32 else op.lo
			if not signed then
				x %= 2 ^ bits
			end
			return function(to)
				for k = 1, 8 * SIZE // bits do
					to[k] = x
				end
			end
		elseif op.kind ~= "z" or op.bits ~= bits then
			return nil
		end
		local at, index = slot(op), op.index
		if not index then
			return function(to)
				loadLanes(to, at, bits, signed)
			end
		end
		local per = 128 // bits
		return function(to)
			loadLanes(to, at, bits, signed)
			for k = 1, 8 * SIZE // bits, per do
				local x = to[k + index]
				for i = k, k + per - 1 do
					to[i] = x
				end
			end
		end
	end

	-- `d = f(a, b, c)` in each lane that is on.
	local function each(
		d: Operand,
		p: Operand?,
		f: Element,
		a: (Numbers) -> (),
		b: ((Numbers) -> ())?,
		signed: boolean
	): Step
		local to, bits = slot(d), d.bits
		local on, zeroes = if p then slot(p) else 0, p ~= nil and p.how == "z"
		local lanes, slots, at = 8 * SIZE // bits, state.spots[bits].slots, state.spots[bits].at
		local second, other = b or a, if b then right else left
		return function()
			a(left)
			if other ~= left then
				second(right)
			end
			loadLanes(old, to, bits, signed)
			if not p or full(on, bits) then
				for k = 1, lanes do
					out[k] = f(left[k], other[k], old[k])
				end
			else
				for k = 1, lanes do
					local c = old[k]
					out[k] = if extract(r[on + slots[k]], at[k]) == 1
						then f(left[k], other[k], c)
						elseif zeroes then 0
						else c
				end
			end
			storeLanes(to, out, bits)
			return nil
		end
	end

	local function lanewise(name: string, own: { Operand }, p: Operand?): Step?
		local d, n, k = own[1], own[2], own[3]
		local bits = d.bits
		if bits > 32 then
			return nil
		elseif #own == 2 then
			local f, signed = single(name, bits)
			local a = if n.index then nil else reading(n, bits, signed)
			return if f and a then each(d, p, f :: any, a, nil, signed) else nil
		elseif #own ~= 3 then
			return nil
		end
		local plain = REVERSED[name]
		if plain then
			name, n, k = plain, k, n
		end
		local pairwise = p and string.match(name, "^([asu]%a+)p$")
		local way = WAYS[bits][pairwise or name]
		if pairwise == "add" then
			way = {
				f = function(a, b)
					return a + b
				end,
				a = false,
				b = false,
				c = false,
			}
		end
		if not way or name == "sqshlu" and k.kind ~= "imm" then
			return nil
		end
		local a, b = reading(n, bits, way.a), reading(k, bits, way.b)
		if not a or not b then
			return nil
		elseif pairwise then
			-- Lanes of both in turn, each from two side by side.
			local lanes, first, second = 8 * SIZE // bits, a, b
			local x: Numbers, y: Numbers = {}, {}
			return each(d, p, way.f, function(to)
				first(x)
				second(y)
				for i = 1, lanes, 2 do
					to[i], to[i + 1] = x[i], y[i]
				end
			end, function(to)
				for i = 1, lanes, 2 do
					to[i], to[i + 1] = x[i + 1], y[i + 1]
				end
			end, way.c)
		end
		return each(d, p, way.f, a, b, way.c)
	end

	-- Every other lane of an operand half as wide as the results.
	local function halves(
		op: Operand,
		bits: number,
		signed: boolean,
		first: number
	): ((to: Numbers) -> ())?
		local read = reading(op, bits // 2, signed)
		if not read then
			return nil
		end
		local get, all: Numbers = read, {}
		return function(to: Numbers)
			get(all)
			for k = 1, 8 * SIZE // bits do
				to[k] = all[2 * k - 1 + first]
			end
		end
	end

	local function widening(name: string, own: { Operand }): Step?
		local d, n, k = own[1], own[2], own[3]
		local bits = d.bits
		if #own ~= 3 or bits < 16 or bits > 64 or not k then
			return nil
		end
		local sign, whole, which = string.match(name, "^([su])(%a+)([bt])$")
		if not sign or not whole then
			return nil
		end
		local kind: string = whole
		local signed = sign == "s"
		local first = if which == "t" then 1 else 0
		local second = first
		if string.sub(kind, -2) == "lb" and which == "t" then
			-- `saddlbt` takes even lanes, then odd ones.
			kind, first = string.sub(kind, 1, -2), 0
		elseif string.sub(kind, -2) == "lt" and which == "b" then
			kind, second = string.sub(kind, 1, -2), 0
			first = 1
		end
		if kind == "shll" then
			local by = 2 ^ k.value
			local a = halves(n, bits, signed, first)
			return if a
				then each(d, nil, function(x)
					return x * by
				end, a, nil, signed)
				else nil
		end
		local wide = string.sub(kind, -1) == "w"
		if not wide then
			if string.sub(kind, -1) ~= "l" then
				return nil
			end
			kind = string.sub(kind, 1, -2)
		end
		if bits == 64 and wide then
			return nil
		end
		local f, uses = widened(kind, bits)
		local a = if wide then reading(n, bits, signed) else halves(n, bits, signed, first)
		local b = halves(k, bits, signed, second)
		return if f and a and b then each(d, nil, f, a, b, uses and signed) else nil
	end

	local function narrowing(name: string, own: { Operand }): Step?
		local d, n, k = own[1], own[2], own[3]
		local bits, top = d.bits, string.sub(name, -1) == "t"
		if bits > 16 or n.kind ~= "z" or n.bits ~= 2 * bits or n.count > 1 then
			return nil
		end
		local f, signed = narrowed(string.sub(name, 1, -2), bits, if k then k.value else 0)
		local a = reading(n, 2 * bits, signed)
		local b = if k and k.kind == "z" then reading(k, 2 * bits, signed) else nil
		if not f or not a or not string.find(name, "n[bt]$") then
			return nil
		end
		local first, second, run = a, b or a, f
		local to, other = slot(d), if b then right else left
		return function()
			first(left)
			if other ~= left then
				second(right)
			end
			if top then
				loadLanes(out, to, bits, false)
			end
			for i = 1, 4 * SIZE // bits do
				local x = run(left[i], other[i], 0)
				if top then
					out[2 * i] = x
				else
					out[2 * i - 1], out[2 * i] = x, 0
				end
			end
			storeLanes(to, out, bits)
			return nil
		end
	end

	-- Four products of bytes in each sum.
	local function dot(name: string, own: { Operand }): Step?
		local signs = string.match(name, "^([su]+)dot$")
		local d, n, k = own[1], own[2], own[3]
		if not signs or #own ~= 3 or d.bits ~= 32 or n.bits ~= 8 or n.count > 1 then
			return nil
		end
		local a = reading(n, 8, string.sub(signs, 1, 1) == "s")
		local from, to = slot(k), slot(d)
		local index = k.index :: number
		local signed = string.sub(signs, -1) == "s"
		if not a then
			return nil
		end
		local first = a
		return function()
			first(left)
			loadLanes(right, from, 8, signed)
			for i, w in words do
				local at = 4 * i - 3
				local x = if k.index then 4 * (i - 1 - (i - 1) % 4 + index) + 1 else at
				r[to + w] = (
					r[to + w]
					+ left[at] * right[x]
					+ left[at + 1] * right[x + 1]
					+ left[at + 2] * right[x + 2]
					+ left[at + 3] * right[x + 3]
				) % TWO_32
			end
			return nil
		end
	end

	-- Lanes that go to a place their number alone gives: `order` has where in the two operands each
	-- of the result's comes from.
	local function placed(d: Operand, n: number, k: number, bits: number, order: Numbers): Step
		local to = slot(d)
		local lanes = 8 * SIZE // bits
		return function()
			loadLanes(left, n, bits, false)
			if k ~= n then
				loadLanes(left, k, bits, false, lanes)
			end
			for i, from in order do
				out[i] = left[from]
			end
			storeLanes(to, out, bits)
			return nil
		end
	end

	local function arranged(name: string, ops: { Operand }): Step?
		local d, n, k = ops[1], ops[2], ops[3]
		-- Wider lanes move as several words.
		local bits = math.min(d.bits, 32)
		local lanes, per = 8 * SIZE // d.bits, d.bits // bits
		local kind, half = string.match(name, "^(%a+)([12])$")
		local order: Numbers = {}
		if lanes % 2 == 1 or n.kind ~= "z" or n.index then
			return nil
		elseif kind == "zip" or kind == "uzp" or kind == "trn" then
			local more = if half == "2" then 1 else 0
			for i = 0, lanes - 1 do
				local from
				if kind == "uzp" then
					from = i % (lanes // 2) * 2 + more + (if i < lanes // 2 then 0 else lanes)
				else
					from = if kind == "trn" then i - i % 2 + more else i // 2 + more * lanes // 2
					from += i % 2 * lanes
				end
				for part = 1, per do
					table.insert(order, from * per + part)
				end
			end
			local a, b = slot(n), slot(k)
			if a == b then
				for i, from in order do
					order[i] = (from - 1) % (lanes * per) + 1
				end
			end
			return placed(d, a, b, bits, order)
		elseif name == "rev" and #ops == 2 then
			for i = lanes - 1, 0, -1 do
				for part = 1, per do
					table.insert(order, i * per + part)
				end
			end
			return placed(d, slot(n), slot(n), bits, order)
		elseif name == "ext" then
			local by, a = ops[#ops].value, slot(n)
			local b = if #ops == 4 then slot(k) else ScalableState.after(a)
			by = if by < SIZE then by else 0
			for i = 1, SIZE do
				local from = i + by
				table.insert(order, if a == b then (from - 1) % SIZE + 1 else from)
			end
			return placed(d, a, b, 8, order)
		elseif name == "tbl" and d.bits < 64 then
			local at, tables = slot(n), {}
			for _ = 1, n.count do
				table.insert(tables, at)
				at = ScalableState.after(at)
			end
			local to, indices = slot(d), slot(k)
			return function()
				for i, from in tables do
					loadLanes(left, from, bits, false, (i - 1) * lanes)
				end
				loadLanes(right, indices, bits, false)
				local past = #tables * lanes
				for i = 1, lanes do
					local from = right[i]
					out[i] = if from < past then left[from + 1] else 0
				end
				storeLanes(to, out, bits)
				return nil
			end
		end
		local sign, which = string.match(name, "^([su])unpk(%a%a)$")
		if sign and d.bits <= 32 then
			local from, to = slot(n), slot(d)
			local past = if which == "hi" then lanes else 0
			return function()
				loadLanes(left, from, bits // 2, sign == "s")
				for i = 1, lanes do
					out[i] = left[past + i]
				end
				storeLanes(to, out, bits)
				return nil
			end
		end
		return nil
	end

	local function counted(ops: { Operand }): Step?
		local d, n, k = ops[1], ops[2], ops[3]
		local bits = d.bits
		if bits > 32 then
			return nil
		end
		local to, x, y = slot(d), n.lo, k.lo
		local from, by =
			if n.kind == "r" then slot(n) else nil, if k.kind == "r" then slot(k) else nil
		return function()
			local value = if from then r[from] else x
			local step = (if by then r[by] else y) % 2 ^ bits
			for i = 1, 8 * SIZE // bits do
				out[i] = value
				value = (value + step) % TWO_32
			end
			storeLanes(to, out, bits)
			return nil
		end
	end

	-- One value from all lanes that are on.
	local function reduction(name: string, ops: { Operand }): Step?
		local d, p, n = ops[1], ops[2], ops[3]
		local sign, how = string.match(name, "^([su]?)(%a%a%a?)v$")
		if d.kind ~= "f" or not how or not n or n.kind ~= "z" or n.bits > 32 then
			return nil
		end
		local bits, signed = n.bits, sign == "s"
		local least, most = if signed then -2 ^ (bits - 1) else 0, 2 ^ bits - 1
		if signed then
			most = -least - 1
		end
		local start = ({ add = 0, max = least, min = most, ["and"] = most, ["or"] = 0, eor = 0 })[how]
		if not start or (how == "add" or how == "max" or how == "min") ~= (sign ~= "") then
			return nil
		end
		local to, from, on = slot(d), slot(n), slot(p)
		local slots, at = state.spots[bits].slots, state.spots[bits].at
		return function()
			loadLanes(left, from, bits, signed)
			local x = start
			for k = 1, 8 * SIZE // bits do
				if extract(r[on + slots[k]], at[k]) == 1 then
					local y = left[k]
					x = if how == "add"
						then x + y
						elseif how == "max" then math.max(x, y)
						elseif how == "min" then math.min(x, y)
						elseif how == "and" then band(x, y)
						elseif how == "or" then bor(x, y)
						else bxor(x, y)
				end
			end
			state.single(to, d.bits, x % TWO_32, x // TWO_32 % TWO_32)
			return nil
		end
	end

	-- Comparisons of bytes and halves.
	local function comparison(name: string, ops: { Operand }): Step?
		local how = string.match(name, "^cmp(%a%a)$")
		local p, n, k = ops[2], ops[3], ops[4]
		if not how or not k or n.bits > 16 then
			return nil
		end
		local bits = n.bits
		local signed = string.find("gt ge lt le", how) ~= nil
		if how == "lt" or how == "le" or how == "lo" or how == "ls" then
			n, k = k, n
		end
		local a, b = reading(n, bits, signed), reading(k, bits, signed)
		if not a or not b then
			return nil
		end
		local first, second = a, b
		local equal = how == "eq" or how == "ge" or how == "le" or how == "hs" or how == "ls"
		local more, other = how ~= "eq", how == "ne"
		local on, found = state.read(slot(p), bits), {} :: { [number]: number }
		local slots, at = state.spots[bits].slots, state.spots[bits].at
		local set = state.mask(slot(ops[1]), function(w)
			return band(found[w], on(w))
		end, on)
		return function()
			first(left)
			second(right)
			for w = 0, state.past, PART do
				found[w] = 0
			end
			for i = 1, 8 * SIZE // bits do
				local x, y = left[i], right[i]
				if if x == y then equal elseif x > y then more else other then
					found[slots[i]] += 2 ^ at[i]
				end
			end
			return set()
		end
	end

	-- Loads and stores of two to four vectors whose lanes take turns in memory.
	local function structures(name: string, ops: { Operand }, general: Step): Step?
		local way, number, letter = string.match(name, "^([ls][dt])([234])([bhw])$")
		local reg, mem = ops[1], ops[3]
		if not way or cpu.signed or cpu.expect or #ops ~= 3 then
			return nil
		end
		local base, offset = mem.base :: Operand, mem.offset
		if base.kind ~= "r" or offset and offset.kind == "z" then
			return nil
		end
		local free: (number, number, number) -> boolean = cpu.span
		if way == "st" then
			local stores = cpu.stores
			if not stores then
				return nil
			end
			free = stores
		end
		local many = tonumber(number) :: number
		local size = ({ b = 1, h = 2, w = 4 })[letter :: string] :: number
		local bits, lanes, apart = 8 * size, SIZE // size, many * size
		local spot = memory.place(mem, bits, size, SIZE).spot
		local on, slots, at = slot(ops[2]), state.spots[bits].slots, state.spots[bits].at
		local regs = {}
		local to = slot(reg)
		for _ = 1, many do
			table.insert(regs, to)
			to = ScalableState.after(to)
		end
		return function()
			local from = spot(0)
			if not free(from, 0, many * SIZE) then
				return general()
			end
			local all = full(on, bits)
			for j, one in regs do
				local addr = from + (j - 1) * size
				if way == "st" then
					loadLanes(left, one, bits, false)
					for k = 1, lanes do
						if all or extract(r[on + slots[k]], at[k]) == 1 then
							if size == 1 then
								buffer.writeu8(m, addr, left[k])
							elseif size == 2 then
								buffer.writeu16(m, addr, left[k])
							else
								buffer.writeu32(m, addr, left[k])
							end
						end
						addr += apart
					end
					continue
				end
				for k = 1, lanes do
					if all or extract(r[on + slots[k]], at[k]) == 1 then
						out[k] = if size == 1
							then buffer.readu8(m, addr)
							elseif size == 2 then buffer.readu16(m, addr)
							else buffer.readu32(m, addr)
					else
						out[k] = 0
					end
					addr += apart
				end
				storeLanes(one, out, bits)
			end
			return nil
		end
	end

	return function(name, ops, general)
		local d = ops[1]
		if d.kind == "p" then
			return comparison(name, ops)
		elseif d.kind == "f" then
			return reduction(name, ops)
		elseif d.kind ~= "z" or d.bits < 8 or d.bits > 128 then
			return nil
		elseif d.count > 1 then
			return structures(name, ops, general)
		elseif name == "index" then
			return counted(ops)
		end
		local step = arranged(name, ops)
		if step then
			return step
		end
		local own, p = ScalableState.governed(ops)
		if not own[2] or own[2].kind ~= "z" and own[2].kind ~= "imm" then
			return nil
		elseif own[2].count > 1 then
			return nil
		end
		return lanewise(name, own, p)
			or not p and (widening(name, own) or narrowing(name, own) or dot(name, own))
			or nil
	end
end

return ScalableNumbers
