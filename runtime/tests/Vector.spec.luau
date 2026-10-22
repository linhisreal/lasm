--!strict
local Vector = require("../src/riscv/Vector")
local expect = require("./expect")

local BASE = 0x1000

local function unit(): (any, buffer)
	local mem = buffer.create(0x2000)
	local function at(base: number, offset: number, size: number): number
		local address = (base + offset) % 4294967296
		if address < BASE or address + size > buffer.len(mem) then
			error(string.format("lasm: memory access out of bounds at 0x%x", address), 0)
		end
		return address
	end

	return Vector.new(16, mem, at, at, function(base, lo, size)
		return base + lo >= BASE and base + lo + size <= buffer.len(mem)
	end),
		mem
end

local function vtype(sew: number, lmul: number): number
	return (math.log(sew, 2) - 3) * 8 + lmul % 8
end

local function load(vec: any, mem: buffer, vd: number, words: { number })
	for i, w in words do
		buffer.writeu32(mem, BASE + 4 * i - 4, w)
	end
	vec.vsetvl(#words, vtype(32, 0), 0)
	vec.load_32_1(vd, BASE, 1, 4, 0, 0)
end

local function store(vec: any, mem: buffer, vs: number): { number }
	vec.vsetvl(4, vtype(32, 0), 0)
	vec.store_32_1(vs, BASE + 64, 1, 4, 0, 0)
	local out = {}
	for i = 0, 3 do
		out[i + 1] = buffer.readu32(mem, BASE + 64 + 4 * i)
	end
	return out
end

local function same(got: { number }, want: { number })
	for i, w in want do
		expect.eq(got[i], w)
	end
end

return {
	lengthFollowsTheSetting = function()
		local vec = unit()
		expect.eq(vec.vsetvl(100, vtype(8, 3), 0), 100)
		expect.eq(vec.vsetvl(200, vtype(8, 3), 0), 128)
		expect.eq(vec.vsetvl(100, vtype(32, 0), 0), 4)
		expect.eq(vec.vsetvl(3, vtype(32, -1), 0), 2)
		expect.eq(vec.vsetvl(3, vtype(64, -1), 0), 0)
		expect.eq(vec.read(0xC21), 0x80000000)
	end,
	elementsPastTheLengthStay = function()
		local vec, mem = unit()
		load(vec, mem, 1, { 1, 2, 3, 4 })
		load(vec, mem, 2, { 10, 20, 30, 40 })
		vec.vsetvl(2, vtype(32, 0), 0)
		vec.vadd_vv(1, 1, 2, 1)
		same(store(vec, mem, 1), { 11, 22, 3, 4 })
	end,
	maskedElementsStay = function()
		local vec, mem = unit()
		load(vec, mem, 0, { 0b0101, 0, 0, 0 })
		load(vec, mem, 1, { 1, 2, 3, 4 })
		vec.vadd_vx(1, 1, 100, 0)
		same(store(vec, mem, 1), { 101, 2, 103, 4 })
	end,
	faultRecordsTheElement = function()
		local vec = unit()
		vec.vsetvl(4, vtype(32, 0), 0)
		expect.errors(function()
			vec.load_32_1(1, 0x1FF8, 1, 4, 0, 0)
		end, "out of bounds at 0x2000")
		vec.load_32_1_f(1, 0x1FF8, 1, 4, 0, 0)
		expect.eq(vec.read(0xC20), 2)
	end,
	anInstructionGoesOnFromTheStart = function()
		local vec, mem = unit()
		load(vec, mem, 8, { 1, 2, 3, 4 })
		vec.write(8, 2)
		expect.eq(vec.read(8), 2)
		vec.vadd_vv(8, 8, 8, 1)
		expect.eq(vec.read(8), 0)
		same(store(vec, mem, 8), { 1, 2, 6, 8 })
		vec.vadd_vv(8, 8, 8, 1)
		same(store(vec, mem, 8), { 2, 4, 12, 16 })
		vec.write(8, 1)
		expect.errors(function()
			vec.vredsum_vs(8, 8, 8, 1)
		end, "can't start at element 1")
	end,
	illegalSettingsStop = function()
		local vec = unit()
		vec.vsetvl(1, vtype(64, 0) + 8, 0)
		expect.errors(function()
			vec.vadd_vv(1, 2, 3, 1)
		end, "illegal vector instruction")
		vec.vsetvl(4, vtype(32, 1), 0)
		expect.errors(function()
			vec.vadd_vv(1, 2, 4, 1)
		end, "illegal vector instruction")
		vec.vsetvl(4, vtype(32, 0), 0)
		expect.errors(function()
			vec.vadd_vv(0, 2, 4, 0)
		end, "illegal vector instruction")
	end,
	bf16Scalar = function()
		-- 0x7E00 is a bf16 number and an f16 NaN.
		local vec, mem = unit()
		load(vec, mem, 2, { 0x3F803F80, 0x3F803F80, 0, 0 })
		load(vec, mem, 4, { 0, 0, 0, 0 })
		vec.vsetvl(4, vtype(16, 0), 0)
		vec.vfwmaccbf16_vf(4, 2, 0xFFFF7E00, 0xFFFFFFFF, 1)
		vec.vsetvl(4, vtype(32, 0), 0)
		same(store(vec, mem, 4), { 0x7E000000, 0x7E000000, 0x7E000000, 0x7E000000 })
	end,
	aes = function()
		-- FIPS 197, appendix B.
		local vec, mem = unit()
		load(vec, mem, 1, { 0xA8F64332, 0x8D305A88, 0xA2983131, 0x340737E0 })
		load(vec, mem, 2, { 0x16157E2B, 0xA6D2AE28, 0x8815F7AB, 0x3C4FCF09 })
		vec.vxor_vv(1, 1, 2, 1)
		for round = 1, 10 do
			vec.vaeskf1_vi(2, 2, round)
			vec[if round < 10 then "vaesem_vv" else "vaesef_vv"](1, 2)
		end
		same(store(vec, mem, 1), { 0x1D842539, 0xFB09DC02, 0x978511DC, 0x320B6A19 })
	end,
} :: { [string]: () -> () }
