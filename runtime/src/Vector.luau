--!strict
-- The RISC-V vector unit: 32 registers in a buffer, with `vl` and `vtype`. Generated code calls a
-- method per instruction, `vadd.vv` as `vadd_vv`, with register numbers and the scalar operands.
-- `vm` is 0 for a masked instruction. Elements that are off or past `vl` keep their value.
local VectorCrypto = require("./VectorCrypto")
local VectorFloat = require("./VectorFloat")
local VectorInt = require("./VectorInt")

type Method = (...number) -> ...number

export type Vector = { [string]: Method }

local TWO_32 = 4294967296
local TWO_31 = 2147483648
local MAX = 0xFFFFFFFF
local ILL = TWO_31

local band, bor, bxor, btest, lshift = bit32.band, bit32.bor, bit32.bxor, bit32.btest, bit32.lshift
local readu8, readu16, readu32 = buffer.readu8, buffer.readu16, buffer.readu32
local writeu8, writeu16, writeu32 = buffer.writeu8, buffer.writeu16, buffer.writeu32

local function illegal(why: string): never
	error(`lasm: illegal vector instruction: {why}`, 0)
end

-- Extends an element of `n` bits to `to` bits, at most 32.
local function extend(x: number, n: number, to: number): number
	return if x >= 2 ^ (n - 1) then x + 2 ^ to - 2 ^ n else x
end

type Shape = { op: string, a: number, b: number, d: number, signedA: boolean, signedB: boolean }

local function shape(op: string, a: number, b: number, d: number, sa: boolean, sb: boolean): Shape
	return { op = op, a = a, b = b, d = d, signedA = sa, signedB = sb }
end

-- Widths are in units of SEW: the first source, the second and the destination.
local BINARY: { [string]: Shape } = {}
for name in VectorInt.narrow do
	BINARY[`v{name}`] = shape(name, 1, 1, 1, false, false)
end
BINARY["vclmul"] = shape("clmul", 1, 1, 1, false, false)
BINARY["vclmulh"] = shape("clmulh", 1, 1, 1, false, false)
for _, op in { "add", "sub" } do
	for _, sign in { "", "u" } do
		BINARY[`vw{op}{sign}`] = shape(op, 1, 1, 2, sign == "", sign == "")
		BINARY[`vw{op}{sign}.w`] = shape(op, 2, 1, 2, false, sign == "")
	end
end
BINARY["vwmulu"] = shape("mul", 1, 1, 2, false, false)
BINARY["vwmul"] = shape("mul", 1, 1, 2, true, true)
BINARY["vwmulsu"] = shape("mul", 1, 1, 2, true, false)
BINARY["vwsll"] = shape("sll", 1, 1, 2, false, false)
BINARY["vnsrl.w"] = shape("srl", 2, 1, 1, false, false)
BINARY["vnsra.w"] = shape("sra", 2, 1, 1, false, false)
BINARY["vnclipu.w"] = shape("clipu", 2, 1, 1, false, false)
BINARY["vnclip.w"] = shape("clip", 2, 1, 1, false, false)

-- How a multiply-add combines `vd`, `vs2` and the other source.
type Triple = { wide: boolean, negate: boolean, onto: boolean, signedA: boolean, signedB: boolean }

local function triple(
	wide: boolean,
	negate: boolean,
	onto: boolean,
	sa: boolean,
	sb: boolean
): Triple
	return { wide = wide, negate = negate, onto = onto, signedA = sa, signedB = sb }
end

local TERNARY: { [string]: Triple } = {
	vmacc = triple(false, false, true, false, false),
	vnmsac = triple(false, true, true, false, false),
	vmadd = triple(false, false, false, false, false),
	vnmsub = triple(false, true, false, false, false),
	vwmaccu = triple(true, false, true, false, false),
	vwmacc = triple(true, false, true, true, true),
	vwmaccsu = triple(true, false, true, false, true),
	vwmaccus = triple(true, false, true, true, false),
}

local MASKS: { [string]: (number, number) -> number } = {
	vmand = function(a, b)
		return band(a, b)
	end,
	vmnand = function(a, b)
		return 255 - band(a, b)
	end,
	vmandn = function(a, b)
		return a - band(a, b)
	end,
	vmxor = function(a, b)
		return bxor(a, b)
	end,
	vmor = function(a, b)
		return bor(a, b)
	end,
	vmnor = function(a, b)
		return 255 - bor(a, b)
	end,
	vmorn = function(a, b)
		return bor(a, 255 - b)
	end,
	vmxnor = function(a, b)
		return 255 - bxor(a, b)
	end,
}

local REDUCTIONS: { [string]: { op: string, wide: boolean, signed: boolean } } = {
	vwredsumu = { op = "add", wide = true, signed = false },
	vwredsum = { op = "add", wide = true, signed = true },
}
for _, op in { "and", "or", "xor", "minu", "min", "maxu", "max" } do
	REDUCTIONS[`vred{op}`] = { op = op, wide = false, signed = false }
end
REDUCTIONS["vredsum"] = { op = "add", wide = false, signed = false }

--- A vector unit with registers of `bytes` bytes. `at`, `atStore` and `span` check addresses.
local function new(
	bytes: number,
	mem: buffer,
	at: (number, number, number) -> number,
	atStore: (number, number, number) -> number,
	span: (number, number, number) -> boolean
): Vector
	local v = buffer.create(32 * bytes)
	local vl, vtype = 0, ILL
	-- LMUL is kept in eighths.
	local sew, lmul, vlmax = 8, 8, 0
	local vxrm, vxsat, vstart = 0, 0, 0

	local function ready()
		if vtype == ILL then
			illegal("vtype isn't set")
		end
	end

	-- For what can't go on from an element in the middle.
	local function fromFirst()
		if vstart ~= 0 then
			illegal(`it can't start at element {vstart}`)
		end
	end

	-- Checks a register that holds elements of `n` bits, and gives where its bytes start.
	local function group(reg: number, n: number): number
		ready()
		local size = lmul * n / sew
		if size > 8 then
			if size > 64 then
				illegal("a register group longer than 8")
			elseif reg % (size / 8) ~= 0 then
				illegal(`v{reg} can't start a group of {size / 8}`)
			end
		elseif size < 1 then
			illegal("LMUL is too small for this element width")
		end
		return reg * bytes
	end

	-- A result may share registers with a source of another width only where no element is written
	-- before it is read. A mask has elements of one bit.
	local function apart(vd: number, nd: number, vs: number, ns: number)
		if nd == ns then
			return
		end
		local d = math.max(1, lmul * nd / sew / 8)
		local size = lmul * ns / sew / 8
		local s = math.max(1, size)
		if vd + d <= vs or vs + s <= vd then
			return
		elseif if nd < ns then vd == vs else ns > 1 and size >= 1 and vs == vd + d - s then
			return
		end
		illegal(`v{vd} overlaps v{vs}`)
	end

	local function on(i: number): boolean
		return btest(readu8(v, i // 8), lshift(1, i % 8))
	end

	local function get(n: number, base: number, i: number): number
		if n == 32 then
			return readu32(v, base + 4 * i)
		elseif n == 8 then
			return readu8(v, base + i)
		end
		return readu16(v, base + 2 * i)
	end

	local function put(n: number, base: number, i: number, x: number)
		if n == 32 then
			writeu32(v, base + 4 * i, x)
		elseif n == 8 then
			writeu8(v, base + i, x)
		else
			writeu16(v, base + 2 * i, x)
		end
	end

	-- An element of `n` bits as 64 bits.
	local function pair(n: number, base: number, i: number, signed: boolean): (number, number)
		if n == 64 then
			return readu32(v, base + 8 * i), readu32(v, base + 8 * i + 4)
		end
		local x = get(n, base, i)
		if signed and x >= 2 ^ (n - 1) then
			return x + TWO_32 - 2 ^ n, MAX
		end
		return x, 0
	end

	local function putPair(n: number, base: number, i: number, lo: number, hi: number)
		if n == 64 then
			writeu32(v, base + 8 * i, lo)
			writeu32(v, base + 8 * i + 4, hi)
		else
			put(n, base, i, lo)
		end
	end

	local function setBit(base: number, i: number, value: boolean)
		local byte, bit = base + i // 8, lshift(1, i % 8)
		local old = readu8(v, byte)
		writeu8(v, byte, if value then bor(old, bit) else old - band(old, bit))
	end

	-- A scalar operand as an element of `n` bits: sign-extended to 64, or cut.
	local function scalar(x: number, n: number): (number, number)
		if n == 64 then
			return x, if x >= TWO_31 then MAX else 0
		end
		return if n == 32 then x else x % 2 ^ n, 0
	end

	local function masked(vd: number, vm: number)
		if vm == 0 and vd == 0 then
			illegal("a masked instruction can't write v0")
		end
	end

	-- `b` is a register number, or a scalar if `x`.
	local function binary(s: Shape, x: boolean): Method
		local narrow, wide = VectorInt.narrow[s.op], VectorInt.wide[s.op]
		return function(vd: number, vs2: number, src: number, vm: number)
			local na, nb, nd = s.a * sew, s.b * sew, s.d * sew
			local n = math.max(na, nd)
			if n > 64 then
				illegal("the result is wider than 64 bits")
			end
			local a, d = group(vs2, na), group(vd, nd)
			local b = if x then 0 else group(src, nb)
			masked(vd, vm)
			apart(vd, nd, vs2, na)
			if not x then
				apart(vd, nd, src, nb)
			end
			local xlo, xhi = 0, 0
			if x then
				xlo, xhi = scalar(src, nb)
			end
			if n == 64 then
				if nb < 64 and x and s.signedB and xlo >= 2 ^ (nb - 1) then
					xlo, xhi = extend(xlo, nb, 32), MAX
				end
				for i = vstart, vl - 1 do
					if vm == 1 or on(i) then
						local al, ah = pair(na, a, i, s.signedA)
						local bl, bh = xlo, xhi
						if not x then
							bl, bh = pair(nb, b, i, s.signedB)
						end
						local lo, hi, full = wide(al, ah, bl, bh, vxrm)
						if full then
							vxsat = 1
						end
						putPair(nd, d, i, lo, hi)
					end
				end
				return
			elseif not narrow then
				illegal("a carry-less multiply takes 64-bit elements")
			end
			local m = 2 ^ n
			if x and s.signedB then
				xlo = extend(xlo, nb, n)
			end
			if na == n and nb == n and nd == n then
				for i = vstart, vl - 1 do
					if vm == 1 or on(i) then
						local r, full =
							narrow(get(n, a, i), if x then xlo else get(n, b, i), m, n, vxrm)
						if full then
							vxsat = 1
						end
						put(n, d, i, r)
					end
				end
				return
			end
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					local p, q = get(na, a, i), if x then xlo else get(nb, b, i)
					if s.signedA then
						p = extend(p, na, n)
					end
					if s.signedB and not x then
						q = extend(q, nb, n)
					end
					local r, full = narrow(p, q, m, n, vxrm)
					if full then
						vxsat = 1
					end
					put(nd, d, i, r)
				end
			end
		end
	end

	local function ternary(s: Triple, x: boolean): Method
		local add, sub = VectorInt.narrow.add, VectorInt.narrow.sub
		local mul, wideMul = VectorInt.narrow.mul, VectorInt.wide.mul
		return function(vd: number, vs2: number, src: number, vm: number)
			local n = if s.wide then 2 * sew else sew
			if n > 64 then
				illegal("the result is wider than 64 bits")
			end
			local a, d = group(vs2, sew), group(vd, n)
			local b = if x then 0 else group(src, sew)
			masked(vd, vm)
			apart(vd, n, vs2, sew)
			if not x then
				apart(vd, n, src, sew)
			end
			local m = 2 ^ n
			local xlo, xhi = 0, 0
			if x then
				xlo, xhi = scalar(src, sew)
				if s.wide and s.signedB and xlo >= 2 ^ (sew - 1) then
					xlo, xhi = extend(xlo, sew, math.min(n, 32)), MAX
				end
			end
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					if n == 64 then
						local al, ah = pair(sew, a, i, s.signedA)
						local bl, bh = xlo, xhi
						if not x then
							bl, bh = pair(sew, b, i, s.signedB)
						end
						local cl, ch = pair(64, d, i, false)
						if not s.onto then
							al, ah, cl, ch = cl, ch, al, ah
						end
						local pl, ph = wideMul(al, ah, bl, bh, 0)
						if s.negate then
							putPair(64, d, i, VectorInt.sub(cl, ch, pl, ph))
						else
							putPair(64, d, i, VectorInt.add(cl, ch, pl, ph))
						end
					else
						local p, q = get(sew, a, i), if x then xlo else get(sew, b, i)
						if s.wide then
							p = if s.signedA then extend(p, sew, n) else p
							q = if s.signedB and not x then extend(q, sew, n) else q
						end
						local c = get(n, d, i)
						if not s.onto then
							p, c = c, p
						end
						local step = if s.negate then sub else add
						put(n, d, i, step(c, mul(p, q, m, n, 0), m, n, 0))
					end
				end
			end
		end
	end

	local function compare(op: string, x: boolean): Method
		local narrow, wide = VectorInt.narrowTests[op], VectorInt.wideTests[op]
		return function(vd: number, vs2: number, src: number, vm: number)
			local n, a = sew, group(vs2, sew)
			local b = if x then 0 else group(src, n)
			local d, m = vd * bytes, 2 ^ n
			apart(vd, 1, vs2, n)
			if not x then
				apart(vd, 1, src, n)
			end
			local xlo, xhi = 0, 0
			if x then
				xlo, xhi = scalar(src, n)
			end
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					if n == 64 then
						local al, ah = pair(64, a, i, false)
						local bl, bh = xlo, xhi
						if not x then
							bl, bh = pair(64, b, i, false)
						end
						setBit(d, i, wide(al, ah, bl, bh))
					else
						setBit(d, i, narrow(get(n, a, i), if x then xlo else get(n, b, i), m))
					end
				end
			end
		end
	end

	-- Add or subtract with the carry in v0, giving the result or the carry out of it.
	local function carry(subtract: boolean, out: boolean, x: boolean, takes: boolean): Method
		return function(vd: number, vs2: number, src: number)
			local n, a = sew, group(vs2, sew)
			local b = if x then 0 else group(src, n)
			local d = if out then vd * bytes else group(vd, n)
			if not out and vd == 0 then
				illegal("a masked instruction can't write v0")
			end
			if out then
				apart(vd, 1, vs2, n)
				if not x then
					apart(vd, 1, src, n)
				end
			end
			local xlo, xhi = 0, 0
			if x then
				xlo, xhi = scalar(src, n)
			end
			local sign = if subtract then -1 else 1
			for i = vstart, vl - 1 do
				local c = if takes and on(i) then 1 else 0
				local al, ah = pair(n, a, i, false)
				local bl, bh = xlo, xhi
				if not x then
					bl, bh = pair(n, b, i, false)
				end
				local m = if n == 64 then TWO_32 else 2 ^ n
				local lo = al + sign * (bl + c)
				local over = lo // m
				local hi = 0
				if n == 64 then
					hi = ah + sign * bh + over
					over = hi // m
				end
				if out then
					setBit(d, i, over ~= 0)
				else
					putPair(n, d, i, lo % m, hi % m)
				end
			end
		end
	end

	-- Copies elements on or off by v0: `vmerge`, or a move if `always`.
	local function merge(x: boolean, always: boolean): Method
		return function(vd: number, vs2: number, src: number)
			local n = sew
			local d = group(vd, n)
			local a = if always then d else group(vs2, n)
			local b = if x then 0 else group(src, n)
			if not always and vd == 0 then
				illegal("a masked instruction can't write v0")
			end
			local xlo, xhi = 0, 0
			if x then
				xlo, xhi = scalar(src, n)
			end
			for i = vstart, vl - 1 do
				if not always and not on(i) then
					putPair(n, d, i, pair(n, a, i, false))
				elseif x then
					putPair(n, d, i, xlo, xhi)
				else
					putPair(n, d, i, pair(n, b, i, false))
				end
			end
		end
	end

	local function widened(signed: boolean, by: number): Method
		return function(vd: number, vs2: number, vm: number)
			local from = sew / by
			if from < 8 then
				illegal("the source is narrower than 8 bits")
			end
			local a, d = group(vs2, from), group(vd, sew)
			masked(vd, vm)
			apart(vd, sew, vs2, from)
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					local lo, hi = pair(from, a, i, signed)
					putPair(sew, d, i, if sew < 32 then lo % 2 ^ sew else lo, hi)
				end
			end
		end
	end

	local function reduction(r: { op: string, wide: boolean, signed: boolean }): Method
		local narrow, wide = VectorInt.narrow[r.op], VectorInt.wide[r.op]
		return function(vd: number, vs2: number, vs1: number, vm: number)
			local n = if r.wide then 2 * sew else sew
			if n > 64 then
				illegal("the result is wider than 64 bits")
			end
			local a = group(vs2, sew)
			fromFirst()
			if vl == 0 then
				return
			end
			local lo, hi = pair(n, vs1 * bytes, 0, false)
			local m = 2 ^ n
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					if n == 64 then
						local bl, bh = pair(sew, a, i, r.signed)
						lo, hi = wide(lo, hi, bl, bh, 0)
					else
						local b = get(sew, a, i)
						if r.signed then
							b = extend(b, sew, n)
						end
						lo = narrow(lo, b, m, n, 0)
					end
				end
			end
			putPair(n, vd * bytes, 0, lo, hi)
		end
	end

	-- Every load and store of elements at an address each. `index` is a register, `stride` a step.
	local function transfer(
		store: boolean,
		width: number,
		fields: number,
		first: boolean
	): (number, number, number, number, number, number) -> ()
		local check = if store then atStore else at
		return function(vd, base, vm, stride, index, wide)
			local n = if width == 0 then sew else width
			local size = n / 8
			local d = group(vd, n)
			local each = math.max(1, lmul * n / sew / 8)
			if fields * each > 8 or vd + fields * each > 32 then
				illegal("the segments need more registers than there are")
			end
			local ix = if wide == 0 then 0 else group(index, wide)
			if not store then
				masked(vd, vm)
				if wide ~= 0 and fields == 1 then
					apart(vd, n, index, wide)
				elseif
					wide ~= 0
					and vd < index + lmul * wide / sew / 8
					and index < vd + fields * each
				then
					illegal(`v{vd} overlaps v{index}`)
				end
			end
			if
				vm == 1
				and stride == size * fields
				and wide == 0
				and fields == 1
				and vstart == 0
			then
				local all = vl * size
				if vl > 0 and span(base, 0, all) then
					local from = check(base, 0, all)
					if store then
						buffer.copy(mem, from, v, d, all)
					else
						buffer.copy(v, d, mem, from, all)
					end
					return
				end
			end
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					local offset = if wide == 0 then i * stride else (pair(wide, ix, i, false))
					for f = 0, fields - 1 do
						local step = offset + f * size
						if first and i > 0 and not span(base, step, size) then
							vl = i
							return
						end
						local from = check(base, step, size)
						local to = d + f * each * bytes + i * size
						if store then
							buffer.copy(mem, from, v, to, size)
						else
							buffer.copy(v, to, mem, from, size)
						end
					end
				end
			end
		end
	end

	local function whole(vd: number, base: number, store: boolean, size: number, from: number)
		if from >= size then
			return
		end
		local to = vd * bytes + from
		size -= from
		if store then
			buffer.copy(mem, atStore(base, from, size), v, to, size)
		else
			buffer.copy(v, to, mem, at(base, from, size), size)
		end
	end

	local function overlap(vd: number, vs: number, nd: number, ns: number)
		if
			vd < vs + math.max(1, lmul * ns / sew / 8)
			and vs < vd + math.max(1, lmul * nd / sew / 8)
		then
			illegal(`v{vd} overlaps v{vs}`)
		end
	end

	-- `pick` gives which element of `vs2` goes to `i`, or nil for a zero.
	local function gathered(vd: number, vs2: number, vm: number, pick: (number) -> number?)
		local n = sew
		local a, d = group(vs2, n), group(vd, n)
		masked(vd, vm)
		overlap(vd, vs2, n, n)
		for i = vstart, vl - 1 do
			if vm == 1 or on(i) then
				local from = pick(i)
				if from then
					putPair(n, d, i, pair(n, a, from, false))
				else
					putPair(n, d, i, 0, 0)
				end
			end
		end
	end

	local function firstSet(vs2: number, vm: number): number
		for i = vstart, vl - 1 do
			if (vm == 1 or on(i)) and btest(readu8(v, vs2 * bytes + i // 8), lshift(1, i % 8)) then
				return i
			end
		end
		return -1
	end

	-- `vmsbf`, `vmsif` and `vmsof`: the bits before the first set one, up to it, or only it.
	local function around(before: boolean, itself: boolean): Method
		return function(vd: number, vs2: number, vm: number)
			ready()
			fromFirst()
			masked(vd, vm)
			overlap(vd, vs2, 1, 1)
			local first = firstSet(vs2, vm)
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					local value = if i == first then itself else before and (first < 0 or i < first)
					setBit(vd * bytes, i, value)
				end
			end
		end
	end

	local slides: { [string]: Method } = {}
	function slides.vslideup(vd: number, vs2: number, by: number, vm: number)
		local n = sew
		local a, d = group(vs2, n), group(vd, n)
		masked(vd, vm)
		overlap(vd, vs2, n, n)
		for i = math.max(by, vstart), vl - 1 do
			if vm == 1 or on(i) then
				putPair(n, d, i, pair(n, a, i - by, false))
			end
		end
	end
	function slides.vslidedown(vd: number, vs2: number, by: number, vm: number)
		local n = sew
		local a, d = group(vs2, n), group(vd, n)
		masked(vd, vm)
		for i = vstart, vl - 1 do
			if vm == 1 or on(i) then
				if i + by < vlmax then
					putPair(n, d, i, pair(n, a, i + by, false))
				else
					putPair(n, d, i, 0, 0)
				end
			end
		end
	end

	local function slideOne(
		vd: number,
		vs2: number,
		lo: number,
		hi: number,
		up: boolean,
		vm: number
	)
		if vstart >= vl then
			return
		end
		local d = group(vd, sew)
		local last = if up then 0 else vl - 1
		if up then
			slides.vslideup(vd, vs2, 1, vm)
		else
			-- What lands on the last element is written over below.
			slides.vslidedown(vd, vs2, 1, vm)
		end
		if last >= vstart and (vm == 1 or on(last)) then
			putPair(sew, d, last, lo, hi)
		end
	end

	local resume: () -> ()
	local unit: { [string]: any } = {
		vsetvl = function(avl: number, kind: number, keep: number): number
			if kind ~= vtype then
				local width, code = 8 * 2 ^ (kind // 8 % 8), kind % 8
				local mul = if code < 4 then 8 * 2 ^ code else 2 ^ (code - 5)
				if kind >= 256 or code == 4 or width > 64 or width > mul * 8 then
					vtype, vl, vlmax = ILL, 0, 0
					return 0
				end
				vtype, sew, lmul = kind, width, mul
				vlmax = bytes * mul / width
			end
			vl = math.min(if keep == 1 then vl else avl, vlmax)
			return vl
		end,
		read = function(csr: number): number
			if csr == 0xC20 then
				return vl
			elseif csr == 0xC21 then
				return vtype
			elseif csr == 0xC22 then
				return bytes
			elseif csr == 9 then
				return vxsat
			elseif csr == 10 then
				return vxrm
			elseif csr == 15 then
				return 2 * vxrm + vxsat
			end
			return vstart
		end,
		write = function(csr: number, value: number)
			if csr == 9 then
				vxsat = value % 2
			elseif csr == 10 then
				vxrm = value % 4
			elseif csr == 15 then
				vxsat, vxrm = value % 2, value // 2 % 4
			else
				local before = vstart
				vstart = value % (8 * bytes)
				if before == 0 and vstart ~= 0 then
					resume()
				end
			end
		end,
		load = function(vd: number, base: number, count: number, width: number)
			whole(vd, base, false, count * bytes, vstart * width)
		end,
		store = function(vd: number, base: number, count: number)
			whole(vd, base, true, count * bytes, vstart)
		end,
		vlm_v = function(vd: number, base: number)
			ready()
			whole(vd, base, false, math.ceil(vl / 8), vstart)
		end,
		vsm_v = function(vd: number, base: number)
			ready()
			whole(vd, base, true, math.ceil(vl / 8), vstart)
		end,
		vmvr = function(vd: number, vs2: number, count: number)
			local from = math.min(vstart * sew / 8, count * bytes)
			buffer.copy(v, vd * bytes + from, v, vs2 * bytes + from, count * bytes - from)
		end,
		vmv_x_s = function(vs2: number): number
			group(0, sew)
			local lo = pair(sew, vs2 * bytes, 0, true)
			return lo
		end,
		vmv_s_x = function(vd: number, x: number)
			group(0, sew)
			if vstart < vl then
				putPair(sew, vd * bytes, 0, scalar(x, sew))
			end
		end,
		vcpop_m = function(vs2: number, vm: number): number
			ready()
			fromFirst()
			local count = 0
			for i = vstart, vl - 1 do
				if
					(vm == 1 or on(i))
					and btest(readu8(v, vs2 * bytes + i // 8), lshift(1, i % 8))
				then
					count += 1
				end
			end
			return count
		end,
		vfirst_m = function(vs2: number, vm: number): number
			ready()
			fromFirst()
			return firstSet(vs2, vm) % TWO_32
		end,
		vmsbf_m = around(true, false),
		vmsif_m = around(true, true),
		vmsof_m = around(false, true),
		vid_v = function(vd: number, vm: number)
			local d = group(vd, sew)
			masked(vd, vm)
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					putPair(sew, d, i, i % 2 ^ sew, 0)
				end
			end
		end,
		viota_m = function(vd: number, vs2: number, vm: number)
			local d = group(vd, sew)
			fromFirst()
			masked(vd, vm)
			overlap(vd, vs2, sew, 1)
			local count = 0
			for i = vstart, vl - 1 do
				if vm == 1 or on(i) then
					local bit = btest(readu8(v, vs2 * bytes + i // 8), lshift(1, i % 8))
					putPair(sew, d, i, count % 2 ^ sew, 0)
					count += if bit then 1 else 0
				end
			end
		end,
		vslideup_vx = slides.vslideup,
		vslidedown_vx = slides.vslidedown,
		vslide1up_vx = function(vd: number, vs2: number, x: number, vm: number)
			local lo, hi = scalar(x, sew)
			slideOne(vd, vs2, lo, hi, true, vm)
		end,
		vslide1down_vx = function(vd: number, vs2: number, x: number, vm: number)
			local lo, hi = scalar(x, sew)
			slideOne(vd, vs2, lo, hi, false, vm)
		end,
		vrgather_vx = function(vd: number, vs2: number, x: number, vm: number)
			gathered(vd, vs2, vm, function()
				return if x < vlmax then x else nil
			end)
		end,
		vcompress_vm = function(vd: number, vs2: number, vs1: number)
			local a, d = group(vs2, sew), group(vd, sew)
			fromFirst()
			overlap(vd, vs2, sew, sew)
			overlap(vd, vs1, sew, 1)
			local count = 0
			for i = vstart, vl - 1 do
				if btest(readu8(v, vs1 * bytes + i // 8), lshift(1, i % 8)) then
					putPair(sew, d, count, pair(sew, a, i, false))
					count += 1
				end
			end
		end,
	}
	local function indexed(from: number?): Method
		return function(vd: number, vs2: number, vs1: number, vm: number)
			local n = from or sew
			local index = group(vs1, n)
			overlap(vd, vs1, sew, n)
			gathered(vd, vs2, vm, function(i)
				local lo, hi = pair(n, index, i, false)
				return if hi == 0 and lo < vlmax then lo else nil
			end)
		end
	end
	unit.vrgather_vv, unit.vrgatherei16_vv = indexed(nil), indexed(16)
	for name, mask in MASKS do
		unit[`{name}_mm`] = function(vd: number, vs2: number, vs1: number)
			ready()
			if vstart >= vl then
				return
			end
			local a, b, d = vs2 * bytes, vs1 * bytes, vd * bytes
			local first, kept = vstart // 8, 2 ^ (vstart % 8) - 1
			local before = band(readu8(v, d + first), kept)
			for i = first, vl // 8 - 1 do
				writeu8(v, d + i, mask(readu8(v, a + i), readu8(v, b + i)))
			end
			local rest, i = 2 ^ (vl % 8) - 1, vl // 8
			if rest > 0 then
				local old = readu8(v, d + i)
				local fresh = mask(readu8(v, a + i), readu8(v, b + i))
				writeu8(v, d + i, old - band(old, rest) + band(fresh, rest))
			end
			if kept > 0 then
				local now = readu8(v, d + first)
				writeu8(v, d + first, now - band(now, kept) + before)
			end
		end
	end
	VectorCrypto.install(unit, {
		group = group,
		overlap = overlap,
		sew = function(): number
			return sew
		end,
		vl = function(): number
			return vl
		end,
		start = function(): number
			return vstart
		end,
		lmul = function(): number
			return lmul
		end,
		file = v,
		bytes = bytes,
	})
	VectorFloat.install(unit, {
		apart = apart,
		group = group,
		pair = pair,
		put = putPair,
		on = on,
		setBit = setBit,
		masked = masked,
		fromFirst = fromFirst,
		slideOne = slideOne,
		merge = function(vd: number, vs2: number, lo: number, hi: number, always: boolean)
			local n = sew
			local d = group(vd, n)
			local a = if always then d else group(vs2, n)
			for i = vstart, vl - 1 do
				if always or on(i) then
					putPair(n, d, i, lo, hi)
				else
					putPair(n, d, i, pair(n, a, i, false))
				end
			end
		end,
		sew = function(): number
			return sew
		end,
		vl = function(): number
			return vl
		end,
		start = function(): number
			return vstart
		end,
		file = v,
		bytes = bytes,
	})

	-- Most programs use few of the instructions, so each is made when it is first called.
	local function build(name: string): Method?
		local base, form = string.match(name, "^(%w+)_(%w+)$")
		if not base or not form then
			return nil
		end
		local x = string.sub(form, 2, 2) == "x"
		local shift = VectorInt.narrow[string.sub(base, 2)]
		if form == "v" and shift then
			local call = binary(BINARY[base], true)
			return function(vd: number, vs2: number, vm: number)
				call(vd, vs2, 0, vm)
			end
		end
		local move = string.match(form, "^vf(%d)$")
		if move then
			return widened(base == "vsext", tonumber(move) :: number)
		elseif base == "vmerge" or base == "vmv" then
			return merge(x, base == "vmv")
		elseif base == "vadc" or base == "vsbc" then
			return carry(base == "vsbc", false, x, true)
		elseif base == "vmadc" or base == "vmsbc" then
			return carry(base == "vmsbc", true, x, #form == 3)
		elseif REDUCTIONS[base] then
			return reduction(REDUCTIONS[base])
		elseif TERNARY[base] then
			return ternary(TERNARY[base], x)
		end
		local test = string.match(base, "^vm(s%w+)$")
		if test and VectorInt.narrowTests[test] then
			return compare(test, x)
		end
		local found = BINARY[if string.sub(form, 1, 1) == "w" then `{base}.w` else base]
		return if found then binary(found, x) else nil
	end

	-- `load_32_2_f`: elements of 32 bits in segments of 2, stopping early at a fault.
	local function access(name: string): Method?
		local kind, bits, fields, rest = string.match(name, "^(%l+)_(%d+)_(%d+)(_?f?)$")
		if not kind then
			return nil
		end
		return transfer(
			kind == "store",
			tonumber(bits) :: number,
			tonumber(fields) :: number,
			rest == "_f"
		) :: any
	end

	local made = {
		__index = function(self: any, name: string): Method
			local method = build(name) or access(name)
			if not method then
				error(`lasm: no vector operation {name}`, 0)
			end
			rawset(self, name, method)
			return method
		end,
	}

	-- Until an instruction has run, every method goes back to element 0 after it.
	function resume()
		local methods = table.clone(unit)
		table.clear(unit)
		unit.read = methods.read
		local function restore()
			for name, method in methods do
				rawset(unit, name, method)
			end
			setmetatable(unit, made)
		end
		function unit.write(csr: number, value: number)
			methods.write(csr, value)
			if vstart == 0 then
				restore()
			end
		end
		setmetatable(unit, {
			__index = function(_: any, name: string)
				return function(...)
					restore()
					-- An assembler makes these of two instructions, and only the first starts late.
					if name == "vmsge_vx" or name == "vmsgeu_vx" then
						local vd: number = ...
						local less = if name == "vmsge_vx" then "vmslt_vx" else "vmsltu_vx"
						unit[less](...)
						vstart = 0
						if select(select("#", ...), ...) == 0 then
							unit.vmxor_mm(vd, vd, 0)
						else
							unit.vmnand_mm(vd, vd, vd)
						end
						return
					end
					local one, two, three = unit[name](...)
					vstart = 0
					return one, two, three
				end
			end,
		})
	end

	return setmetatable(unit, made) :: any
end

return { new = new }
