--!strict
local Dump = require("../src/Dump")
local Runtime = require("../src")
local expect = require("./expect")

local function fib(withText: boolean): Runtime.Program
	return {
		arch = "x86_64",
		entry = 0x80000000,
		dataBase = 0x1000,
		data = "",
		bssSize = 0,
		debug = {
			file = "fib.s",
			lines = { [0x80000000] = { 9, 11 }, [0x80000054] = { 32, 35 }, [0x80000100] = { 0, 0 } },
			text = if withText
				then {
					[32] = "leaq digits+23(%rip), %rsi",
					[33] = "movb $10, 0x200000(%rsi)",
					[34] = "movq %rdi, %rax",
					[35] = "movl $10, %ecx",
				}
				else nil,
			labels = { [0x80000000] = "main", [0x80000054] = "print_u64", [0x80000100] = "memcpy" },
		},
		blocks = function()
			return {}
		end,
	}
end

local OUT_OF_BOUNDS: Dump.Trap = {
	kind = "outOfBounds",
	addr = 0x201ff7,
	size = 1,
	message = "lasm: memory access at 0x00201ff7 is out of bounds",
}

return {
	crash_out_of_bounds_normal_build = function()
		expect.eq(
			Dump.crash(fib(true), 0x80000054, OUT_OF_BOUNDS, nil, 0x100000),
			table.concat({
				"✕ fib.s crashed  x86-64",
				"",
				"What happened",
				"  A byte was accessed outside memory, at 0x00201ff7 (memory ends at 0x00100000).",
				"",
				"Where",
				"  somewhere in lines 32–35, in print_u64",
				"",
				"     32 │ leaq digits+23(%rip), %rsi",
				"     33 │ movb $10, 0x200000(%rsi)",
				"     34 │ movq %rdi, %rax",
				"     35 │ movl $10, %ecx",
				"",
				"For the exact line, the cause and the calls, run again with --debug.",
				"",
			}, "\n")
		)
	end,

	crash_without_text = function()
		local text = Dump.crash(fib(false), 0x80000054, OUT_OF_BOUNDS, nil, 0x100000)
		expect.eq(
			string.find(text, "somewhere in lines 32–35, in print_u64", 1, true) ~= nil,
			true,
			text
		)
		expect.eq(string.find(text, "│", 1, true), nil, text)
	end,

	crash_other_message = function()
		local trap: Dump.Trap = { kind = "other", message = "Workspace.Part is not valid" }
		local text = Dump.crash(fib(true), 0x80000000, trap, nil, 0x100000)
		expect.eq(
			string.find(text, "The program raised an error: Workspace.Part is not valid", 1, true)
				~= nil,
			true,
			text
		)
		expect.eq(
			string.find(text, "somewhere in lines 9–11, in main", 1, true) ~= nil,
			true,
			text
		)
	end,

	crash_in_prelude_block = function()
		local text = Dump.crash(fib(true), 0x80000100, OUT_OF_BOUNDS, nil, 0x100000)
		expect.eq(
			string.find(text, "in memcpy, in the built-in prelude", 1, true) ~= nil,
			true,
			text
		)
	end,

	where_names_file_lines_and_label = function()
		expect.eq(Dump.where(fib(true), 0x80000054), "fib.s:32-35, print_u64")
		expect.eq(Dump.where(fib(true), 0x80000100), "built-in prelude, memcpy")
	end,

	sentences_name_the_access = function()
		local cases: { [string]: Dump.Trap } = {
			["A word was written to read-only data, at 0x00001010."] = {
				kind = "readOnly",
				addr = 0x1010,
				size = 4,
				store = true,
				message = "",
			},
			["A 2-byte value was read below the start of data, at 0x00000008."] = {
				kind = "belowData",
				addr = 8,
				size = 2,
				store = false,
				message = "",
			},
			["The program jumped to 0x80000002, which isn't code."] = {
				kind = "badJump",
				addr = 0x80000002,
				message = "",
			},
			["Divided by zero, or the result didn't fit."] = { kind = "divide", message = "" },
			["The program made system call 999, which lasm doesn't have."] = {
				kind = "syscall",
				number = 999,
				message = "",
			},
			["Stopped after 500 blocks (maxTurns)."] = {
				kind = "turns",
				number = 500,
				message = "",
			},
		}
		for want, trap in cases do
			local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
			expect.eq(string.find(text, want, 1, true) ~= nil, true, text)
		end
	end,
}
