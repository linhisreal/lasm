--!strict
local Extended = require("../src/x86/Extended")
local expect = require("./expect")

local ONE, LOG2_10, PI = 0, 1, 3

local function top(x87: any): string
	local lo, hi, se = x87.st80()
	return string.format("%04x:%08x%08x", se, hi, lo)
end

-- What a real processor gives.
return {
	constantsRound = function()
		local x87 = Extended.new()
		x87.ldconst(PI)
		expect.eq(top(x87), "4000:c90fdaa22168c235")
		x87.setcontrol(0xB7F)
		x87.ldconst(LOG2_10)
		expect.eq(top(x87), "4000:d49a784bcd1b8aff")
	end,
	functions = function()
		local x87 = Extended.new()
		x87.ldconst(ONE)
		x87.dup(0)
		x87.atan()
		expect.eq(top(x87), "3ffe:c90fdaa22168c235")
		x87.sin()
		expect.eq(top(x87), "3ffe:b504f333f9de6485")
		x87.exp2m1()
		expect.eq(top(x87), "3ffe:a1ed48c0d3950e52")
	end,
	popAndTags = function()
		local x87 = Extended.new()
		expect.eq(x87.tags(), 0xFFFF)
		x87.ldconst(6)
		expect.eq(x87.tags(), 0x7FFF)
		x87.pop()
		expect.eq(x87.tags(), 0xFFFF)
		expect.eq(x87.status(), 0)
		x87.st80()
		expect.eq(x87.status(), 0x41)
	end,
	mmxSharesTheRegisters = function()
		local x87 = Extended.new()
		x87.usemmx()
		x87.setmmx(0, 0x01234567, 0x89ABCDEF)
		expect.eq(top(x87), "ffff:89abcdef01234567")
		x87.emms()
		expect.eq(x87.tags(), 0xFFFF)
	end,
	unmaskedExceptionsStop = function()
		local x87 = Extended.new()
		x87.setcontrol(0x37B)
		x87.ldconst(6)
		x87.ldconst(ONE)
		expect.errors(function()
			x87.arith(3, 0, 0, 1)
		end, "lasm: floating-point exception: ZE")
	end,
}
