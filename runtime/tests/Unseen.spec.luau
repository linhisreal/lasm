--!strict
local Runtime = require("../src")
local expect = require("./expect")

local CODE = 0x1000
local PATCH, AFTER, ADD = CODE, CODE + 0x100, CODE + 0x200
local MADE = 0x2000
-- `add w0, w0, #1`, the same with 2, and `ret`.
local ONE, TWO, RET = 0x11000400, 0x11000800, 0xD65F03C0

local function code(...: number): string
	local out = buffer.create(0x208)
	for k, word in { ... } do
		buffer.writeu32(out, 0x200 + 4 * k - 4, word)
	end
	return buffer.tostring(out)
end

-- Runs `patch`, then the function at `to`, which the block at ADD was compiled from.
local function run(to: number, patch: (m: buffer, store: any, sys: any, r: any) -> ()): number
	return Runtime.run({
		arch = "aarch64",
		entry = PATCH,
		dataBase = CODE,
		data = code(ONE, RET),
		bssSize = 0x2000,
		rodata = { base = CODE, size = 0x208 },
		rewrites = {
			odd = {},
			code = { [PATCH] = { PATCH, PATCH + 4 }, [ADD] = { ADD, ADD + 8 } },
		},
		debug = { file = "t.s", lines = {}, labels = {} },
		blocks = function(r, m, sys, rt)
			local x0, x30 = r[0], r[60]
			local lib: any = rt
			lib.save = function()
				r[0], r[60] = x0, x30
			end
			lib.load = function()
				x0, x30 = r[0], r[60]
			end
			return {
				[PATCH] = function(): number?
					patch(m, lib.atStore, sys, r)
					x0, x30 = 10, AFTER
					return to
				end,
				[AFTER] = function(): number?
					r[0] = x0
					return 0
				end,
				-- Off by a hundred, to tell it from the interpreter.
				[ADD] = function(): number?
					x0 += 101
					return x30
				end,
			}
		end,
	} :: any).exitCode
end

local function open(sys: any, r: any)
	r[0], r[2], r[4], r[16], r[17] = CODE, 4096, 7, 226, 0
	sys()
end

return {
	code_the_program_wrote_runs = function()
		local got = run(MADE, function(m, store)
			buffer.writeu32(m, store(MADE, 0, 4), TWO)
			buffer.writeu32(m, store(MADE, 4, 4), RET)
		end)
		expect.eq(got, 12)
	end,

	changed_code_runs_instead_of_its_block = function()
		local got = run(ADD, function(m, store, sys, r)
			open(sys, r)
			buffer.writeu32(m, store(ADD, 0, 4), TWO)
		end)
		expect.eq(got, 12)
	end,

	code_changed_back_runs_as_its_block_again = function()
		local got = run(ADD, function(m, store, sys, r)
			open(sys, r)
			buffer.writeu32(m, store(ADD, 0, 4), TWO)
			buffer.writeu32(m, store(ADD, 0, 4), ONE)
		end)
		expect.eq(got, 111)
	end,

	code_is_read_only_until_mprotect = function()
		expect.errors(function()
			run(ADD, function(_, store)
				store(ADD, 0, 4)
			end)
		end, "lasm: write to read-only memory at 0x00001200")
	end,

	an_address_without_code_is_reported = function()
		expect.errors(function()
			run(MADE, function() end)
		end, "lasm: jump to 0x00002000, which is not an instruction")
		expect.errors(function()
			run(0x7FFFFFF0, function() end)
		end, "lasm: jump to 0x7ffffff0, which is not an instruction")
	end,

	an_error_says_it_was_in_code_the_program_wrote = function()
		expect.errors(function()
			run(MADE, function(m, store)
				-- ldr w0, [x0], and x0 is 10.
				buffer.writeu32(m, store(MADE, 0, 4), 0xD503201F)
				buffer.writeu32(m, store(MADE, 4, 4), 0xB9400000)
			end)
		end, "(code the program wrote, at 0x00002004)")
	end,

	an_instruction_it_cannot_run_is_named = function()
		expect.errors(function()
			run(MADE, function(m, store)
				buffer.writeu32(m, store(MADE, 0, 4), TWO)
			end)
		end, "lasm: can't run the instruction 0x00000000")
	end,

	streaming_mode_refuses_neon_and_za_has_to_be_on = function()
		expect.errors(function()
			run(MADE, function(m, store)
				-- smstart sm, then add v0.4s, v0.4s, v0.4s.
				buffer.writeu32(m, store(MADE, 0, 4), 0xD503437F)
				buffer.writeu32(m, store(MADE, 4, 4), 0x4EA08400)
			end)
		end, "lasm: the instruction 0x4ea08400 at 0x00002004 is illegal in streaming mode")
		expect.errors(function()
			run(MADE, function(m, store)
				-- zero {za}
				buffer.writeu32(m, store(MADE, 0, 4), 0xC00800FF)
			end)
		end, "lasm: `zero` needs `za` on (`smstart za`)")
	end,
}
