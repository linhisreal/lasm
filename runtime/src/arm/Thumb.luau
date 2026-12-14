--!strict
const A32Vector = require("./A32Vector")
const Arm32 = require("./Arm32")
const ArmState = require("./ArmState")

type Step = ArmState.Step

const extract = bit32.extract
const band, btest, lshift, rrotate = bit32.band, bit32.btest, bit32.lshift, bit32.rrotate

-- The A32 opcodes of the 16-bit instructions on two low registers; the others are apart.
const LOW: { [number]: number } = {
	[0] = 0,
	[1] = 1,
	[5] = 5,
	[6] = 6,
	[8] = 8,
	[10] = 10,
	[11] = 11,
	[12] = 12,
	[14] = 14,
	[15] = 15,
}
const SHIFTS: { [number]: number } = { [2] = 0, [3] = 1, [4] = 2, [7] = 3 }
const WIDE: { [number]: number } = {
	[0] = 0,
	[1] = 14,
	[2] = 12,
	[3] = 16,
	[4] = 1,
	[8] = 4,
	[10] = 5,
	[11] = 6,
	[13] = 2,
	[14] = 3,
}
-- Those that only compare when their destination is `pc`.
const COMPARES: { [number]: number } = { [0] = 8, [4] = 9, [8] = 11, [13] = 10 }
const SIZES = { [0] = 4, [1] = 2, [2] = 1, [3] = 1, [4] = 4, [5] = 2, [6] = 1, [7] = 2 }
const LINK, STACK = 14, 13

const PARALLEL: { [number]: string } = {
	[8] = "add8",
	[9] = "add16",
	[10] = "asx",
	[12] = "sub8",
	[13] = "sub16",
	[14] = "sax",
}

export function new(
	cpu: ArmState.Cpu,
	core: Arm32.Core,
	vector: A32Vector.Decoder
): (number, number, number) -> Step?
	-- A 32-bit code has its first half on top; `state` is that of an `it` block, or 0.
	const r = cpu.r

	const function fixed(by: number): () -> number
		return function()
			return by
		end
	end

	const function shiftOrAdd(code: number, sets: boolean): Step?
		const d, n, m = extract(code, 0, 3), extract(code, 3, 3), extract(code, 6, 3)
		const kind, by = extract(code, 11, 2), extract(code, 6, 5)
		if kind < 3 then
			return core.data(13, sets, d, 0, core.shifted(n, kind, by))
		end
		const op = if extract(code, 9) == 1 then 2 else 4
		const second = if extract(code, 10) == 1 then core.constant(m) else core.shifted(m, 0, 0)
		return core.data(op, sets, d, n, second)
	end

	const function lowOrHigh(code: number, sets: boolean): Step?
		local d, n = extract(code, 0, 3), extract(code, 3, 3)
		const op = extract(code, 6, 4)
		if extract(code, 10, 2) == 0 then
			if SHIFTS[op] then
				return core.data(13, sets, d, 0, core.shiftedBy(d, SHIFTS[op], n))
			elseif op == 9 then
				return core.data(3, sets, d, n, core.constant(0))
			elseif op == 13 then
				return core.multiply(sets, d, n, d, nil, false)
			end
			return core.data(LOW[op], sets, d, d, core.shifted(n, 0, 0))
		elseif extract(code, 11) == 1 then
			const t, by = extract(code, 8, 3), fixed(extract(code, 0, 8) * 4)
			return core.transfer(true, 4, false, t, 15, by, true, false)
		end
		d += extract(code, 7) * 8
		const from, kind = extract(code, 3, 4), extract(code, 8, 2)
		if kind == 3 then
			if extract(code, 0, 3) ~= 0 then
				return nil
			end
			return core.jumpTo(from, if extract(code, 7) == 1 then core.link(2) else nil)
		end
		const second = core.shifted(from, 0, 0)
		return core.data(({ [0] = 4, [1] = 10, [2] = 13 })[kind], kind == 1, d, d, second)
	end

	const function shortBranch(code: number, pc: number): Step?
		const condition = extract(code, 8, 4)
		if condition == 15 then
			return core.syscall()
		elseif condition == 14 then
			return ArmState.trap("udf", extract(code, 0, 8))
		end
		const holds = ArmState.condition(r, condition)
		const to = pc + 5 + ArmState.signed(code, 0, 8) * 2
		return function()
			return if holds() then to else nil
		end
	end

	const function short(code: number, pc: number, sets: boolean): Step?
		const group = extract(code, 12, 4)
		const d, n, m = extract(code, 0, 3), extract(code, 3, 3), extract(code, 6, 3)
		const byte = extract(code, 0, 8)
		if group <= 1 then
			return shiftOrAdd(code, sets)
		elseif group <= 3 then
			const op, at = extract(code, 11, 2), extract(code, 8, 3)
			return core.data(
				({ [0] = 13, [1] = 10, [2] = 4, [3] = 2 })[op],
				sets,
				at,
				if op == 0 then 0 else at,
				core.constant(byte)
			)
		elseif group == 4 then
			return lowOrHigh(code, sets)
		elseif group == 5 then
			const kind = extract(code, 9, 3)
			const second = core.shifted(m, 0, 0)
			const signed = kind == 3 or kind == 7
			return core.transfer(kind >= 3, SIZES[kind], signed, d, n, function()
				return (second())
			end, true, false)
		elseif group <= 8 then
			const bytes = if group == 6 then 4 elseif group == 7 then 1 else 2
			const by = fixed(extract(code, 6, 5) * bytes)
			return core.transfer(extract(code, 11) == 1, bytes, false, d, n, by, true, false)
		elseif group == 9 then
			const t, by = extract(code, 8, 3), fixed(byte * 4)
			return core.transfer(extract(code, 11) == 1, 4, false, t, STACK, by, true, false)
		elseif group == 10 then
			const isStack = extract(code, 11) == 1
			const second = core.constant(byte * 4)
			return core.data(
				4,
				false,
				extract(code, 8, 3),
				if isStack then STACK else 15,
				second,
				true
			)
		elseif group == 11 then
			return nil
		elseif group == 12 then
			const loads, base = extract(code, 11) == 1, extract(code, 8, 3)
			const writes = not loads or not btest(byte, lshift(1, base))
			return core.multiple(loads, byte, base, true, false, writes)
		elseif group == 13 then
			return shortBranch(code, pc)
		end
		return core.jump(pc + 5 + ArmState.signed(code, 0, 11) * 2)
	end

	const function miscellaneous(code: number, pc: number): Step?
		const op = extract(code, 8, 4)
		const d, m, kind = extract(code, 0, 3), extract(code, 3, 3), extract(code, 6, 2)
		if op == 0 then
			const by = extract(code, 0, 7) * 4
			const way = if extract(code, 7) == 1 then 2 else 4
			return core.data(way, false, STACK, STACK, core.constant(by))
		elseif op % 2 == 1 and op % 8 <= 3 then
			-- `cbz` and `cbnz`.
			const at, wants = core.source(d), op >= 8
			const to = pc + 5 + extract(code, 3, 5) * 2 + extract(code, 9) * 64
			return function()
				return if (r[at] ~= 0) == wants then to else nil
			end
		elseif op == 2 then
			return core.extend(kind < 2, if kind % 2 == 0 then 16 else 8, d, 15, m, 0)
		elseif op == 4 or op == 5 then
			const list = extract(code, 0, 8) + extract(code, 8) * 2 ^ LINK
			return core.multiple(false, list, STACK, false, true, true)
		elseif op == 12 or op == 13 then
			const list = extract(code, 0, 8) + extract(code, 8) * 0x8000
			return core.multiple(true, list, STACK, true, false, true)
		elseif op == 10 then
			const name = ({ [0] = "rev", [1] = "rev16", [3] = "revsh" })[kind]
			return if name then core.turned(name, d, m) else nil
		elseif op == 14 then
			return ArmState.trap("bkpt", extract(code, 0, 8))
		elseif op == 15 then
			const state = extract(code, 0, 8)
			if state % 16 == 0 then
				return if state < 0x50 then core.nothing() else nil
			end
			return function()
				r[ArmState.IT] = state
				return nil
			end
		end
		return nil
	end

	const function field(code: number): number
		return extract(code, 26) * 0x800 + extract(code, 12, 3) * 0x100 + extract(code, 0, 8)
	end

	const function constant(code: number): Arm32.Operand
		const value = field(code)
		const byte, kind = value % 256, value // 256
		if kind >= 4 then
			const word = rrotate(128 + value % 128, value // 128)
			return core.constant(word, word // 0x80000000)
		end
		const spread = ({ [0] = 1, [1] = 0x10001, [2] = 0x1000100, [3] = 0x1010101 })[kind]
		return core.constant(byte * spread)
	end

	const function data(code: number): Step?
		const op, sets = extract(code, 21, 4), extract(code, 20) == 1
		const n, d = extract(code, 16, 4), extract(code, 8, 4)
		const second = if extract(code, 28) == 1 then
				constant(code)
			else
				core.shifted(
					extract(code, 0, 4),
					extract(code, 4, 2),
					extract(code, 12, 3) * 4 + extract(code, 6, 2)
				)
		const as: number? = WIDE[op]
		if op == 6 and extract(code, 28) == 0 then
			const top = extract(code, 5) == 1
			return if sets or extract(code, 4) == 1 then nil else core.pack(top, d, n, second)
		end
		if d == 15 and sets and COMPARES[op] then
			return core.data(COMPARES[op], true, 0, n, second)
		elseif n == 15 and (op == 2 or op == 3) then
			return core.data(if op == 2 then 13 else 15, sets, d, 0, second)
		end
		return if as then core.data(as, sets, d, n, second) else nil
	end

	const function plainConstant(code: number): Step?
		const op, n, d = extract(code, 20, 5), extract(code, 16, 4), extract(code, 8, 4)
		const value = field(code)
		const low, width = extract(code, 12, 3) * 4 + extract(code, 6, 2), extract(code, 0, 5)
		if op == 0 or op == 10 then
			return core.data(if op == 0 then 4 else 2, false, d, n, core.constant(value), true)
		elseif op == 4 then
			return core.data(13, false, d, 0, core.constant(n * 0x1000 + value))
		elseif op == 12 then
			return core.moveTop(d, n * 0x1000 + value)
		elseif op == 16 or op == 18 or op == 24 or op == 26 then
			const signed, right = op < 24, op % 4 == 2
			if right and low == 0 then
				const bits = if signed then width + 1 else width
				return core.saturateHalves(signed, bits, d, n)
			end
			const second = core.shifted(n, if right then 2 else 0, low)
			return core.saturate(signed, if signed then width + 1 else width, d, second)
		elseif op == 20 or op == 28 then
			return core.field(op == 20, d, n, low, width + 1)
		elseif op == 22 then
			return core.insert(d, n, low, width)
		end
		return nil
	end

	const function branch(code: number, pc: number): Step?
		const s, j1, j2 = extract(code, 26), extract(code, 13), extract(code, 11)
		const low = extract(code, 0, 11) * 2
		const links, isPlain = extract(code, 14) == 1, extract(code, 12) == 1
		if links or isPlain then
			local far = extract(code, 16, 10) * 0x1000 + low
			far += (if j1 == s then 0x800000 else 0) + (if j2 == s then 0x400000 else 0)
			far -= s * 0x1000000
			if links and not isPlain then
				-- `blx`, to A32 code at a whole word.
				return core.jump(pc + 4 - (pc + 4) % 4 + far, core.link(4))
			end
			return core.jump(pc + 5 + far, if links then core.link(4) else nil)
		end
		const condition = extract(code, 22, 4)
		if condition < 14 then
			const away = j2 * 0x80000 + j1 * 0x40000 + extract(code, 16, 6) * 0x1000 + low
			const to = pc + 5 + away - s * 0x100000
			const holds = ArmState.condition(r, condition)
			return function()
				return if holds() then to else nil
			end
		end
		const top = band(code, 0xFFFFFFF0)
		if top == 0xF3BF8F60 then
			return core.refetch()
		elseif top == 0xF3BF8F20 or top == 0xF3BF8F40 or top == 0xF3BF8F50 then
			return core.nothing()
		elseif band(code, 0xFFFFFF00) == 0xF3AF8000 then
			return core.nothing()
		elseif band(code, 0xFFFFF0FF) == 0xF3EF8000 then
			return core.flags(extract(code, 8, 4))
		elseif band(code, 0xFFF0F3FF) == 0xF3808000 and extract(code, 10, 2) > 0 then
			return core.setFlags(extract(code, 10, 2), core.shifted(extract(code, 16, 4), 0, 0))
		elseif band(code, 0xFFF0F000) == 0xF7F0A000 then
			return ArmState.trap("udf", extract(code, 16, 4) * 0x1000 + extract(code, 0, 12))
		end
		return nil
	end

	const function single(code: number): Step?
		const n, t = extract(code, 16, 4), extract(code, 12, 4)
		const loads, size = extract(code, 20) == 1, extract(code, 21, 2)
		const bytes, signed = 2 ^ size, extract(code, 24) == 1
		const up = extract(code, 23) == 1
		if size == 3 or (signed and (not loads or size == 2)) then
			return nil
		elseif t == 15 and loads and size < 2 then
			return core.nothing()
		elseif up or n == 15 then
			local by = extract(code, 0, 12)
			by = if up then by else -by
			return core.transfer(loads, bytes, signed, t, n, fixed(by), true, false)
		elseif extract(code, 11) == 1 then
			const before, writes = extract(code, 10) == 1, extract(code, 8) == 1
			local by = extract(code, 0, 8)
			by = if extract(code, 9) == 1 then by else -by
			if not before and not writes then
				return nil
			end
			return core.transfer(loads, bytes, signed, t, n, fixed(by), before, writes)
		elseif extract(code, 6, 5) ~= 0 then
			return nil
		end
		const second = core.shifted(extract(code, 0, 4), 0, extract(code, 4, 2))
		return core.transfer(loads, bytes, signed, t, n, function()
			return (second())
		end, true, false)
	end

	const function double(code: number, pc: number): Step?
		const n, t = extract(code, 16, 4), extract(code, 12, 4)
		const u, s = extract(code, 8, 4), extract(code, 0, 4)
		local by, loads = extract(code, 0, 8) * 4, extract(code, 20) == 1
		const mode, kind = extract(code, 21, 4), extract(code, 4, 4)
		if mode == 2 then
			const access = core.transfer(loads, 4, false, t, n, fixed(by), true, false)
			return core.exclusive(access, n, if loads then nil else u)
		elseif mode == 6 and kind <= 1 and loads then
			-- `tbb` and `tbh`, whose base may be `pc` itself.
			const base, index = core.source(n), core.source(s)
			const load = ArmState.loader(cpu, 1 + kind, false)
			return function()
				const by2 = load(r[base], r[index] * (1 + kind))
				return pc + 5 + 2 * by2
			end
		elseif mode == 6 then
			local access
			const plain = kind >= 8 and kind < 12
			if kind % 4 == 3 then
				access = core.pair(loads, t, u, n, fixed(0), true, false)
			elseif kind >= 4 then
				access = core.transfer(loads, 2 ^ (kind % 4), false, t, n, fixed(0), true, false)
			end
			return if plain then access else core.exclusive(access, n, if loads then nil else s)
		end
		const before, writes = extract(code, 24) == 1, extract(code, 21) == 1
		if not before and not writes then
			return nil
		end
		by = if extract(code, 23) == 1 then by else -by
		return core.pair(loads, t, u, n, fixed(by), before, writes)
	end

	const function multiply(code: number): Step?
		const op, kind = extract(code, 20, 4), extract(code, 4, 4)
		const n, a = extract(code, 16, 4), extract(code, 12, 4)
		const d, m = extract(code, 8, 4), extract(code, 0, 4)
		const plus: number? = if a == 15 then nil else a
		if op == 0 and kind <= 1 then
			return core.multiply(false, d, n, m, if kind == 1 then a else plus, kind == 1)
		elseif op == 1 and kind < 4 then
			return core.multiplyHalves(kind >= 2, kind % 2 == 1, d, n, m, plus)
		elseif (op == 2 or op == 4) and kind <= 1 then
			return core.multiplyBoth(kind == 1, op == 4, d, n, m, plus)
		elseif op == 7 and kind == 0 then
			return core.distance(d, n, m, plus)
		elseif (op == 12 or op == 13) and kind >= 12 and kind < 14 then
			return core.addBothLong(kind == 13, op == 13, a, d, n, m)
		elseif op == 3 and kind <= 1 then
			return core.multiplyHalves(nil, kind == 1, d, n, m, plus)
		elseif op == 5 and kind <= 1 then
			return core.multiplyHigh(kind == 1, d, n, m, plus, false)
		elseif op == 6 and kind <= 1 then
			return core.multiplyHigh(kind == 1, d, n, m, a, true)
		elseif (op == 9 or op == 11) and kind == 15 then
			return core.divide(op == 9, d, n, m)
		elseif op == 12 and kind >= 8 and kind < 12 then
			return core.addHalvesLong(kind >= 10, kind % 2 == 1, a, d, n, m)
		elseif op >= 8 and op % 2 == 0 and (kind == 0 or op == 14 and kind == 6) then
			return core.multiplyLong(false, op == 8 or op == 12, op >= 12, kind == 6, a, d, n, m)
		end
		return nil
	end

	const function register(code: number): Step?
		const op, kind = extract(code, 20, 4), extract(code, 4, 4)
		const n, d, m = extract(code, 16, 4), extract(code, 8, 4), extract(code, 0, 4)
		if op < 8 and kind == 0 then
			return core.data(13, op % 2 == 1, d, 0, core.shiftedBy(n, op // 2, m))
		elseif op < 8 and kind >= 8 and op % 4 < 2 then
			const bits = if op >= 4 then 8 else 16
			return core.extend(op % 2 == 0, bits, d, n, m, kind % 4 * 8)
		elseif (op == 2 or op == 3) and kind >= 8 and kind < 12 then
			return core.extendHalves(op == 2, d, n, m, kind % 4 * 8)
		elseif op >= 8 and kind < 8 and kind % 4 < 3 then
			const name = PARALLEL[op]
			return if name then core.parallel(kind < 4, kind % 4, name, d, n, m) else nil
		elseif op == 8 and kind >= 8 and kind < 12 then
			return core.addSaturating(kind % 2 == 1, kind >= 10, d, m, n)
		elseif op == 10 and kind == 8 then
			return core.select(d, n, m)
		elseif op == 9 and kind >= 8 and kind < 12 then
			const names = { [8] = "rev", [9] = "rev16", [10] = "rbit", [11] = "revsh" }
			return core.turned(names[kind], d, m)
		elseif op == 11 and kind == 8 then
			return core.turned("clz", d, m)
		elseif (op == 12 or op == 13) and kind >= 8 and kind < 12 then
			return core.checksum(kind % 4, op == 13, d, n, m)
		end
		return nil
	end

	const function wide(code: number, pc: number): Step?
		const group = extract(code, 25, 4)
		if group == 4 then
			if extract(code, 22) == 1 then
				return double(code, pc)
			end
			const up = extract(code, 23) == 1
			if up == (extract(code, 24) == 1) then
				return nil
			end
			return core.multiple(
				extract(code, 20) == 1,
				extract(code, 0, 16),
				extract(code, 16, 4),
				up,
				not up,
				extract(code, 21) == 1
			)
		elseif group == 5 then
			return data(code)
		elseif group >= 8 and group < 12 then
			if extract(code, 15) == 1 then
				return branch(code, pc)
			elseif extract(code, 25) == 0 then
				return data(code)
			end
			return plainConstant(code)
		elseif group == 12 and (extract(code, 24) == 0 or extract(code, 20) == 1) then
			return single(code)
		elseif group == 13 then
			return if extract(code, 24) == 0 then register(code) else multiply(code)
		end
		-- The rest is A32's floats and vectors, some with other top bits.
		const top = extract(code, 24, 8)
		if top == 0xEF or top == 0xFF then
			code = 0xF2000000 + extract(code, 28) * 0x1000000 + code % 0x1000000
		elseif top == 0xF9 then
			code = 0xF4000000 + code % 0x1000000
		end
		return if core.isBarrier(code) then
				core.nothing()
			else
				core.readsThread(code) or vector(code)
	end

	return function(code, pc, state)
		core.begin(pc, true)
		local step: Step?
		if code >= 0x10000 then
			step = wide(code, pc)
		elseif extract(code, 12, 4) == 11 then
			step = miscellaneous(code, pc)
		else
			-- The short forms set the flags except inside an `it` block, where only compares do.
			step = short(code, pc, state == 0)
		end
		if not step then
			return nil
		end
		const whole = core.finish(step)
		if state == 0 or state >= 0xE0 then
			return whole
		end
		const holds = ArmState.condition(r, state // 16)
		return function()
			if holds() then
				return whole()
			end
			return nil
		end
	end
end
