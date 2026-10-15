--!strict
local Tags = require("../src/arm/Tags")
local expect = require("./expect")

local function at(base: number, offset: number): number
	return base + offset
end

local function mapped(): Tags.Tags
	local tags = Tags.new(0x10000, at, at)
	tags.map(0x1000, 0x1000, true, true)
	tags.control(3 + 0xFFFE * 8)
	return tags
end

return {
	check = function()
		local tags = mapped()
		tags.set(0x1010, 3, 32)
		tags.check(0x1010, 24, 0x3000000, 8)
		tags.check(0x1000, 0, 0xF0000000, 8)
		expect.errors(function()
			tags.check(0x1010, 0, 0x5000000, 1)
		end, "the pointer to 0x00001010 has tag 5, but the memory there has tag 3")
		expect.errors(function()
			tags.check(0x102C, 0, 0x3000000, 8)
		end, "the pointer to 0x0000102c has tag 3, but the memory there has tag 0")
	end,
	systemCalls = function()
		local tags = mapped()
		tags.set(0x1000, 5, 16)
		expect.eq(tags.reaches(0x1000, 0x5000000, 16), true)
		expect.eq(tags.reaches(0x1000, 0x5000000, 17), false)
		expect.eq(tags.reaches(0x1000, 0, 1), false)
		expect.eq(tags.reaches(0x1000, 0, 0), true)
		tags.mask(1)
		expect.eq(tags.reaches(0x1000, 0, 1), false)
		tags.control(5)
		expect.eq(tags.reaches(0x1000, 0, 1), true)
		expect.eq(tags.reaches(0x1000, 0x40000, 1), false)
		tags.control(0)
		expect.eq(tags.reaches(0x1000, 0, 1), true)
		expect.eq(tags.reaches(0x1000, 0x5000000, 1), false)
	end,
	uncheckedMemory = function()
		local tags = mapped()
		tags.set(0x3000, 3, 16)
		expect.eq(tags.get(0x3000), 0)
		tags.check(0x3000, 0, 0x5000000, 4)
	end,
	turnedOff = function()
		local tags = mapped()
		tags.mask(1)
		tags.check(0x1000, 0, 0x5000000, 4)
		tags.mask(0)
		tags.control(0)
		tags.check(0x1000, 0, 0x5000000, 4)
	end,
	step = function()
		local tags = mapped()
		expect.eq(tags.step(15, 1), 1)
		expect.eq(tags.step(0, 0), 1)
		expect.eq(tags.step(9, 15), 9)
		tags.control(0)
		expect.eq(tags.step(9, 2), 0)
	end,
	pick = function()
		local tags = mapped()
		for _ = 1, 100 do
			expect.eq(tags.pick(0xFFFF - 0x20), 5)
			expect.eq(tags.pick(0x0FFF) >= 12, true)
		end
	end,
	unaligned = function()
		expect.errors(function()
			mapped().set(0x1008, 1, 16)
		end, "not 16-byte aligned")
	end,
}
