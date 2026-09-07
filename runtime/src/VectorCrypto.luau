--!strict
-- The RISC-V vector unit's cryptography, on groups of four or eight elements.
local Crypto = require("./Crypto")
local Int64 = require("./Int64")
local Simd = require("./Simd")
local VectorInt = require("./VectorInt")

type Words = { number }

export type File = {
	group: (number, number) -> number,
	overlap: (number, number, number, number) -> (),
	sew: () -> number,
	vl: () -> number,
	start: () -> number,
	lmul: () -> number,
	file: buffer,
	bytes: number,
}

local simd: { [string]: (...number) -> ...number } = Simd :: any
local crypto: { [string]: (...number) -> ...number } = Crypto :: any

local TWO_32 = 4294967296
local bxor, band, lrotate, rrotate = bit32.bxor, bit32.band, bit32.lrotate, bit32.rrotate

local function aes(name: string, d: Words, key: Words): Words
	return { simd[name](d[1], d[2], d[3], d[4], key[1], key[2], key[3], key[4]) }
end

-- `SubWord` of a word, rotated by a byte first if `turn`.
local function substitute(w: number, turn: boolean): number
	local plain, turned = simd.aeskeygen8(0, w, 0, 0, 0)
	return if turn then turned else plain
end

local RCON: { number } = { 1, 2, 4, 8, 16, 32, 64, 128, 0x1B, 0x36 }

local function chain(first: number, d: Words): Words
	local a = bxor(first, d[1])
	local b = bxor(a, d[2])
	local c = bxor(b, d[3])
	return { a, b, c, bxor(c, d[4]) }
end

local function brev(w: number): number
	return VectorInt.narrow.brev8(w, 0, 0, 0, 0)
end

local function multiply(y: Words, h: Words, _: Words?): Words
	local z0, z1, z2, z3 = 0, 0, 0, 0
	local h0, h1, h2, h3 = brev(h[1]), brev(h[2]), brev(h[3]), brev(h[4])
	for i = 1, 4 do
		local s = brev(y[i])
		for bit = 0, 31 do
			if bit32.btest(s, bit32.lshift(1, bit)) then
				z0 = bxor(z0, h0)
				z1 = bxor(z1, h1)
				z2 = bxor(z2, h2)
				z3 = bxor(z3, h3)
			end
			local out = bit32.rshift(h3, 31)
			h3 = bit32.lshift(h3, 1) + bit32.rshift(h2, 31)
			h2 = bit32.lshift(h2, 1) + bit32.rshift(h1, 31)
			h1 = bit32.lshift(h1, 1) + bit32.rshift(h0, 31)
			h0 = bxor(bit32.lshift(h0, 1), out * 0x87)
		end
	end
	return {
		brev(z0),
		brev(z1),
		brev(z2),
		brev(z3),
	}
end

local function sigma(w: number, a: number, b: number, shift: number): number
	return bxor(rrotate(w, a), rrotate(w, b), bit32.rshift(w, shift))
end

local function sum(w: number, a: number, b: number, c: number): number
	return bxor(rrotate(w, a), rrotate(w, b), rrotate(w, c))
end

-- SHA-512's functions on a pair of words: two rotations and a third, or a shift.
local function mixed(
	lo: number,
	hi: number,
	a: number,
	b: number,
	c: number,
	shift: boolean
): (number, number)
	local alo, ahi = Int64.ror(lo, hi, a, 64)
	local blo, bhi = Int64.ror(lo, hi, b, 64)
	local clo, chi = (if shift then Int64.shr else Int64.ror)(lo, hi, c, 64)
	return bxor(alo, blo, clo), bxor(ahi, bhi, chi)
end

local function total(...: number): (number, number)
	local all = { ... }
	local lo, hi = 0, 0
	for i = 1, #all, 2 do
		lo += all[i]
		hi += all[i + 1]
	end
	return lo % TWO_32, (hi + lo // TWO_32) % TWO_32
end

local function schedule32(d: Words, s: Words, m: Words): Words
	local function s0(w: number): number
		return sigma(w, 7, 18, 3)
	end
	local function s1(w: number): number
		return sigma(w, 17, 19, 10)
	end
	local a = (s1(m[3]) + s[2] + s0(d[2]) + d[1]) % TWO_32
	local b = (s1(m[4]) + s[3] + s0(d[3]) + d[2]) % TWO_32
	local c = (s1(a) + s[4] + s0(d[4]) + d[3]) % TWO_32
	return { a, b, c, (s1(b) + m[1] + s0(s[1]) + d[4]) % TWO_32 }
end

local function schedule64(d: Words, s: Words, m: Words): Words
	local function s0(w: Words, at: number): (number, number)
		return mixed(w[at], w[at + 1], 1, 8, 7, true)
	end
	local function s1(lo: number, hi: number): (number, number)
		return mixed(lo, hi, 19, 61, 6, true)
	end
	local function word(
		lo: number,
		hi: number,
		from: Words,
		at: number,
		near: Words,
		nearAt: number,
		i: number
	): (number, number)
		local xlo, xhi = s1(lo, hi)
		local ylo, yhi = s0(near, nearAt)
		return total(xlo, xhi, from[at], from[at + 1], ylo, yhi, d[i], d[i + 1])
	end
	local a0, a1 = word(m[5], m[6], s, 3, d, 3, 1)
	local b0, b1 = word(m[7], m[8], s, 5, d, 5, 3)
	local c0, c1 = word(a0, a1, s, 7, d, 7, 5)
	local e0, e1 = word(b0, b1, m, 1, s, 1, 7)
	return { a0, a1, b0, b1, c0, c1, e0, e1 }
end

local function rounds32(d: Words, s: Words, m: Words, from: number): Words
	local a, b, e, f = s[4], s[3], s[2], s[1]
	local c, dd, g, h = d[4], d[3], d[2], d[1]
	for i = 1, 2 do
		local t1 = h + sum(e, 6, 11, 25) + bxor(band(e, f), band(TWO_32 - 1 - e, g)) + m[from + i]
		local t2 = sum(a, 2, 13, 22) + bxor(band(a, b), band(a, c), band(b, c))
		h, g, f, e = g, f, e, (dd + t1) % TWO_32
		dd, c, b, a = c, b, a, (t1 + t2) % TWO_32
	end
	return { f, e, b, a }
end

local function rounds64(d: Words, s: Words, m: Words, from: number): Words
	local a0, a1, b0, b1, e0, e1, f0, f1 = s[7], s[8], s[5], s[6], s[3], s[4], s[1], s[2]
	local c0, c1, d0, d1, g0, g1, h0, h1 = d[7], d[8], d[5], d[6], d[3], d[4], d[1], d[2]
	for i = 1, 2 do
		local x0, x1 = mixed(e0, e1, 14, 18, 41, false)
		local at = 2 * (from + i) - 1
		local t0, t1 = total(
			h0,
			h1,
			x0,
			x1,
			bxor(band(e0, f0), band(TWO_32 - 1 - e0, g0)),
			bxor(band(e1, f1), band(TWO_32 - 1 - e1, g1)),
			m[at],
			m[at + 1]
		)
		local y0, y1 = mixed(a0, a1, 28, 34, 39, false)
		local z0 = bxor(band(a0, b0), band(a0, c0), band(b0, c0))
		local z1 = bxor(band(a1, b1), band(a1, c1), band(b1, c1))
		h0, h1, g0, g1, f0, f1 = g0, g1, f0, f1, e0, e1
		e0, e1 = total(d0, d1, t0, t1)
		d0, d1, c0, c1, b0, b1 = c0, c1, b0, b1, a0, a1
		a0, a1 = total(t0, t1, y0, y1, z0, z1)
	end
	return { f0, f1, e0, e1, b0, b1, a0, a1 }
end

local function swapped(words: Words): Words
	local out = table.create(#words, 0)
	for i, w in words do
		out[i] = bit32.byteswap(w)
	end
	return out
end

local function expand(s: Words, m: Words): Words
	local w = swapped(m)
	table.move(swapped(s), 1, 8, 9, w)
	for t = 17, 24 do
		local x = bxor(w[t - 16], w[t - 9], lrotate(w[t - 3], 15))
		x = bxor(x, lrotate(x, 15), lrotate(x, 23))
		w[t] = bxor(x, lrotate(w[t - 13], 7), w[t - 6])
	end
	return swapped(table.move(w, 17, 24, 1, {}))
end

local function compress(state: Words, words: Words, round: number): Words
	local s, w = swapped(state), swapped(words)
	local a, b, c, d, e, f, g, h = s[1], s[2], s[3], s[4], s[5], s[6], s[7], s[8]
	for i = 0, 1 do
		local j = 2 * round + i
		local early = j < 16
		local t = lrotate(if early then 0x79CC4519 else 0x7A879D8A, j % 32)
		local ss1 = lrotate((lrotate(a, 12) + e + t) % TWO_32, 7)
		local ss2 = bxor(ss1, lrotate(a, 12))
		local ff = if early then bxor(a, b, c) else bit32.bor(band(a, b), band(a, c), band(b, c))
		local gg = if early then bxor(e, f, g) else bit32.bor(band(e, f), band(TWO_32 - 1 - e, g))
		local t1 = (ff + d + ss2 + bxor(w[1 + i], w[5 + i])) % TWO_32
		local t2 = (gg + h + ss1 + w[1 + i]) % TWO_32
		d, c, b, a = c, lrotate(b, 9), a, t1
		h, g, f = g, lrotate(f, 19), e
		e = bxor(t2, lrotate(t2, 9), lrotate(t2, 17))
	end
	return swapped({ a, b, c, d, e, f, g, h })
end

--- Adds the instructions to a unit's methods.
local function install(unit: { [string]: any }, r: File)
	local file = r.file

	local function read(at: number, words: number): Words
		local out = table.create(words, 0)
		for i = 1, words do
			out[i] = buffer.readu32(file, at + 4 * i - 4)
		end
		return out
	end

	-- Checks the settings, and gives how many groups of `size` elements there are.
	local function groups(size: number, wide: boolean): number
		local sew, vl = r.sew(), r.vl()
		if sew ~= 32 and not (wide and sew == 64) then
			error(`lasm: illegal vector instruction: no cryptography on {sew}-bit elements`, 0)
		elseif
			r.lmul() / 8 * r.bytes < size * sew / 8
			or vl % size ~= 0
			or r.start() % size ~= 0
		then
			error(`lasm: illegal vector instruction: it works on {size} elements at a time`, 0)
		end
		return vl / size
	end

	-- `f` gets the words of `vd`, `vs2` and `vs1` for each group. `one` uses only the first of `vs2`.
	local function each(
		size: number,
		wide: boolean,
		vd: number,
		vs2: number,
		vs1: number?,
		one: boolean,
		f: (Words, Words, Words) -> Words
	)
		local n = r.sew()
		local d = r.group(vd, n)
		local count = groups(size, wide)
		local a = if one then vs2 * r.bytes else r.group(vs2, n)
		local b = if vs1 then r.group(vs1, n) else 0
		if one or wide or size == 8 then
			r.overlap(vd, vs2, n, if one then 1 else n)
			if vs1 and wide then
				r.overlap(vd, vs1, n, n)
			end
		end
		local words = size * n / 32
		for i = r.start() / size, count - 1 do
			local at = i * words * 4
			local s = read(a + (if one then 0 else at), words)
			local out = f(read(d + at, words), s, if vs1 then read(b + at, words) else {})
			for k, w in out do
				buffer.writeu32(file, d + at + 4 * k - 4, w)
			end
		end
	end

	local function rounds(name: string, f: (Words, Words, Words) -> Words)
		unit[`{name}_vv`] = function(vd: number, vs2: number)
			each(4, false, vd, vs2, nil, false, f)
		end
		unit[`{name}_vs`] = function(vd: number, vs2: number)
			each(4, false, vd, vs2, nil, true, f)
		end
	end
	rounds("vaesem", function(d, k, _)
		return aes("aesenc8", d, k)
	end)
	rounds("vaesef", function(d, k, _)
		return aes("aesenclast8", d, k)
	end)
	rounds("vaesdm", function(d, k, _)
		return { simd.aesimc8(table.unpack(aes("aesdeclast8", d, k))) }
	end)
	rounds("vaesdf", function(d, k, _)
		return aes("aesdeclast8", d, k)
	end)
	rounds("vsm4r", function(d, k, _)
		return { crypto.sm4e32(d[1], d[2], d[3], d[4], k[1], k[2], k[3], k[4]) }
	end)
	function unit.vaeskf1_vi(vd: number, vs2: number, round: number)
		round %= 16
		if round == 0 or round > 10 then
			round = bxor(round, 8)
		end
		each(4, false, vd, vs2, nil, false, function(_, s)
			return chain(bxor(substitute(s[4], true), RCON[round]), s)
		end)
	end
	function unit.vaeskf2_vi(vd: number, vs2: number, round: number)
		round %= 16
		if round < 2 or round > 14 then
			round = bxor(round, 8)
		end
		local even = round % 2 == 0
		each(4, false, vd, vs2, nil, false, function(d, s)
			local first = substitute(s[4], even)
			return chain(if even then bxor(first, RCON[round // 2]) else first, d)
		end)
	end
	function unit.vsm4k_vi(vd: number, vs2: number, round: number)
		local constants = table.create(4, 0)
		for i = 0, 3 do
			for j = 0, 3 do
				constants[i + 1] = constants[i + 1] * 256
					+ ((4 * (round % 8) + i) * 4 + j) * 7 % 256
			end
		end
		each(4, false, vd, vs2, nil, false, function(_, s)
			return {
				crypto.sm4ekey32(
					s[1],
					s[2],
					s[3],
					s[4],
					constants[1],
					constants[2],
					constants[3],
					constants[4]
				),
			}
		end)
	end
	function unit.vghsh_vv(vd: number, vs2: number, vs1: number)
		each(4, false, vd, vs2, vs1, false, function(d, h, x)
			return multiply(
				{ bxor(d[1], x[1]), bxor(d[2], x[2]), bxor(d[3], x[3]), bxor(d[4], x[4]) },
				h
			)
		end)
	end
	function unit.vgmul_vv(vd: number, vs2: number)
		each(4, false, vd, vs2, nil, false, multiply)
	end
	function unit.vsha2ms_vv(vd: number, vs2: number, vs1: number)
		each(4, true, vd, vs2, vs1, false, if r.sew() == 64 then schedule64 else schedule32)
	end
	for name, from in { vsha2cl_vv = 0, vsha2ch_vv = 2 } :: { [string]: number } do
		unit[name] = function(vd: number, vs2: number, vs1: number)
			local f = if r.sew() == 64 then rounds64 else rounds32
			each(4, true, vd, vs2, vs1, false, function(d, s, m)
				return f(d, s, m, from)
			end)
		end
	end
	function unit.vsm3me_vv(vd: number, vs2: number, vs1: number)
		each(8, false, vd, vs2, vs1, false, function(_, s, m)
			return expand(s, m)
		end)
	end
	function unit.vsm3c_vi(vd: number, vs2: number, round: number)
		each(8, false, vd, vs2, nil, false, function(d, s)
			return compress(d, s, round % 32)
		end)
	end
end

return { install = install }
