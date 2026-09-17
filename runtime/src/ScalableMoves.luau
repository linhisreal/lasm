--!strict
-- SVE's interpreted instructions that move lanes, and the ones that make one value of a register.
local ArmState = require("./ArmState")
local ArmUnit = require("./ArmUnit")
local ScalableCode = require("./ScalableCode")
local ScalableState = require("./ScalableState")

type Step = ArmState.Step
type Operand = ScalableCode.Operand
type Lane = ScalableState.Lane

local ONES = 0xFFFFFFFF

local add, mul, shl = ArmState.add, ArmState.mul, ArmState.shl

local ScalableMoves = {}

function ScalableMoves.new(state: ScalableState.State)
	local r, vector = state.r, state.vector
	local lanes, slot = state.lanes, state.slot
	local EVERY, BITS = state.every, 8 * state.size

	-- Moves of whole registers and of one value into every lane.
	local function moved(name: string, ops: { Operand }): Step?
		local own, p = ScalableState.governed(ops)
		local d, n = own[1], own[2]
		if name == "sel" then
			local a, b, on =
				lanes(n, d.bits, false), lanes(own[3], d.bits, false), slot(p :: Operand)
			return state.lanesInto(d, nil, d.bits, function(k)
				return (if state.isOn(on, d.bits, k) then a else b)(k)
			end)
		elseif #own ~= 2 then
			return nil
		end
		local bits = if d.bits == 0 then 64 else d.bits
		if bits == 128 then
			local from, index = slot(n), if n.kind == "f" then 0 else n.index
			local to = slot(d)
			from += (index or 0) * ScalableState.UPPER
			local keeps = (index or 0) * 128 < BITS
			return function()
				for k, w in state.words do
					r[to + w] = if keeps then r[from + (k - 1) % 4] else 0
				end
				return nil
			end
		elseif n.index and n.index * bits >= BITS then
			return state.lanesInto(d, p, bits, function()
				return 0, 0
			end)
		elseif name == "fmov" and n.kind == "imm" then
			local lo, hi = ArmUnit.float(n.value, bits)
			return state.lanesInto(d, p, bits, function()
				return lo, hi
			end)
		end
		return state.lanesInto(d, p, bits, lanes(n, bits, false, true))
	end

	local function arranged(name: string, ops: { Operand }): Step?
		local d, n, m = ops[1], ops[2], ops[3]
		local bits = d.bits
		local size, count = bits // 8, BITS // bits
		local kind, second = string.match(name, "^(%a+)([12])$")
		if kind == "zip" or kind == "uzp" or kind == "trn" then
			-- Lanes of 128 bits go in two parts.
			local part = math.min(bits, 64)
			local each, more = bits // part, if second == "2" then 1 else 0
			local a, b, half = lanes(n, part, false), lanes(m, part, false), count // 2
			return state.lanesInto(d, nil, part, function(i)
				local k, from = i // each, i % each
				if kind == "uzp" then
					return (if k < half then a else b)((k % half * 2 + more) * each + from)
				end
				local lane = if kind == "trn" then k - k % 2 + more else k // 2 + more * half
				return (if k % 2 == 0 then a else b)(lane * each + from)
			end)
		elseif name == "rev" then
			local a = lanes(n, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				return a(count - 1 - k)
			end)
		elseif name == "revd" then
			local to, on, from = slot(d), slot(n), slot(m)
			return function()
				if r[on] % 2 == 1 then
					local a, b, c, e = r[from], r[from + 1], r[from + 2], r[from + 3]
					r[to], r[to + 1], r[to + 2], r[to + 3] = c, e, a, b
				end
				return nil
			end
		elseif name == "index" then
			local start, step = lanes(n, bits, false), lanes(m, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				local lo, hi = start(0)
				local by, high = step(0)
				by, high = mul(by, high, k, 0)
				return add(lo, hi, by, high)
			end)
		elseif name == "insr" then
			local old, value = lanes(d, bits, false), lanes(n, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				if k == 0 then
					return value(0)
				end
				return old(k - 1)
			end)
		elseif name == "ext" then
			local by = ops[#ops].value
			local first, other =
				slot(n), if #ops == 4 then slot(m) else ScalableState.after(slot(n))
			by = if by < state.size then by else 0
			if state.size == 16 then
				return vector.extract(16, true, slot(d), first, other, by)
			end
			local a, b = state.lane(first, 8, false), state.lane(other, 8, false)
			return state.lanesInto(d, nil, 8, function(k)
				k += by
				if k < state.size then
					return a(k)
				end
				return b(k - state.size)
			end)
		elseif name == "tbl" or name == "tbx" then
			local tables: { Lane } = {}
			local at = slot(n)
			for _ = 1, n.count do
				table.insert(tables, state.lane(at, bits, false))
				at = ScalableState.after(at)
			end
			local index, old = lanes(m, bits, false), lanes(d, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				local i, high = index(k)
				local from = if high == 0 then tables[i // count + 1] else nil
				if from then
					return from(i % count)
				elseif name == "tbx" then
					return old(k)
				end
				return 0, 0
			end)
		elseif name == "adr" then
			local base, index =
				lanes(n.base :: Operand, bits, false), lanes(n.offset :: Operand, bits, false)
			local extends = n.how == "sxtw" or n.how == "uxtw"
			return state.lanesInto(d, nil, bits, function(k)
				local lo, hi = base(k)
				local by, high = index(k)
				if extends then
					high = if n.how == "sxtw" then bit32.arshift(by, 31) else 0
				end
				by, high = shl(by, high, n.shift)
				return add(lo, hi, by, high)
			end)
		elseif name == "splice" then
			local on, a = slot(n), slot(m)
			local b = if #ops == 4 then slot(ops[4]) else ScalableState.after(a)
			local first, rest = state.lane(a, bits, false), state.lane(b, bits, false)
			local from, some = 0, 0
			local step = state.lanesInto(d, nil, bits, function(k)
				if k < some then
					return first(from + k)
				end
				return rest(k - some)
			end)
			return function()
				local mask = bit32.band(r[on], EVERY[bits])
				from, some = 0, 0
				if mask > 0 then
					from = bit32.countrz(mask) // size
					some = (31 - bit32.countlz(mask)) // size - from + 1
				end
				return step()
			end
		elseif name == "compact" then
			local on, a = slot(n), lanes(m, bits, false)
			return state.lanesInto(d, nil, bits, function(k)
				local left = k
				for i = 0, count - 1 do
					if state.isOn(on, bits, i) then
						if left == 0 then
							return a(i)
						end
						left -= 1
					end
				end
				return 0, 0
			end)
		elseif name == "histcnt" then
			local on, a, b = slot(n), lanes(m, bits, false), lanes(ops[4], bits, false)
			return state.lanesInto(d, n, bits, function(k)
				local lo, hi = a(k)
				local sum = 0
				for i = 0, k do
					local blo, bhi = b(i)
					if state.isOn(on, bits, i) and blo == lo and bhi == hi then
						sum += 1
					end
				end
				return sum, 0
			end)
		elseif name == "histseg" then
			local a, b = lanes(n, 8, false), lanes(m, 8, false)
			return state.lanesInto(d, nil, 8, function(k)
				local x, sum = a(k), 0
				for i = 0, 15 do
					if b(i) == x then
						sum += 1
					end
				end
				return sum, 0
			end)
		end
		return nil
	end

	-- `lastb` takes the last lane that is on, `lasta` the one after it.
	local function last(name: string, ops: { Operand }): Step
		local d, p, n = ops[1], ops[2], ops[#ops]
		local bits, on = n.bits, slot(p)
		local a, count = lanes(n, bits, false), BITS // bits
		local keeps, next = string.sub(name, 1, 1) == "c", string.sub(name, -1) == "a"
		local old = if d.kind == "z" then nil else lanes(d, bits, false)
		return function()
			local mask = bit32.band(r[on], EVERY[bits])
			local k = if mask == 0 then -1 else (31 - bit32.countlz(mask)) // (bits // 8)
			local lo, hi
			if mask == 0 and keeps then
				if not old then
					return nil
				end
				lo, hi = old(0)
				if d.kind == "r" and bits < 64 then
					lo, hi = lo % 2 ^ bits, 0
				end
			else
				lo, hi = a(if next then (k + 1) % count elseif k < 0 then count - 1 else k)
			end
			if d.kind == "z" then
				for i = 0, count - 1 do
					state.insert(slot(d), bits, i, lo, hi)
				end
			elseif d.kind == "r" then
				local to = state.target(d)
				r[to], r[to + 1] = lo, hi
			else
				state.single(slot(d), bits, lo, hi)
			end
			return nil
		end
	end

	local function reduced(name: string, ops: { Operand }): Step?
		local kind, each = string.match(name, "^(%a-)(q?)v$")
		local d, p, n = ops[1], ops[2], ops[3]
		if not kind or d.kind ~= "f" and d.kind ~= "v" or not n then
			return nil
		end
		local signed, how = string.match(kind, "^([su]?)(%a%a%a?)$")
		local bits, on = n.bits, slot(p)
		local a, to = lanes(n, bits, signed == "s"), slot(d)
		-- What a lane that is off counts as.
		local none: { [string]: { number } } = {
			["and"] = { ONES, ONES },
			["or"] = { 0, 0 },
			eor = { 0, 0 },
			add = { 0, 0 },
			max = { 0, 0 },
			min = { ONES, ONES },
		}
		local start = none[how or ""]
		if not start then
			return nil
		elseif signed == "s" and how ~= "add" then
			local low, high = shl(1, 0, bits - 1)
			low, high = ArmState.sub(0, 0, low, high)
			start = if how == "max" then { low, high } else { bit32.bnot(low), bit32.bnot(high) }
		end
		-- Every `step`th lane from `first`, together.
		local function reduce(first: number, step: number): (number, number)
			local lo, hi = start[1], start[2]
			for k = first, BITS // bits - 1, step do
				if state.isOn(on, bits, k) then
					local blo, bhi = a(k)
					if how == "add" then
						lo, hi = add(lo, hi, blo, bhi)
					elseif how == "and" then
						lo, hi = bit32.band(lo, blo), bit32.band(hi, bhi)
					elseif how == "or" then
						lo, hi = bit32.bor(lo, blo), bit32.bor(hi, bhi)
					elseif how == "eor" then
						lo, hi = bit32.bxor(lo, blo), bit32.bxor(hi, bhi)
					elseif
						(if signed == "s" then ArmState.less else ArmState.below)(lo, hi, blo, bhi)
						== (how == "max")
					then
						lo, hi = blo, bhi
					end
				end
			end
			return lo, hi
		end
		if each == "q" then
			-- Each lane is a reduction of its own.
			local count = 128 // bits
			return function()
				local out = {}
				for k = 0, count - 1 do
					out[k + 1] = { reduce(k, count) }
				end
				for k, words in out do
					vector.insert(to, bits, k - 1, words[1], words[2])
				end
				state.clearUpper(to)
				return nil
			end
		end
		return function()
			state.single(to, d.bits, reduce(0, 1))
			return nil
		end
	end

	local MOVES =
		{ mov = true, fmov = true, dup = true, dupm = true, cpy = true, movprfx = true, sel = true }

	--- The step for an instruction that moves or gathers lanes, if it is one.
	return function(name: string, ops: { Operand }): Step?
		if #ops < 2 then
			return nil
		elseif string.find(name, "^c?last[ab]$") then
			return last(name, ops)
		elseif ops[1].kind ~= "z" then
			return reduced(name, ops)
		elseif MOVES[name] then
			return moved(name, ops)
		end
		return arranged(name, ops)
	end
end

return ScalableMoves
