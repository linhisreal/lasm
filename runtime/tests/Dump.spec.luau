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

local function debugFib(): Runtime.Program
	return {
		arch = "x86_64",
		entry = 0x80000000,
		dataBase = 0x1000,
		data = string.rep("\0", 0x1000),
		bssSize = 0,
		debug = {
			file = "fib.s",
			build = "debug",
			lines = {
				[0x80000000] = { 9, 9 },
				[0x80000010] = { 11, 11 },
				[0x80000020] = { 14, 20 },
				[0x80000054] = { 32, 35 },
			},
			text = {
				[32] = "leaq digits+23(%rip), %rsi",
				[33] = "movb $10, 0x200000(%rsi)",
				[34] = "movq %rdi, %rax",
				[35] = "movl $10, %ecx",
			},
			labels = { [0x80000000] = "main", [0x80000020] = "fib", [0x80000054] = "print_u64" },
			source = { [0x80000054] = 32, [0x80000058] = 33, [0x8000005C] = 34, [0x80000060] = 35 },
			roles = {
				[0] = "return value",
				[8] = "stack",
				[12] = "2nd argument",
				[14] = "1st argument",
			},
			names = {
				[0] = "rax",
				[8] = "rsp",
				[12] = "rsi",
				[14] = "rdi",
				[32] = "xmm0",
				[36] = "xmm1",
			},
			accesses = { [0x80000058] = { base = 12, offset = 0x200000, set = 32 } },
		},
		blocks = function()
			return {}
		end,
	}
end

local function debugState(): Dump.State
	local regs: { [number]: number } = {}
	for i = 0, 169 do
		regs[i] = 0
	end
	regs[0], regs[8], regs[12], regs[14], regs[33] = 6765, 0xffff0, 0x1ff7, 6765, 0x3FF80000
	return {
		pos = 0x80000058,
		regs = regs,
		ran = 41,
		cut = false,
		ring = {
			{
				label = "fib",
				caller = "main",
				line = 9,
				turns = 4922,
				arg = 10,
				ret = 6765,
				returned = true,
			},
			{
				label = "print_u64",
				caller = "main",
				line = 11,
				turns = 1,
				arg = 6765,
				returned = false,
			},
		},
	}
end

local function has(text: string, part: string)
	expect.eq(string.find(text, part, 1, true) ~= nil, true, `{part}\n--- in ---\n{text}`)
end

local function divideProgram(): Runtime.Program
	local program = debugFib()
	local debug = program.debug :: Dump.Debug
	local names = debug.names :: { [number]: string }
	names[2], names[4] = "rcx", "rdx"
	debug.divides = { [0x80000058] = { dividend = { 4, 0 }, divisor = 2, set = 32 } }
	debug.floats = { [0x80000058] = { bits = 64, args = { 32, 36 } } }
	return program
end

return {
	registers_show_data_pointers_and_float_views = function()
		local program = debugFib()
		local debug = program.debug :: Dump.Debug
		debug.dataLabels = { [0x1000] = "digits", [0x1ff0] = "buf" }
		debug.floatViews = {
			[0x80000054] = {
				{ 0x80000054, 32, "f32" },
				{ 0x80000054, 36, "int" },
				{ 0x80000058, 36, "f64" },
			},
		}
		local state = debugState()
		state.regs[32], state.regs[36] = 0x3FC00000, 5
		local trap: Dump.Trap = { kind = "other", message = "lasm: boom" }
		local text = Dump.crash(program, 0x80000054, trap, state, 0x100000)
		expect.eq(
			string.find(text, "\n  rsi%s+0x1ff7%s+buf%+7%s+2nd argument\n") ~= nil,
			true,
			text
		)
		expect.eq(string.find(text, "\n  xmm0%s+1%.5 1%.9375 0 0\n") ~= nil, true, text)
		expect.eq(
			string.find(text, "\n  xmm1%s+0x00000005 0x00000000 0x00000000 0x00000000\n") ~= nil,
			true,
			text
		)
	end,

	divide_by_zero_why_names_the_divisor = function()
		local trap: Dump.Trap = {
			kind = "divide",
			dividend = "0x7",
			divisor = "0x0",
			signed = false,
			bits = 32,
			message = "lasm: divide error: 0x7 / 0x0, unsigned 32-bit quotient",
		}
		local text = Dump.crash(divideProgram(), 0x80000054, trap, debugState(), 0x100000)
		has(text, "What happened\n  Divided by zero.\n")
		has(
			text,
			table.concat({
				"Why",
				"  The divisor is 0:",
				"",
				"      edx:eax  0x7  the dividend",
				"    ÷ ecx      0x0  the divisor, set on line 32",
				"",
			}, "\n")
		)
	end,

	divide_overflow_says_how_to_clear_the_high_half = function()
		local trap: Dump.Trap = {
			kind = "divide",
			dividend = "0x100000000",
			divisor = "0x1",
			signed = false,
			bits = 32,
			message = "lasm: divide error: 0x100000000 / 0x1, unsigned 32-bit quotient",
		}
		local text = Dump.crash(divideProgram(), 0x80000054, trap, debugState(), 0x100000)
		has(text, "What happened\n  The quotient doesn't fit in 32 bits.\n")
		has(text, "  The quotient of an unsigned divide doesn't fit in 32 bits:\n")
		has(
			text,
			"  Likely fix: the dividend's high half, edx, isn't 0; clear it with xorl %edx, %edx before an unsigned divide.\n"
		)
		local signed: Dump.Trap = {
			kind = "divide",
			dividend = "0x500000000000000007",
			divisor = "0x2",
			signed = true,
			bits = 64,
			message = "",
		}
		has(
			Dump.crash(fib(true), 0x80000054, signed, nil, 0x100000),
			"  Likely fix: rdx isn't the sign of rax; set it with cqto before a signed divide.\n"
		)
	end,

	float_exception_why_shows_mxcsr_and_operands = function()
		local trap: Dump.Trap = {
			kind = "float",
			exceptions = { "ZE" },
			message = "lasm: floating-point exception: ZE",
		}
		local state = debugState()
		state.regs[102] = bit32.bxor(0x1D80, 0x1F80)
		local text = Dump.crash(divideProgram(), 0x80000054, trap, state, 0x100000)
		has(
			text,
			"What happened\n  A floating-point divide by zero (ZE) happened, and the program unmasked it.\n"
		)
		has(
			text,
			table.concat({
				"Why",
				"  MXCSR is 0x1d80, which unmasks ZE. The operands:",
				"",
				"    xmm0  1.5  0x3ff8000000000000",
				"    xmm1  0    0x0000000000000000",
				"",
				"  Likely fix: check the divisor isn't 0 first, or mask ZE again by setting bit 9 of MXCSR.",
			}, "\n")
		)
	end,

	crash_debug_why_and_path = function()
		local trap: Dump.Trap = {
			kind = "outOfBounds",
			addr = 0x201ff7,
			size = 1,
			store = true,
			message = "lasm: memory access at 0x00201ff7 is out of bounds",
		}
		expect.eq(
			Dump.crash(debugFib(), 0x80000054, trap, debugState(), 0x100000),
			table.concat({
				"✕ fib.s crashed  x86-64 · debug build",
				"",
				"What happened",
				"  A byte was written outside memory.",
				"",
				"Where",
				"  line 33, in print_u64",
				"",
				"     32 │ leaq digits+23(%rip), %rsi",
				"  ▶  33 │ movb $10, 0x200000(%rsi)",
				"     34 │ movq %rdi, %rax",
				"",
				"Why",
				"  The address is 0x200000 + rsi:",
				"",
				"      0x200000     the offset written in the line",
				"    + 0x001ff7     rsi, set on line 32",
				"    ──────────",
				"      0x201ff7     1 MiB past the end of memory",
				"",
				"  memory  0x000000 █░░░░░░░░░░░░░░░░░██ 0x100000   ✕ 0x201ff7",
				"                   ^ data            ^ stack       ^ here",
				"",
				"  Likely fix: the offset. rsi already points into data.",
				"",
				"How it got there",
				"  main        line 9    calls fib(10)",
				"  fib                   ran 4,922 times, returned 6765",
				"  main        line 11   calls print_u64(6765)",
				"  print_u64   line 33   crashed",
				"",
				"Registers  nonzero only",
				"  rax  0x1a6d    6765   return value",
				"  rsp  0xffff0          stack",
				"  rsi  0x1ff7    8183   2nd argument",
				"  rdi  0x1a6d    6765   1st argument",
				"",
				"Float registers",
				"  xmm0  1.5",
				"",
				"41 blocks ran",
				"",
			}, "\n")
		)
	end,

	crash_debug_names_the_flags_set_first = function()
		local program = debugFib()
		local debug = program.debug :: Dump.Debug
		debug.flags = { 168, { "carry", "zero", "sign", "overflow", "parity" } }
		local state = debugState()
		state.regs[168] = 0b00110
		local text = Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, state, 0x100000)
		expect.eq(
			string.find(
				text,
				"  rdi  0x1a6d    6765   1st argument\n  flags  zero, sign set · carry, overflow, parity clear\n",
				1,
				true
			) ~= nil,
			true,
			text
		)
		state.regs[168] = 0
		text = Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, state, 0x100000)
		expect.eq(string.find(text, "\n  flags  all clear\n", 1, true) ~= nil, true, text)
		expect.eq(
			string.find(
				Dump.crash(debugFib(), 0x80000054, OUT_OF_BOUNDS, state, 0x100000),
				"flags",
				1,
				true
			),
			nil
		)
	end,

	crash_debug_without_matching_access_keeps_the_address = function()
		local trap: Dump.Trap = {
			kind = "outOfBounds",
			addr = 0x300000,
			size = 1,
			store = true,
			message = "lasm: memory access at 0x00300000 is out of bounds",
		}
		local text = Dump.crash(debugFib(), 0x80000054, trap, debugState(), 0x100000)
		expect.eq(string.find(text, "\nWhy\n", 1, true), nil, text)
		expect.eq(
			string.find(text, "A byte was written outside memory, at 0x00300000", 1, true) ~= nil,
			true,
			text
		)
	end,

	hint_null_pointer = function()
		local program = debugFib()
		local debug = program.debug :: Runtime.Debug
		debug.accesses = { [0x80000058] = { base = 12, offset = 8, set = 32 } }
		local state = debugState()
		state.regs[12] = 0
		local trap: Dump.Trap =
			{ kind = "belowData", addr = 8, size = 1, store = true, message = "" }
		local text = Dump.crash(program, 0x80000054, trap, state, 0x100000)
		expect.eq(
			string.find(text, "\n  Likely fix: a null pointer: rsi is 0.\n", 1, true) ~= nil,
			true,
			text
		)
	end,

	hint_one_pop_too_many = function()
		local trap: Dump.Trap = { kind = "outOfBounds", addr = 0x100000, size = 8, message = "" }
		local want = "Likely fix: one pop or ret too many; the stack ends at 0x00100000."
		local normal = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(string.find(normal, "one pop", 1, true), nil, normal)
		local program = debugFib()
		local debug = program.debug :: Runtime.Debug
		debug.accesses = { [0x80000058] = { base = 8, offset = 0 } }
		local state = debugState()
		state.regs[8] = 0x100000
		local text = Dump.crash(program, 0x80000054, trap, state, 0x100000)
		expect.eq(string.find(text, want, 1, true) ~= nil, true, text)
		debug.accesses = { [0x80000058] = { base = 12, offset = 0 } }
		state.regs[12] = 0x100000
		local other = Dump.crash(program, 0x80000054, trap, state, 0x100000)
		expect.eq(string.find(other, "one pop", 1, true), nil, other)
	end,

	hint_store_to_rodata = function()
		local trap: Dump.Trap =
			{ kind = "readOnly", addr = 0x1010, size = 4, store = true, message = "" }
		local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(
			string.find(
				text,
				"\n  Likely fix: 0x00001010 is in .rodata; write to a copy in .data instead.\n",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	hint_native_address = function()
		local trap: Dump.Trap = { kind = "badJump", addr = 0x401000, message = "" }
		local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(
			string.find(
				text,
				"\n  Likely fix: this looks like a native ELF address; lasm's code starts at 0x80000000.\n",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	hint_unknown_syscall = function()
		local trap: Dump.Trap = { kind = "syscall", number = 9, message = "" }
		local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(
			string.find(
				text,
				"\n  Likely fix: mmap isn't available in lasm; see docs/runtime.md for the calls it has.\n",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	no_hint_when_nothing_matches = function()
		local trap: Dump.Trap = { kind = "divide", message = "lasm: divide error" }
		local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(string.find(text, "Likely fix", 1, true), nil, text)
	end,

	syscall_write_reads_as_a_sentence = function()
		local mem = buffer.create(0x2000)
		buffer.writestring(mem, 0x1000, "hello world\nsecond line\nxyz")
		expect.eq(
			Dump.syscall(fib(true), 0x80000054, nil, 1, { 1, 0x1000, 27 }, 27, true, mem),
			'lines 32–35 write  "hello world\\nsecond line\\n…" to stdout → 27 bytes'
		)
	end,

	syscall_unknown_and_errors = function()
		local mem = buffer.create(0x2000)
		buffer.writestring(mem, 0x1000, "hi")
		expect.eq(
			Dump.syscall(fib(true), 0x80000054, nil, 9, { 0, 8192, 3 }, nil, false, mem),
			"lines 32–35 syscall 9(0, 8192, 3)                           → not supported"
		)
		expect.eq(
			Dump.syscall(fib(true), 0x80000054, nil, 1, { 5, 0x1000, 2 }, 4294967287, true, mem),
			'lines 32–35 write  "hi" to file 5                          → error EBADF'
		)
		expect.eq(
			Dump.syscall(fib(true), 0x80000054, nil, 60, { 3 }, nil, true, mem),
			"lines 32–35 exit   with code 3"
		)
	end,

	syscall_uses_the_exact_line_in_debug_builds = function()
		local mem = buffer.create(0x2000)
		buffer.writestring(mem, 0x1000, "hi")
		expect.eq(
			Dump.syscall(debugFib(), 0x80000054, 0x80000058, 1, { 1, 0x1000, 2 }, 2, true, mem),
			'line 33     write  "hi" to stdout                          → 2 bytes'
		)
	end,

	exit_summary = function()
		expect.eq(
			Dump.exit(
				fib(true),
				{ exitCode = 0, turns = 18404, yields = 2, written = 41 },
				0x80000054
			),
			table.concat({
				"✓ fib.s finished  x86-64",
				"",
				"  exit code 0, ended in print_u64 on line 35",
				"  printed 41 bytes · ran 18,404 blocks · yielded 2 times",
				"",
			}, "\n")
		)
	end,

	path_says_when_earlier_calls_were_left_out = function()
		local state = debugState()
		state.cut = true
		local text =
			Dump.crash(debugFib(), 0x80000054, { kind = "other", message = "x" }, state, 0x100000)
		expect.eq(
			string.find(
				text,
				"How it got there\n  …" .. string.rep(" ", 21) .. "earlier calls left out\n  main",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	function_names_skip_local_and_numeric_labels = function()
		local program = fib(true)
		local debug = program.debug :: Runtime.Debug
		debug.labels[0x80000058] = ".L2"
		debug.labels[0x80000104] = "1"
		debug.lines[0x80000058] = { 33, 33 }
		debug.lines[0x80000104] = { 0, 0 }
		expect.eq(Dump.where(program, 0x80000058), "fib.s:33, print_u64")
		expect.eq(Dump.where(program, 0x80000104), "built-in prelude, memcpy")
	end,

	syscall_with_split_utf8_does_not_error = function()
		local mem = buffer.create(0x2000)
		buffer.writestring(mem, 0x1000, "abcdefghijklmnopqrstuvw\195\169!\n")
		local line = Dump.syscall(fib(true), 0x80000054, nil, 1, { 1, 0x1000, 27 }, 27, true, mem)
		expect.eq(string.find(line, "→ 27 bytes", 1, true) ~= nil, true, line)
	end,

	where_uses_the_exact_line_in_debug_builds = function()
		expect.eq(Dump.where(debugFib(), 0x80000054, 0x80000058), "fib.s:33, print_u64")
	end,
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
	why_says_when_an_address_wraps_below_zero = function()
		local program = debugFib()
		local debug = program.debug :: Runtime.Debug
		debug.accesses = { [0x80000058] = { base = 12, offset = -0x20 } }
		local state = debugState()
		state.regs[12] = 0x10
		local trap: Dump.Trap =
			{ kind = "outOfBounds", addr = 0xfffffff0, size = 1, store = true, message = "" }
		local text = Dump.crash(program, 0x80000054, trap, state, 0x100000)
		expect.eq(string.find(text, "MiB past", 1, true), nil, text)
		expect.eq(
			string.find(
				text,
				"0xfffffff0     16 bytes below address 0, wrapped to the top",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	why_shows_a_64_bit_base_and_its_low_half = function()
		local program = debugFib()
		local state = debugState()
		state.regs[13] = 1
		local trap: Dump.Trap =
			{ kind = "outOfBounds", addr = 0x201ff7, size = 1, store = true, message = "" }
		local text = Dump.crash(program, 0x80000054, trap, state, 0x100000)
		expect.eq(
			string.find(text, "+ 0x100001ff7     rsi, set on line 32", 1, true) ~= nil,
			true,
			text
		)
		expect.eq(
			string.find(
				text,
				"0x000201ff7     the low 32 bits; 1 MiB past the end of memory",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	where_in_prelude_names_the_calling_line = function()
		local program = debugFib()
		local debug = program.debug :: Runtime.Debug
		debug.lines[0x80000100] = { 0, 0 }
		debug.labels[0x80000100] = "memcpy"
		debug.source[0x80000104] = 0
		local state = debugState()
		state.pos = 0x80000104
		state.ring[2] = {
			label = "memcpy",
			caller = "print_u64",
			line = 33,
			turns = 1,
			arg = 0,
			returned = false,
		}
		local text = Dump.crash(program, 0x80000100, OUT_OF_BOUNDS, state, 0x100000)
		expect.eq(
			string.find(
				text,
				"  in memcpy, in the built-in prelude\n  called from line 33, in print_u64\n\n     32 │",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	syscall_escapes_control_bytes = function()
		local mem = buffer.create(0x2000)
		buffer.writestring(mem, 0x1000, "a\rb\0c\27d")
		expect.eq(
			Dump.syscall(fib(true), 0x80000054, nil, 1, { 1, 0x1000, 7 }, 7, true, mem),
			'lines 32–35 write  "a\\rb\\x00c\\x1bd" to stdout              → 7 bytes'
		)
	end,
}
