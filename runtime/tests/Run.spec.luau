--!strict
local Runtime = require("../src")
local expect = require("./expect")

local ENTRY = 0x80000000

local function program(blocks: any, data: string?): Runtime.Program
	return {
		arch = "riscv32",
		entry = ENTRY,
		dataBase = 0x1000,
		data = data or "",
		bssSize = 0,
		blocks = blocks,
	}
end

return {
	ret_from_main_exits_with_a0 = function()
		local result = Runtime.run(program(function(r)
			return {
				[ENTRY] = function()
					r[10] = 7
					return r[1]
				end,
			}
		end))
		expect.eq(result.exitCode, 7)
	end,

	write_syscall = function()
		local out = {}
		local result = Runtime.run(
			program(function(r, _, sys)
				return {
					[ENTRY] = function(): number?
						r[10], r[11], r[12], r[17] = 1, 0x1000, 3, 64
						sys()
						r[10], r[17] = 0, 93
						if not sys() then
							return nil
						end
						return ENTRY
					end,
				}
			end, "hey"),
			{
				stdout = function(text)
					table.insert(out, text)
				end,
			}
		)
		expect.eq(table.concat(out), "hey")
		expect.eq(result.exitCode, 0)
	end,

	bad_jump_errors = function()
		expect.errors(function()
			Runtime.run(program(function()
				return {
					[ENTRY] = function()
						return 0x80000002
					end,
				}
			end))
		end, "0x80000002")
	end,

	out_of_bounds_errors = function()
		expect.errors(function()
			Runtime.run(program(function(_, m)
				return {
					[ENTRY] = function()
						return buffer.readu32(m, 0x200000)
					end,
				}
			end))
		end, "0x80000000")
	end,

	null_access_names_address = function()
		expect.errors(function()
			Runtime.run(program(function(_, m, _, rt)
				return {
					[ENTRY] = function()
						return buffer.readu32(m, rt.at(0, 4))
					end,
				}
			end))
		end, "memory access at 0x00000000 is out of bounds")
	end,

	high_access_names_address = function()
		expect.errors(function()
			Runtime.run(program(function(_, m, _, rt)
				return {
					[ENTRY] = function()
						buffer.writeu32(m, rt.at(0xFFFFE, 4), 1)
						return 0
					end,
				}
			end))
		end, "memory access at 0x000ffffe is out of bounds")
	end,

	yields_every_n = function()
		local count, yields = 0, 0
		Runtime.run(
			program(function()
				return {
					[ENTRY] = function(): number?
						count += 1
						return if count == 25 then nil else ENTRY
					end,
				}
			end),
			{
				yieldEvery = 10,
				yield = function()
					yields += 1
				end,
			}
		)
		expect.eq(yields, 2)
	end,

	bridge_syscall = function()
		local result = Runtime.run(
			program(function(r, _, sys)
				return {
					[ENTRY] = function()
						r[17] = 0x1000
						sys()
						return r[1]
					end,
				}
			end),
			{
				bridge = {
					[0x1000] = function(regs)
						regs[10] = 42
						return true
					end,
				},
			}
		)
		expect.eq(result.exitCode, 42)
	end,

	zero_yield_every_errors = function()
		expect.errors(function()
			Runtime.run(
				program(function()
					return {}
				end),
				{ yieldEvery = 0 }
			)
		end, "yieldEvery must be at least 1")
	end,

	unknown_syscall_errors = function()
		expect.errors(function()
			Runtime.run(program(function(r, _, sys)
				return {
					[ENTRY] = function()
						r[17] = 999
						sys()
						return r[1]
					end,
				}
			end))
		end, "unknown syscall 999")
	end,
}
