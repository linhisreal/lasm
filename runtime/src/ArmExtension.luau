--!strict
-- The interpreter's optional vector extensions: ciphers, hashes, dot products, complex numbers.
local ArmState = require("./ArmState")
local ArmVector = require("./ArmVector")

type Step = ArmState.Step

local TWO_32 = 4294967296

-- What the runtime does whole: its name there, and the registers in the order it takes them.
local WHOLE: { [string]: { string } } = {
	aesmc = { "aesmc8", "n" },
	aesimc = { "aesimc8", "n" },
	sha1su1 = { "sha1su132", "d", "n" },
	sha256h = { "sha256h32", "d", "n", "m" },
	sha256h2 = { "sha256h232", "n", "d", "m" },
	sha256su0 = { "sha256su032", "d", "n" },
	sha256su1 = { "sha256su132", "d", "n", "m" },
	sha512h = { "sha512h64", "d", "n", "m" },
	sha512h2 = { "sha512h264", "d", "n", "m" },
	sha512su0 = { "sha512su064", "d", "n" },
	sha512su1 = { "sha512su164", "d", "n", "m" },
	sm3partw1 = { "sm3partw132", "d", "n", "m" },
	sm3partw2 = { "sm3partw232", "d", "n", "m" },
	sm4e = { "sm4e32", "d", "n" },
	sm4ekey = { "sm4ekey32", "n", "m" },
}

local ArmExtension = {}

function ArmExtension.new(cpu: ArmState.Cpu, vector: ArmVector.Vector)
	local r, simd, unit = cpu.r, cpu.simd, vector.unit
	local extension = {}

	local function words(at: number): (number, number, number, number)
		return r[at], r[at + 1], r[at + 2], r[at + 3]
	end

	local function write(at: number, a: number, b: number, c: number, d: number)
		r[at], r[at + 1], r[at + 2], r[at + 3] = a, b, c, d
	end

	--- `extra` is the fourth register, the lane or the rotation, where there is one.
	function extension.crypto(name: string?, d: number, n: number, m: number, extra: number?): Step?
		local whole = if name then WHOLE[name] else nil
		if not name then
			return nil
		elseif whole then
			local slots: { [string]: number } = { d = d, n = n, m = m }
			local run, args = simd[whole[1]], table.create(12, 0)
			local count = #whole - 1
			return function()
				for k = 1, count do
					local at = slots[whole[k + 1]]
					for w = 0, 3 do
						args[4 * k + w - 3] = r[at + w]
					end
				end
				write(d, run(table.unpack(args, 1, 4 * count)))
				return nil
			end
		elseif name == "aese" or name == "aesd" then
			local run = if name == "aese" then simd.aesenclast8 else simd.aesdeclast8
			return function()
				-- x86 adds the key after the round, ARM before it.
				write(
					d,
					run(
						bit32.bxor(r[d], r[n]),
						bit32.bxor(r[d + 1], r[n + 1]),
						bit32.bxor(r[d + 2], r[n + 2]),
						bit32.bxor(r[d + 3], r[n + 3]),
						0,
						0,
						0,
						0
					)
				)
				return nil
			end
		elseif name == "sha1c" or name == "sha1p" or name == "sha1m" then
			local run = simd[name .. "32"]
			return function()
				local a, b, c, e = words(d)
				write(d, run(a, b, c, e, r[n], words(m)))
				return nil
			end
		elseif name == "sha1h" then
			return function()
				write(d, bit32.lrotate(r[n], 30), 0, 0, 0)
				return nil
			end
		elseif name == "sha1su0" then
			return function()
				local a, b, c, e = words(m)
				write(
					d,
					bit32.bxor(r[d], r[d + 2], a),
					bit32.bxor(r[d + 1], r[d + 3], b),
					bit32.bxor(r[d + 2], r[n], c),
					bit32.bxor(r[d + 3], r[n + 1], e)
				)
				return nil
			end
		end
		local more = extra or 0
		if name == "sm3ss1" then
			return function()
				local sum = bit32.lrotate(r[n + 3], 12) + r[m + 3] + r[more + 3]
				write(d, 0, 0, 0, bit32.lrotate(sum % TWO_32, 7))
				return nil
			end
		elseif string.sub(name, 1, 5) == "sm3tt" then
			local run = simd[name .. "32"]
			return function()
				local a, b, c, e = words(d)
				write(d, run(a, b, c, e, r[n + 3], r[m + more]))
				return nil
			end
		elseif name == "eor3" or name == "bcax" then
			local clears = name == "bcax"
			return vector.build(d, 32, 16, true, function(i)
				local a, b, c = r[n + i], r[m + i], r[more + i]
				if clears then
					return bit32.bxor(a, bit32.band(b, bit32.bnot(c))), 0
				end
				return bit32.bxor(a, b, c), 0
			end)
		elseif name == "rax1" or name == "xar" then
			local by, first = if name == "xar" then more else 63, name == "xar"
			return vector.build(d, 64, 16, true, function(i)
				local lo, hi = r[m + 2 * i], r[m + 2 * i + 1]
				local alo, ahi = r[n + 2 * i], r[n + 2 * i + 1]
				if first then
					lo, hi = bit32.bxor(lo, alo), bit32.bxor(hi, ahi)
				end
				local blo, bhi = ArmState.shr(lo, hi, by)
				local clo, chi = ArmState.shl(lo, hi, 64 - by)
				blo = bit32.bor(blo, clo)
				bhi = bit32.bor(bhi, chi)
				if first then
					return blo, bhi
				end
				return bit32.bxor(alo, blo), bit32.bxor(ahi, bhi)
			end)
		end
		return nil
	end

	--- Four byte products added to each word; `first` and `second` say whose bytes are signed.
	function extension.dot(
		first: boolean,
		second: boolean,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number?
	): Step
		local a, b = vector.lane(n, 8, first), vector.lane(m, 8, second)
		return vector.build(d, 32, bytes, clear, function(i)
			local sum, from = r[d + i], 4 * (index or i)
			for k = 0, 3 do
				local x, high = a(4 * i + k)
				local y, top = b(from + k)
				sum += (if high > 0 then x - TWO_32 else x) * (if top > 0 then y - TWO_32 else y)
			end
			return sum % TWO_32, 0
		end)
	end

	--- `smmla`: two rows of eight bytes times two columns.
	function extension.matrix(
		first: boolean,
		second: boolean,
		d: number,
		n: number,
		m: number
	): Step
		local a, b = vector.lane(n, 8, first), vector.lane(m, 8, second)
		return vector.build(d, 32, 16, true, function(i)
			local sum = r[d + i]
			for k = 0, 7 do
				local x, high = a(i // 2 * 8 + k)
				local y, top = b(i % 2 * 8 + k)
				sum += (if high > 0 then x - TWO_32 else x) * (if top > 0 then y - TWO_32 else y)
			end
			return sum % TWO_32, 0
		end)
	end

	--- `bfdot`, on one pair of the last register with an `index`, or `bfmmla`.
	function extension.brain(
		matrix: boolean,
		bytes: number,
		clear: boolean,
		d: number,
		n: number,
		m: number,
		index: number?
	): Step
		return vector.build(d, 32, bytes, clear, function(i)
			if not matrix then
				return unit.brainDot(r[d + i], r[n + i], r[m + (index or i)]), 0
			end
			local row, column = i // 2 * 2, i % 2 * 2
			local sum = unit.brainDot(r[d + i], r[n + row], r[m + column])
			return unit.brainDot(sum, r[n + row + 1], r[m + column + 1]), 0
		end)
	end

	--- `fcmla`, turned by `turn` quarters; `index` picks one pair of the last register.
	function extension.complex(
		turn: number,
		bits: number,
		bytes: number,
		d: number,
		n: number,
		m: number,
		index: number?,
		keeps: boolean?
	): Step
		local a, b, c =
			vector.lane(n, bits, false), vector.lane(m, bits, false), vector.lane(d, bits, false)
		local fused, negate = unit.fma(bits, 0), unit.neg(bits)
		local odd = turn % 2
		return vector.build(d, bits, bytes, not keeps, function(i)
			local pair, imaginary = i - i % 2, i % 2
			local from = if index then 2 * index else pair
			local xlo, xhi = a(pair + odd)
			local ylo, yhi = b(from + (if imaginary == odd then 0 else 1))
			if turn == 2 or (turn == 1 and imaginary == 0) or (turn == 3 and imaginary == 1) then
				ylo, yhi = negate(ylo, yhi)
			end
			return fused(xlo, xhi, ylo, yhi, c(i))
		end)
	end

	--- `fcadd`, by 90 degrees or 270.
	function extension.complexAdd(
		back: boolean,
		bits: number,
		bytes: number,
		d: number,
		n: number,
		m: number,
		keeps: boolean?
	): Step
		local a, b = vector.lane(n, bits, false), vector.lane(m, bits, false)
		local sum, negate = unit.two("add", bits), unit.neg(bits)
		return vector.build(d, bits, bytes, not keeps, function(i)
			local xlo, xhi = a(i)
			local ylo, yhi = b(i - i % 2 + 1 - i % 2)
			if (i % 2 == 0) ~= back then
				ylo, yhi = negate(ylo, yhi)
			end
			return sum(xlo, xhi, ylo, yhi)
		end)
	end

	return extension
end

return ArmExtension
