--!strict
-- The hash, cipher and checksum instructions of ARM's crypto extensions, on words, low first.

type Op = (...number) -> ...number
type Word = number

local Crypto: { [string]: Op } = {}

local bxor, band, rol, ror = bit32.bxor, bit32.band, bit32.lrotate, bit32.rrotate
local rshift = bit32.rshift

local function add(...: Word): Word
	local sum = 0
	for i = 1, select("#", ...) do
		sum += (select(i, ...))
	end
	return sum % 4294967296
end

local function choose(x: Word, y: Word, z: Word): Word
	return bxor(band(bxor(y, z), x), z)
end

local function parity(x: Word, y: Word, z: Word): Word
	return bxor(x, y, z)
end

local function majority(x: Word, y: Word, z: Word): Word
	return bxor(band(x, y), band(x, z), band(y, z))
end

-- `[state.., e, w..]`.
local function sha1(f: (Word, Word, Word) -> Word): Op
	return function(a, b, c, d, e, ...)
		for i = 1, 4 do
			local t = add(rol(a, 5), f(b, c, d), e, (select(i, ...)))
			a, b, c, d, e = t, a, rol(b, 30), c, d
		end
		return a, b, c, d
	end
end

Crypto.sha1c32 = sha1(choose)
Crypto.sha1p32 = sha1(parity)
Crypto.sha1m32 = sha1(majority)

Crypto.sha1su132 = function(d0, d1, d2, d3, _, n1, n2, n3)
	local t0 = bxor(d0, n1)
	return rol(t0, 1), rol(bxor(d1, n2), 1), rol(bxor(d2, n3), 1), bxor(rol(d3, 1), rol(t0, 2))
end

-- `[abcd.., efgh.., w..]` to the new `abcd` or `efgh`.
local function sha256(first: boolean): Op
	return function(a, b, c, d, e, f, g, h, ...)
		for i = 1, 4 do
			local s1 = bxor(ror(e, 6), ror(e, 11), ror(e, 25))
			local t = add(h, s1, choose(e, f, g), (select(i, ...)))
			local s0 = bxor(ror(a, 2), ror(a, 13), ror(a, 22))
			a, b, c, d, e, f, g, h = add(t, s0, majority(a, b, c)), a, b, c, add(d, t), e, f, g
		end
		if first then
			return a, b, c, d
		end
		return e, f, g, h
	end
end

Crypto.sha256h32 = sha256(true)
Crypto.sha256h232 = sha256(false)

local function small0(x: Word): Word
	return bxor(ror(x, 7), ror(x, 18), rshift(x, 3))
end

local function small1(x: Word): Word
	return bxor(ror(x, 17), ror(x, 19), rshift(x, 10))
end

Crypto.sha256su032 = function(d0, d1, d2, d3, n0)
	return add(d0, small0(d1)), add(d1, small0(d2)), add(d2, small0(d3)), add(d3, small0(n0))
end

Crypto.sha256su132 = function(d0, d1, d2, d3, _, n1, n2, n3, m0, _, m2, m3)
	local r0 = add(d0, n1, small1(m2))
	local r1 = add(d1, n2, small1(m3))
	return r0, r1, add(d2, n3, small1(r0)), add(d3, m0, small1(r1))
end

-- 64-bit words as low and high halves.

local function add64(...: Word): (Word, Word)
	local lo, hi = 0, 0
	for i = 1, select("#", ...), 2 do
		local l, h = select(i, ...)
		lo += l
		hi += h
	end
	return lo % 4294967296, (hi + lo // 4294967296) % 4294967296
end

local function ror64(lo: Word, hi: Word, n: number): (Word, Word)
	if n >= 32 then
		lo, hi = hi, lo
		n -= 32
	end
	if n == 0 then
		return lo, hi
	end
	local up = 32 - n
	return bit32.bor(rshift(lo, n), bit32.lshift(hi, up)),
		bit32.bor(rshift(hi, n), bit32.lshift(lo, up))
end

local function turns(lo: Word, hi: Word, a: number, b: number, c: number): (Word, Word)
	local a0, a1 = ror64(lo, hi, a)
	local b0, b1 = ror64(lo, hi, b)
	local c0, c1 = ror64(lo, hi, c)
	return bxor(a0, b0, c0), bxor(a1, b1, c1)
end

-- Two rotations and a shift.
local function mixed(lo: Word, hi: Word, a: number, b: number, shift: number): (Word, Word)
	local a0, a1 = ror64(lo, hi, a)
	local b0, b1 = ror64(lo, hi, b)
	local c0 = ror64(lo, hi, shift)
	return bxor(a0, b0, c0), bxor(a1, b1, rshift(hi, shift))
end

-- `[d.., n.., m..]`, as the other three-register ops below.
Crypto.sha512h64 = function(w0, w1, w2, w3, x0, x1, x2, x3, y0, y1, y2, y3)
	local s0, s1 = turns(y2, y3, 14, 18, 41)
	local h0, h1 = add64(choose(y2, x0, x2), choose(y3, x1, x3), s0, s1, w2, w3)
	local t0, t1 = add64(h0, h1, y0, y1)
	s0, s1 = turns(t0, t1, 14, 18, 41)
	local l0, l1 = add64(choose(t0, y2, x0), choose(t1, y3, x1), s0, s1, w0, w1)
	return l0, l1, h0, h1
end

Crypto.sha512h264 = function(w0, w1, w2, w3, x0, x1, _, _, y0, y1, y2, y3)
	local s0, s1 = turns(y0, y1, 28, 34, 39)
	local h0, h1 = add64(majority(x0, y2, y0), majority(x1, y3, y1), s0, s1, w2, w3)
	s0, s1 = turns(h0, h1, 28, 34, 39)
	local l0, l1 = add64(majority(h0, y0, y2), majority(h1, y1, y3), s0, s1, w0, w1)
	return l0, l1, h0, h1
end

Crypto.sha512su064 = function(w0, w1, w2, w3, x0, x1)
	local s0, s1 = mixed(w2, w3, 1, 8, 7)
	local t0, t1 = mixed(x0, x1, 1, 8, 7)
	local l0, l1 = add64(w0, w1, s0, s1)
	return l0, l1, add64(w2, w3, t0, t1)
end

Crypto.sha512su164 = function(w0, w1, w2, w3, x0, x1, x2, x3, y0, y1, y2, y3)
	local s0, s1 = mixed(x0, x1, 19, 61, 6)
	local t0, t1 = mixed(x2, x3, 19, 61, 6)
	local l0, l1 = add64(w0, w1, s0, s1, y0, y1)
	return l0, l1, add64(w2, w3, t0, t1, y2, y3)
end

local function spread(x: Word): Word
	return bxor(x, rol(x, 15), rol(x, 23))
end

Crypto.sm3partw132 = function(d0, d1, d2, d3, n0, n1, n2, n3, _, m1, m2, m3)
	local r0 = spread(bxor(d0, n0, rol(m1, 15)))
	local r1 = spread(bxor(d1, n1, rol(m2, 15)))
	local r2 = spread(bxor(d2, n2, rol(m3, 15)))
	return r0, r1, r2, spread(bxor(d3, n3, rol(r0, 15)))
end

Crypto.sm3partw232 = function(d0, d1, d2, d3, n0, n1, n2, n3, m0, m1, m2, m3)
	local t0 = bxor(n0, rol(m0, 7))
	return bxor(d0, t0),
		bxor(d1, n1, rol(m1, 7)),
		bxor(d2, n2, rol(m2, 7)),
		bxor(d3, n3, rol(m3, 7), spread(rol(t0, 15)))
end

-- `[d.., n3, w]`: one round, with the boolean function of rounds 0-15 or of the later ones.
local function sm3tt1(f: (Word, Word, Word) -> Word): Op
	return function(d0, d1, d2, d3, n3, w)
		local ss2 = bxor(n3, rol(d3, 12))
		return d1, rol(d2, 9), d3, add(f(d3, d2, d1), d0, ss2, w)
	end
end

local function sm3tt2(f: (Word, Word, Word) -> Word): Op
	return function(d0, d1, d2, d3, n3, w)
		local t = add(f(d3, d2, d1), d0, n3, w)
		return d1, rol(d2, 19), d3, bxor(t, rol(t, 9), rol(t, 17))
	end
end

Crypto.sm3tt1a32 = sm3tt1(parity)
Crypto.sm3tt1b32 = sm3tt1(majority)
Crypto.sm3tt2a32 = sm3tt2(parity)
Crypto.sm3tt2b32 = sm3tt2(choose)

-- SM4's box: an affine map, the inverse in GF(2^8) modulo 0x1F5, and the map again.
local SM4 = {}
do
	local function affine(x: number): number
		local out = 0
		for i = 0, 7 do
			local row = band(rol(0xA7 * 0x1010101, i), band(x, 0xFF))
			row = bxor(row, rshift(row, 4))
			row = bxor(row, rshift(row, 2))
			out += band(bxor(row, rshift(row, 1)), 1) * 2 ^ i
		end
		return bxor(out, 0xD3)
	end
	local function times(a: number, b: number): number
		local p = 0
		while b > 0 do
			if b % 2 == 1 then
				p = bxor(p, a)
			end
			a *= 2
			if a > 0xFF then
				a = bxor(a, 0x1F5)
			end
			b //= 2
		end
		return p
	end
	for x = 0, 255 do
		-- x^254 is the inverse.
		local base, inverse = affine(x), 1
		for _ = 1, 7 do
			base = times(base, base)
			inverse = times(inverse, base)
		end
		SM4[x] = affine(inverse)
	end
end

local function substitute(x: Word): Word
	return SM4[band(x, 0xFF)]
		+ SM4[bit32.extract(x, 8, 8)] * 0x100
		+ SM4[bit32.extract(x, 16, 8)] * 0x10000
		+ SM4[rshift(x, 24)] * 0x1000000
end

local function sm4(line: (Word) -> Word): Op
	return function(a: Word, b: Word, c: Word, d: Word, ...)
		for i = 1, 4 do
			local key: Word = select(i, ...)
			local t = line(substitute(bxor(b, c, d, key)))
			local last: Word = bxor(a, t)
			a, b, c, d = b, c, d, last
		end
		return a, b, c, d
	end
end

-- `[state.., keys..]`.
Crypto.sm4e32 = sm4(function(x)
	return bxor(x, rol(x, 2), rol(x, 10), rol(x, 18), rol(x, 24))
end)
Crypto.sm4ekey32 = sm4(function(x)
	return bxor(x, rol(x, 13), rol(x, 23))
end)

local function crc(polynomial: number, bytes: number): Op
	return function(value, lo, hi)
		for i = 0, bytes - 1 do
			local byte = bit32.extract(if i < 4 then lo else hi, i % 4 * 8, 8)
			value = bxor(value, byte)
			for _ = 1, 8 do
				local odd = value % 2 == 1
				value //= 2
				if odd then
					value = bxor(value, polynomial)
				end
			end
		end
		return value
	end
end

for _, bits in { 8, 16, 32, 64 } do
	Crypto[`crc{bits}`] = crc(0x82F63B78, bits // 8)
	Crypto[`crcieee{bits}`] = crc(0xEDB88320, bits // 8)
end

return Crypto
