--!strict
-- What AArch32 instructions do, for the A32 and the Thumb decoder. Registers are given by number.
local ArmState = require("./ArmState")
local Int32 = require("./Int32")

local TWO_32 = 4294967296
local SIGN, ONES = 0x80000000, 0xFFFFFFFF
local N, Z, C, V = ArmState.NZCV, ArmState.NZCV + 1, ArmState.NZCV + 2, ArmState.NZCV + 3
local PC, NEXT, NONE = ArmState.PC, ArmState.NEXT, ArmState.NONE

type Step = ArmState.Step
--- The last operand of a data instruction, and the carry its shift gives, if it does.
export type Operand = () -> (number, number?)

local extract = bit32.extract

-- By A32's opcode, with `orn` as 16.
local LOGIC: { [number]: (number, number) -> number } = {
	[0] = bit32.band,
	[1] = bit32.bxor,
	[8] = bit32.band,
	[9] = bit32.bxor,
	[12] = bit32.bor,
	[13] = function(_, b)
		return b
	end,
	[14] = function(a, b)
		return bit32.band(a, bit32.bnot(b))
	end,
	[15] = function(_, b)
		return bit32.bnot(b)
	end,
	[16] = function(a, b)
		return bit32.bor(a, bit32.bnot(b))
	end,
}

local Arm32 = {}

-- `lsl`, `lsr`, `asr` and `ror` by 1 to 255, with the last bit shifted out.
local function shift(kind: number, value: number, by: number): (number, number)
	if kind == 3 then
		value = bit32.rrotate(value, by % 32)
		return value, value // SIGN
	elseif kind == 2 then
		return bit32.arshift(value, math.min(by, 31)), extract(value, math.min(by, 32) - 1)
	elseif by > 32 then
		return 0, 0
	elseif kind == 1 then
		return if by == 32 then 0 else bit32.rshift(value, by), extract(value, by - 1)
	end
	return if by == 32 then 0 else bit32.lshift(value, by), extract(value, 32 - by)
end

local function high(value: number): number
	return if value >= SIGN then ONES else 0
end

local function half(value: number, top: boolean): number
	local word = extract(value, if top then 16 else 0, 16)
	return if word >= 0x8000 then word + TWO_32 - 0x10000 else word
end

function Arm32.new(cpu: ArmState.Cpu)
	local r = cpu.r
	local pc, ahead, thumb = 0, 8, false
	local readsPc, writesPc, stays = false, false, false
	local value = 0

	local core = {}

	--- Starts on the instruction at `at`.
	function core.begin(at: number, isThumb: boolean)
		pc, thumb, ahead = at, isThumb, if isThumb then 4 else 8
		readsPc, writesPc, stays = false, false, false
		value = at + ahead
	end

	--- The slot of a register that is read; `aligned` rounds `pc` down to a word.
	function core.source(n: number, aligned: boolean?): number
		if n ~= 15 then
			return ArmState.core(n)
		end
		readsPc = true
		value = pc + ahead
		if aligned then
			value -= value % 4
		end
		return PC
	end

	--- The slot of a register that is written.
	function core.target(n: number): number
		if n ~= 15 then
			return ArmState.core(n)
		end
		writesPc = true
		return NEXT
	end

	--- Gives `step` the `pc` it reads and jumps to the one it writes.
	function core.finish(step: Step): Step
		if not readsPc and not writesPc then
			return step
		end
		local here, leaves = value, writesPc
		local odd = if stays and thumb then 1 else 0
		return function()
			r[PC] = here
			local to = step()
			return if leaves then bit32.bor(r[NEXT], odd) else to
		end
	end

	--- The address after this instruction of `bytes` bytes, as a link register holds it.
	function core.link(bytes: number): number
		return pc + bytes + (if thumb then 1 else 0)
	end

	local source, target = core.source, core.target

	function core.constant(constant: number, carry: number?): Operand
		return function()
			return constant, carry
		end
	end

	--- A register shifted by the 5 bits an instruction has for it.
	function core.shifted(m: number, kind: number, by: number): Operand
		local at = source(m)
		if kind == 0 and by == 0 then
			return function()
				return r[at], nil
			end
		elseif by == 0 and kind == 3 then
			-- `rrx`
			return function()
				return r[C] * SIGN + r[at] // 2, r[at] % 2
			end
		end
		local count = if by == 0 then 32 else by
		return function()
			return shift(kind, r[at], count)
		end
	end

	--- A register shifted by the low byte of another.
	function core.shiftedBy(m: number, kind: number, s: number): Operand
		local at, from = source(m), source(s)
		return function()
			local by = r[from] % 256
			if by == 0 then
				return r[at], nil
			end
			return shift(kind, r[at], by)
		end
	end

	local function signs(result: number)
		r[N] = result // SIGN
		r[Z] = if result == 0 then 1 else 0
	end

	--- A data instruction by A32's opcode.
	function core.data(
		op: number,
		sets: boolean,
		rd: number,
		rn: number,
		second: Operand,
		aligned: boolean?
	): Step?
		local compares = op >= 8 and op <= 11
		if compares then
			sets = true
		elseif sets and rd == 15 then
			return nil
		end
		-- A jump by arithmetic stays in Thumb whatever the address says.
		stays = rd == 15
		local d = if compares then NONE else target(rd)
		local n = source(rn, aligned)
		local f = LOGIC[op]
		if f and not sets then
			return function()
				local b = second()
				r[d] = f(r[n], b)
				return nil
			end
		elseif f then
			return function()
				local b, carry = second()
				local result = f(r[n], b)
				r[d] = result
				signs(result)
				if carry then
					r[C] = carry
				end
				return nil
			end
		end
		local reverses, carries = op == 3 or op == 7, op >= 5 and op <= 7
		local inverts = op ~= 4 and op ~= 5 and op ~= 11
		return function()
			local a, b = r[n], (second())
			if reverses then
				a, b = b, a
			end
			if inverts then
				b = bit32.bnot(b)
			end
			local carry = if carries then r[C] elseif inverts then 1 else 0
			if not sets then
				r[d] = (a + b + carry) % TWO_32
				return nil
			end
			local result, _, c, v = ArmState.addCarry(a, 0, b, 0, carry, false)
			r[d] = result
			signs(result)
			r[C], r[V] = c, v
			return nil
		end
	end

	--- `movt`
	function core.moveTop(rd: number, constant: number): Step
		local d = target(rd)
		return function()
			r[d] = constant * 0x10000 + r[d] % 0x10000
			return nil
		end
	end

	--- A load or store of one register. `by` is added to the base, before the access or after.
	function core.transfer(
		loads: boolean,
		bytes: number,
		signed: boolean,
		rt: number,
		rn: number,
		by: () -> number,
		before: boolean,
		writes: boolean
	): Step?
		if rt == 15 and bytes < 4 or writes and rn == 15 then
			return nil
		end
		local n = source(rn, true)
		local t = if loads then target(rt) else source(rt)
		local load, store = ArmState.loader(cpu, bytes, signed), ArmState.storer(cpu, bytes)
		return function()
			local base, offset = r[n], by()
			local first = if before then offset else 0
			local word = 0
			if loads then
				word = load(base, first)
			else
				store(base, first, r[t], 0)
			end
			if writes then
				r[n] = (base + offset) % TWO_32
			end
			if loads then
				r[t] = word
			end
			return nil
		end
	end

	--- `ldrd` and `strd`, and the exclusive ones with a `status` register.
	function core.pair(
		loads: boolean,
		rt: number,
		ru: number,
		rn: number,
		by: () -> number,
		before: boolean,
		writes: boolean
	): Step?
		if rt == 15 or ru == 15 or writes and rn == 15 then
			return nil
		end
		local t, u, n = ArmState.core(rt), ArmState.core(ru), source(rn, true)
		local load, store = ArmState.loader(cpu, 8, false), ArmState.storer(cpu, 8)
		return function()
			local base, offset = r[n], by()
			local first = if before then offset else 0
			local lo, hi = 0, 0
			if loads then
				lo, hi = load(base, first)
			else
				store(base, first, r[t], r[u])
			end
			if writes then
				r[n] = (base + offset) % TWO_32
			end
			if loads then
				r[t], r[u] = lo, hi
			end
			return nil
		end
	end

	--- An exclusive access. With one thread the store always succeeds.
	function core.exclusive(access: Step?, rd: number?): Step?
		if not access or not rd then
			return access
		end
		local step, d = access, target(rd)
		return function()
			step()
			r[d] = 0
			return nil
		end
	end

	--- `ldm` and `stm` with the registers in the bits of `list`.
	function core.multiple(
		loads: boolean,
		list: number,
		rn: number,
		up: boolean,
		before: boolean,
		writes: boolean
	): Step?
		local n = ArmState.core(rn)
		local slots, words = {}, {}
		for k = 0, 15 do
			if bit32.btest(list, bit32.lshift(1, k)) then
				table.insert(slots, if loads then target(k) else source(k))
			end
		end
		local size = 4 * #slots
		if size == 0 or rn == 15 then
			return nil
		end
		local first = (if up then 0 else -size) + (if before == up then 4 else 0)
		local m, at, atStore = cpu.m, cpu.at, cpu.atStore
		return function()
			local base = r[n]
			for k, slot in slots do
				local offset = first + 4 * k - 4
				if loads then
					words[k] = buffer.readu32(m, at(base, offset, 4))
				else
					buffer.writeu32(m, atStore(base, offset, 4), r[slot])
				end
			end
			if writes then
				r[n] = (base + (if up then size else -size)) % TWO_32
			end
			if loads then
				for k, slot in slots do
					r[slot] = words[k]
				end
			end
			return nil
		end
	end

	--- `mul`, and with a fourth register `mla` or `mls`.
	function core.multiply(
		sets: boolean,
		rd: number,
		rn: number,
		rm: number,
		ra: number?,
		minus: boolean
	): Step
		local d, n, m, a = target(rd), source(rn), source(rm), if ra then source(ra) else nil
		return function()
			local product = Int32.mul(r[n], r[m])
			if a then
				product = (r[a] + (if minus then -product else product)) % TWO_32
			end
			r[d] = product
			if sets then
				signs(product)
			end
			return nil
		end
	end

	--- `umull`, `smull`, `umlal` and `smlal`; with `both`, `umaal`.
	function core.multiplyLong(
		sets: boolean,
		signed: boolean,
		adds: boolean,
		both: boolean,
		rl: number,
		rh: number,
		rn: number,
		rm: number
	): Step
		local l, h, n, m = target(rl), target(rh), source(rn), source(rm)
		return function()
			local a, b = r[n], r[m]
			local lo, hi =
				ArmState.mul(a, if signed then high(a) else 0, b, if signed then high(b) else 0)
			if both then
				lo, hi = ArmState.add(lo, hi, r[l], 0)
				lo, hi = ArmState.add(lo, hi, r[h], 0)
			elseif adds then
				lo, hi = ArmState.add(lo, hi, r[l], r[h])
			end
			r[l], r[h] = lo, hi
			if sets then
				r[N] = hi // SIGN
				r[Z] = if lo == 0 and hi == 0 then 1 else 0
			end
			return nil
		end
	end

	--- `smmul`, `smmla` and `smmls`: the high word of the product, rounded or not.
	function core.multiplyHigh(
		rounds: boolean,
		rd: number,
		rn: number,
		rm: number,
		ra: number?,
		minus: boolean
	): Step
		local d, n, m, a = target(rd), source(rn), source(rm), if ra then source(ra) else nil
		return function()
			local x, y = r[n], r[m]
			local lo, hi = ArmState.mul(x, high(x), y, high(y))
			local change = if minus then ArmState.sub else ArmState.add
			lo, hi = change(0, if a then r[a] else 0, lo, hi)
			if rounds then
				lo, hi = ArmState.add(lo, hi, SIGN, 0)
			end
			r[d] = hi
			return nil
		end
	end

	local function stick(over: boolean)
		if over then
			r[ArmState.STICKY] = 1
		end
	end

	-- `word`, any whole number, at the limit of `bits` signed bits it passed.
	local function limited(word: number, bits: number): number
		local most = 2 ^ (bits - 1)
		return math.clamp(word, -most, most - 1)
	end

	--- `smulbt` and its kind, `smulwb` with `first` nil, each with a fourth register to add.
	function core.multiplyHalves(
		first: boolean?,
		second: boolean,
		rd: number,
		rn: number,
		rm: number,
		ra: number?
	): Step
		local d, n, m, a = target(rd), source(rn), source(rm), if ra then source(ra) else nil
		return function()
			local y = half(r[m], second)
			local product
			if first == nil then
				local lo, hi = ArmState.mul(r[n], high(r[n]), y, high(y))
				product = ArmState.shr(lo, hi, 16)
			else
				product = Int32.mul(half(r[n], first), y)
			end
			local sum = Int32.signed(product) + (if a then Int32.signed(r[a]) else 0)
			r[d] = sum % TWO_32
			stick(sum ~= limited(sum, 32))
			return nil
		end
	end

	--- `smlalbt` and its kind.
	function core.addHalvesLong(
		first: boolean,
		second: boolean,
		rl: number,
		rh: number,
		rn: number,
		rm: number
	): Step
		local l, h, n, m = target(rl), target(rh), source(rn), source(rm)
		return function()
			local product = Int32.mul(half(r[n], first), half(r[m], second))
			r[l], r[h] = ArmState.add(r[l], r[h], product, high(product))
			return nil
		end
	end

	function core.divide(signed: boolean, rd: number, rn: number, rm: number): Step
		local d, n, m = target(rd), source(rn), source(rm)
		return function()
			local a, b = r[n], r[m]
			if signed then
				a = if a >= SIGN then a - TWO_32 else a
				b = if b >= SIGN then b - TWO_32 else b
			end
			local quotient = if b == 0 then 0 else a / b
			quotient = if quotient < 0 then math.ceil(quotient) else math.floor(quotient)
			r[d] = quotient % TWO_32
			return nil
		end
	end

	--- `uxtb`, `sxtah` and the rest, where 15 for `rn` adds nothing.
	function core.extend(
		signed: boolean,
		bits: number,
		rd: number,
		rn: number,
		rm: number,
		turn: number
	): Step
		local d, m = target(rd), source(rm)
		local n = if rn == 15 then ArmState.ZERO else source(rn)
		return function()
			local word = bit32.rrotate(r[m], turn) % 2 ^ bits
			if signed and word >= 2 ^ (bits - 1) then
				word -= 2 ^ bits
			end
			r[d] = (r[n] + word) % TWO_32
			return nil
		end
	end

	--- `ubfx` and `sbfx`.
	function core.field(signed: boolean, rd: number, rn: number, low: number, count: number): Step?
		if low + count > 32 then
			return nil
		end
		local d, n = target(rd), source(rn)
		return function()
			local word = extract(r[n], low, count)
			if signed and word >= 2 ^ (count - 1) then
				word += TWO_32 - 2 ^ count
			end
			r[d] = word
			return nil
		end
	end

	--- `bfi`, and `bfc` with 15 for `rn`.
	function core.insert(rd: number, rn: number, low: number, last: number): Step?
		if last < low then
			return nil
		end
		local d, count = target(rd), last - low + 1
		local n = if rn == 15 then ArmState.ZERO else source(rn)
		return function()
			r[d] = bit32.replace(r[d], r[n] % 2 ^ count, low, count)
			return nil
		end
	end

	function core.saturate(signed: boolean, bits: number, rd: number, second: Operand): Step
		local d = target(rd)
		local least = if signed then -(2 ^ (bits - 1)) else 0
		local most = if signed then 2 ^ (bits - 1) - 1 else 2 ^ bits - 1
		return function()
			local word = second()
			word = if word >= SIGN then word - TWO_32 else word
			local held = math.clamp(word, least, most)
			r[d] = held % TWO_32
			stick(held ~= word)
			return nil
		end
	end

	--- `ssat16` and `usat16`.
	function core.saturateHalves(signed: boolean, bits: number, rd: number, rn: number): Step
		local d, n = target(rd), source(rn)
		local least = if signed then -(2 ^ (bits - 1)) else 0
		local most = if signed then 2 ^ (bits - 1) - 1 else 2 ^ bits - 1
		return function()
			local out = 0
			for low = 0, 16, 16 do
				local word = ArmState.signed(r[n], low, 16)
				local held = math.clamp(word, least, most)
				stick(held ~= word)
				out += held % 0x10000 * 2 ^ low
			end
			r[d] = out
			return nil
		end
	end

	--- `sadd8`, `uqasx` and the rest: `kind` wraps at 0, saturates at 1 and halves at 2. The halves
	--- of the second source trade places in `asx`, which subtracts the low ones, and `sax`.
	function core.parallel(
		signed: boolean,
		kind: number,
		name: string,
		rd: number,
		rn: number,
		rm: number
	): Step
		local d, n, m = target(rd), source(rn), source(rm)
		local bits = if name == "add8" or name == "sub8" then 8 else 16
		local crosses = name == "asx" or name == "sax"
		return function()
			local a, b = r[n], if crosses then bit32.rrotate(r[m], 16) else r[m]
			local out, reached = 0, 0
			for low = 0, 31, bits do
				local x, y = extract(a, low, bits), extract(b, low, bits)
				if signed then
					x, y = ArmState.signed(a, low, bits), ArmState.signed(b, low, bits)
				end
				local minus = name == "sub8"
					or name == "sub16"
					or name == (if low == 0 then "asx" else "sax")
				local sum = if minus then x - y else x + y
				if kind == 0 then
					if sum >= (if signed or minus then 0 else 2 ^ bits) then
						reached += (2 ^ bits - 1) * 2 ^ low
					end
				elseif kind == 2 then
					sum //= 2
				elseif signed then
					sum = limited(sum, bits)
				else
					sum = math.clamp(sum, 0, 2 ^ bits - 1)
				end
				out += sum % 2 ^ bits * 2 ^ low
			end
			r[d] = out
			if kind == 0 then
				r[ArmState.GREATER] = reached
			end
			return nil
		end
	end

	--- `qadd`, `qsub`, `qdadd` and `qdsub`, whose first source is the one written first.
	function core.addSaturating(
		doubles: boolean,
		minus: boolean,
		rd: number,
		rm: number,
		rn: number
	): Step
		local d, m, n = target(rd), source(rm), source(rn)
		return function()
			local by = Int32.signed(r[n])
			if doubles then
				local held = limited(2 * by, 32)
				stick(held ~= 2 * by)
				by = held
			end
			local sum = Int32.signed(r[m]) + (if minus then -by else by)
			local held = limited(sum, 32)
			stick(held ~= sum)
			r[d] = held % TWO_32
			return nil
		end
	end

	function core.select(rd: number, rn: number, rm: number): Step
		local d, n, m = target(rd), source(rn), source(rm)
		return function()
			local mask = r[ArmState.GREATER]
			r[d] = bit32.bor(bit32.band(r[n], mask), bit32.band(r[m], bit32.bnot(mask)))
			return nil
		end
	end

	--- `pkhbt`, and `pkhtb` with `topFirst`.
	function core.pack(topFirst: boolean, rd: number, rn: number, second: Operand): Step
		local d, n = target(rd), source(rn)
		return function()
			local a, b = r[n], (second())
			local top, low = if topFirst then a else b, if topFirst then b else a
			r[d] = top - top % 0x10000 + low % 0x10000
			return nil
		end
	end

	--- `sxtb16`, `uxtab16` and the like, where 15 for `rn` adds nothing.
	function core.extendHalves(
		signed: boolean,
		rd: number,
		rn: number,
		rm: number,
		turn: number
	): Step
		local d, m = target(rd), source(rm)
		local n = if rn == 15 then ArmState.ZERO else source(rn)
		return function()
			local word, out = bit32.rrotate(r[m], turn), 0
			for low = 0, 16, 16 do
				local byte = if signed then ArmState.signed(word, low, 8) else extract(word, low, 8)
				out += (extract(r[n], low, 16) + byte) % 0x10000 * 2 ^ low
			end
			r[d] = out
			return nil
		end
	end

	--- `usad8`, and `usada8` with a register to add.
	function core.distance(rd: number, rn: number, rm: number, ra: number?): Step
		local d, n, m, a = target(rd), source(rn), source(rm), if ra then source(ra) else nil
		return function()
			local sum = if a then r[a] else 0
			for low = 0, 24, 8 do
				sum += math.abs(extract(r[n], low, 8) - extract(r[m], low, 8))
			end
			r[d] = sum % TWO_32
			return nil
		end
	end

	-- The products of the two pairs of halves, added or subtracted.
	local function products(a: number, b: number, crossed: boolean, minus: boolean): number
		b = if crossed then bit32.rrotate(b, 16) else b
		local low = ArmState.signed(a, 0, 16) * ArmState.signed(b, 0, 16)
		local top = ArmState.signed(a, 16, 16) * ArmState.signed(b, 16, 16)
		return if minus then low - top else low + top
	end

	--- `smuad` and `smusd`, and `smlad` and `smlsd` with a register to add.
	function core.multiplyBoth(
		crossed: boolean,
		minus: boolean,
		rd: number,
		rn: number,
		rm: number,
		ra: number?
	): Step
		local d, n, m, a = target(rd), source(rn), source(rm), if ra then source(ra) else nil
		return function()
			local sum = products(r[n], r[m], crossed, minus)
			sum += if a then Int32.signed(r[a]) else 0
			r[d] = sum % TWO_32
			stick(sum ~= limited(sum, 32))
			return nil
		end
	end

	--- `smlald` and `smlsld`.
	function core.addBothLong(
		crossed: boolean,
		minus: boolean,
		rl: number,
		rh: number,
		rn: number,
		rm: number
	): Step
		local l, h, n, m = target(rl), target(rh), source(rn), source(rm)
		return function()
			local sum = products(r[n], r[m], crossed, minus)
			r[l], r[h] = ArmState.add(r[l], r[h], sum % TWO_32, if sum < 0 then ONES else 0)
			return nil
		end
	end

	--- `clz`, `rbit`, `rev`, `rev16` and `revsh`.
	function core.turned(name: string, rd: number, rm: number): Step
		local d, m = target(rd), source(rm)
		return function()
			local word = r[m]
			if name == "clz" then
				word = bit32.countlz(word)
			elseif name == "rbit" then
				local out = 0
				for bit = 0, 31 do
					out += extract(word, bit) * 2 ^ (31 - bit)
				end
				word = out
			else
				word = bit32.byteswap(word)
				if name == "rev16" then
					word = bit32.rrotate(word, 16)
				elseif name == "revsh" then
					word = bit32.arshift(word, 16)
				end
			end
			r[d] = word
			return nil
		end
	end

	--- `crc32b` to `crc32cw`.
	function core.checksum(
		size: number,
		castagnoli: boolean,
		rd: number,
		rn: number,
		rm: number
	): Step?
		if size > 2 then
			return nil
		end
		local d, n, m = target(rd), source(rn), source(rm)
		local crc = cpu.simd[(if castagnoli then "crc" else "crcieee") .. 8 * 2 ^ size]
		return function()
			r[d] = crc(r[n], r[m], 0)
			return nil
		end
	end

	--- A jump, which leaves the address after it in `lr` with `links`.
	function core.jump(to: number, links: number?): Step
		to %= TWO_32
		return function()
			if links then
				r[28] = links
			end
			return to
		end
	end

	function core.jumpTo(rm: number, links: number?): Step
		local m = source(rm)
		return function()
			local to = r[m]
			if links then
				r[28] = links
			end
			return to
		end
	end

	function core.syscall(): Step
		return function()
			return if cpu.sys() then nil else ArmState.ENDED
		end
	end

	function core.nothing(): Step
		return function()
			return nil
		end
	end

	--- `isb`, after which the code may be new and is looked up again.
	function core.refetch(): Step
		local to = core.link(4)
		return function()
			return to
		end
	end

	--- `mrs` of the flags.
	function core.flags(rd: number): Step
		local d = target(rd)
		return function()
			local word = ArmState.packFlags(r) + r[ArmState.STICKY] * 0x8000000
			for byte = 0, 3 do
				word += extract(r[ArmState.GREATER], 8 * byte) * 2 ^ (16 + byte)
			end
			r[d] = word
			return nil
		end
	end

	--- Whether this is `mcr` as a barrier from before Armv7.
	function core.isBarrier(code: number): boolean
		local kind = bit32.band(code, 0xFFF0FFF)
		return kind == 0xE070F9A or kind == 0xE070FBA or kind == 0xE070F95
	end

	--- `mrc` of the thread pointer, which is 0: there is one thread.
	function core.readsThread(code: number): Step?
		if bit32.band(code, 0xFFF0FFF) ~= 0xE1D0F70 then
			return nil
		end
		local to = 2 * extract(code, 12, 4)
		return function()
			r[to] = 0
			return nil
		end
	end

	--- `msr`, where bit 0 of `fields` is for the GE flags and bit 1 for the others.
	function core.setFlags(fields: number, second: Operand): Step
		return function()
			local word = (second())
			if fields >= 2 then
				ArmState.unpackFlags(r, word)
				r[ArmState.STICKY] = extract(word, 27)
			end
			if fields % 2 == 1 then
				local mask = 0
				for byte = 0, 3 do
					mask += extract(word, 16 + byte) * 0xFF * 2 ^ (8 * byte)
				end
				r[ArmState.GREATER] = mask
			end
			return nil
		end
	end

	return core
end

export type Core = typeof(Arm32.new((nil :: any) :: ArmState.Cpu))

return Arm32
