--!strict
local Dump = require("../src/dump/Dump")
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
			calls = { [0x80000058] = 0x8000005C },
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
		has(text, "error: divide by zero\n")
		has(
			text,
			table.concat({
				"cause",
				"  unsigned divide",
				"",
				"      edx:eax  0x7  dividend",
				"    ÷ ecx      0x0  divisor (set on line 32)",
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
		has(text, "error: quotient doesn't fit in 32 bits\n")
		has(text, "cause\n  unsigned divide\n")
		has(text, "  hint: edx isn't 0; xorl %edx, %edx before divl\n")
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
			"  hint: rdx isn't the sign of rax; cqto before idivq\n"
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
		has(text, "error: unmasked floating-point divide by zero (ZE)\n")
		has(
			text,
			table.concat({
				"cause",
				"  MXCSR 0x1d80 unmasks ZE",
				"",
				"    xmm0  1.5  0x3ff8000000000000",
				"    xmm1  0    0x0000000000000000",
				"",
				"  hint: test the divisor for 0 first, or set MXCSR bit 9 to mask ZE",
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
				"error: 1-byte write at 0x00201ff7, past the end of memory (0x00100000)",
				"  --> line 33, in print_u64",
				"",
				"     32 │ leaq digits+23(%rip), %rsi",
				"  ▶  33 │ movb $10, 0x200000(%rsi)",
				"     34 │ movq %rdi, %rax",
				"",
				"cause",
				"  address = 0x200000 + rsi",
				"",
				"      0x200000     offset",
				"    + 0x001ff7     rsi (set on line 32)",
				"    ──────────",
				"      0x201ff7     1 MiB past the end of memory",
				"",
				"  memory  0x000000 █░░░░░░░░░░░░░░░░░██ 0x100000 ┄┄┄ ✕ 0x201ff7",
				"                   ^ data            ^ stack         ^ here",
				"",
				"  hint: check the offset; rsi already points into data",
				"",
				"backtrace",
				"  main",
				"  ├─ fib(10)           line 9    returned 6765 (4,922 calls)",
				"  └─ print_u64(6765)   line 11   crashed at line 33",
				"",
				"registers (nonzero)",
				"  rax  0x1a6d    6765   return value",
				"  rsp  0xffff0          stack",
				"  rsi  0x1ff7    8183   2nd argument",
				"  rdi  0x1a6d    6765   1st argument",
				"",
				"float registers",
				"  xmm0  1.5",
				"",
			}, "\n")
		)
	end,

	crash_after_a_call_returned_comes_last = function()
		local program = debugFib()
		local debug = program.debug :: Dump.Debug
		(debug.source :: { [number]: number })[0x80000010] = 11
		local state = debugState()
		state.pos = 0x80000010
		table.remove(state.ring)
		local text = Dump.crash(program, 0x80000010, OUT_OF_BOUNDS, state, 0x100000)
		has(
			text,
			table.concat({
				"backtrace",
				"  main",
				"  ├─ fib(10)   line 9   returned 6765 (4,922 calls)",
				"  └─                    crashed at line 11",
				"",
			}, "\n")
		)
	end,

	crash_debug_names_the_flags_set_first = function()
		local program = debugFib()
		local debug = program.debug :: Dump.Debug
		debug.flags = { 168, { "CF", "ZF", "SF", "OF", "PF" } }
		local state = debugState()
		state.regs[168] = 0b00110
		local text = Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, state, 0x100000)
		expect.eq(
			string.find(
				text,
				"  rdi  0x1a6d    6765   1st argument\n  flags  cf ZF SF of pf\n",
				1,
				true
			) ~= nil,
			true,
			text
		)
		state.regs[168] = 0
		text = Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, state, 0x100000)
		expect.eq(string.find(text, "\n  flags  cf zf sf of pf\n", 1, true) ~= nil, true, text)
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

	crash_debug_shows_the_stack = function()
		local program = debugFib()
		local debug = program.debug :: Dump.Debug
		debug.dataLabels = { [0x1000] = "digits" }
		local state = debugState()
		local mem = buffer.create(0x100000)
		state.regs[8] = 0xfffc0
		buffer.writeu32(mem, 0xfffc0, 0x8000005C)
		buffer.writeu32(mem, 0xfffc8, 0x1004)
		state.memory = mem
		local text = Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, state, 0x100000)
		has(
			text,
			"\nstack\n  rsp+0   0x8000005c   return to print_u64 after line 33\n  rsp+8   0x1004       digits+4\n  rsp+16  … 6 zero words\n"
		)
		expect.eq(
			string.find(
				Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, debugState(), 0x100000),
				"\nstack\n",
				1,
				true
			),
			nil
		)
	end,

	crash_debug_finds_return_addresses_in_a_native_layout = function()
		local program = debugFib()
		local debug = program.debug :: Dump.Debug
		program.data = string.rep("\0", 0x80)
		debug.dataLabels = {}
		debug.labels = { [0x1000] = "main" }
		debug.source = { [0x1000] = 3, [0x1002] = 4, [0x1006] = 5, [0x100A] = 6 }
		debug.calls = { [0x1000] = 0x1002, [0x1006] = 0x100A }
		local state = debugState()
		local mem = buffer.create(0x100000)
		state.regs[8] = 0xfffc0
		buffer.writeu32(mem, 0xfffc0, 0x1002)
		buffer.writeu32(mem, 0xfffc8, 0x100A)
		buffer.writeu32(mem, 0xfffd0, 0x1006)
		state.memory = mem
		local text = Dump.crash(program, 0x80000054, OUT_OF_BOUNDS, state, 0x100000)
		has(text, "0x1002   return to main after line 3\n")
		has(text, "0x100a   return to main after line 5\n")
		has(text, "0x1006   main+6\n")
	end,

	paint_colors_a_dump_like_build_errors = function()
		local text = table.concat({
			"✕ a.s crashed  x86-64 · debug build",
			"",
			"error: divide by zero",
			"  --> line 6, in main",
			"",
			"  ▶  6 │ divl %ecx",
			"",
			"cause",
			"  memory  0x000000 █░ 0x100000   ✕ 0x200000",
			"  hint: test the divisor",
			"",
			"backtrace",
			"  main   line 6   crashed",
			"",
			"note: build with --debug",
			"",
		}, "\n")
		local B, Y, D, X = "\27[1;31m", "\27[33m", "\27[2m", "\27[0m"
		expect.eq(
			Dump.paint(text),
			table.concat({
				`{B}✕ a.s crashed{X}{D}  x86-64 · debug build{X}`,
				"",
				`{B}error:{X} divide by zero`,
				`  {D}-->{X} line 6, in main`,
				"",
				"  ▶  6 │ divl %ecx",
				"",
				"\27[1mcause\27[0m",
				"  memory  0x000000 █░ 0x100000   ✕ 0x200000",
				`  {Y}hint:{X} test the divisor`,
				"",
				"\27[1mbacktrace\27[0m",
				"  main   line 6   crashed",
				"",
				`{D}note: build with --debug{X}`,
				"",
			}, "\n")
		)
	end,

	crash_colors_the_parts_inside_lines = function()
		local plain = Dump.crash(debugFib(), 0x80000054, OUT_OF_BOUNDS, debugState(), 0x100000)
		local text = Dump.crash(debugFib(), 0x80000054, OUT_OF_BOUNDS, debugState(), 0x100000, true)
		expect.eq((string.gsub(text, "\27%[[%d;]*m", "")), plain)
		expect.eq(string.find(text, "\27[31m▶\27[0m", 1, true) ~= nil, true)
		expect.eq(string.find(text, "\27[36m0x", 1, true) ~= nil, true)
		expect.eq(string.find(text, "\27[34m█", 1, true) ~= nil, true)
		expect.eq(string.find(text, "\27[31mcrashed", 1, true) ~= nil, true)
		expect.eq(string.find(text, "\27[2m└─", 1, true) ~= nil, true)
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
		expect.eq(string.find(text, "address =", 1, true), nil, text)
		expect.eq(
			string.find(text, "error: 1-byte write at 0x00300000", 1, true) ~= nil,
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
			string.find(text, "\n  hint: rsi is 0, a null pointer\n", 1, true) ~= nil,
			true,
			text
		)
	end,

	hint_one_pop_too_many = function()
		local trap: Dump.Trap = { kind = "outOfBounds", addr = 0x100000, size = 8, message = "" }
		local want = "hint: one pop or ret too many; the stack ends at 0x00100000\n"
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

	hint_store_to_text = function()
		local trap: Dump.Trap =
			{ kind = "readOnly", addr = 0x1010, size = 4, store = true, message = "" }
		local program = fib(true)
		program.entry = 0x1004
		program.rodata = { base = 0x1000, size = 64 }
		local text = Dump.crash(program, 0x80000054, trap, nil, 0x100000)
		expect.eq(string.find(text, "in read-only .text", 1, true) ~= nil, true, text)
		expect.eq(string.find(text, "0x00001010 is in .text", 1, true) ~= nil, true, text)
	end,

	hint_read_of_code = function()
		local trap: Dump.Trap =
			{ kind = "outOfBounds", addr = 0x80000054, size = 4, store = false, message = "" }
		local hint = "0x80000054 is an instruction, which lasm keeps out of memory"
		local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(string.find(text, hint, 1, true) ~= nil, true, text)
		trap.addr = 0x90000000
		local other = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(string.find(other, "is an instruction", 1, true), nil, other)
	end,

	hint_store_to_rodata = function()
		local trap: Dump.Trap =
			{ kind = "readOnly", addr = 0x1010, size = 4, store = true, message = "" }
		local program = fib(true)
		program.rodata = { base = 0x1000, size = 64 }
		local text = Dump.crash(program, 0x80000054, trap, nil, 0x100000)
		expect.eq(
			string.find(
				text,
				"\n  hint: 0x00001010 is in .rodata; write to a copy in .data\n",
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
				"\n  hint: a native ELF address; lasm code starts at 0x80000000\n",
				1,
				true
			) ~= nil,
			true,
			text
		)
	end,

	hint_unknown_syscall = function()
		local trap: Dump.Trap = { kind = "syscall", number = 41, message = "" }
		local text = Dump.crash(fib(true), 0x80000054, trap, nil, 0x100000)
		expect.eq(
			string.find(
				text,
				"\n  hint: socket isn't in lasm; docs/runtime.md lists the calls it has\n",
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
		expect.eq(string.find(text, "hint:", 1, true), nil, text)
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
			string.find(text, "backtrace\n  … older calls dropped\n  main\n", 1, true) ~= nil,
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
				"error: 1-byte access at 0x00201ff7, past the end of memory (0x00100000)",
				"  --> lines 32–35, in print_u64",
				"",
				"     32 │ leaq digits+23(%rip), %rsi",
				"     33 │ movb $10, 0x200000(%rsi)",
				"     34 │ movq %rdi, %rax",
				"     35 │ movl $10, %ecx",
				"",
				"note: build with --debug for the exact line, cause and backtrace",
				"",
			}, "\n")
		)
	end,

	crash_without_text = function()
		local text = Dump.crash(fib(false), 0x80000054, OUT_OF_BOUNDS, nil, 0x100000)
		expect.eq(
			string.find(text, "  --> lines 32–35, in print_u64", 1, true) ~= nil,
			true,
			text
		)
		expect.eq(string.find(text, "│", 1, true), nil, text)
	end,

	crash_other_message = function()
		local trap: Dump.Trap = { kind = "other", message = "Workspace.Part is not valid" }
		local text = Dump.crash(fib(true), 0x80000000, trap, nil, 0x100000)
		expect.eq(
			string.find(text, "error: Workspace.Part is not valid", 1, true) ~= nil,
			true,
			text
		)
		expect.eq(string.find(text, "  --> lines 9–11, in main", 1, true) ~= nil, true, text)
	end,

	crash_in_prelude_block = function()
		local text = Dump.crash(fib(true), 0x80000100, OUT_OF_BOUNDS, nil, 0x100000)
		expect.eq(string.find(text, "  --> memcpy (prelude)", 1, true) ~= nil, true, text)
	end,

	where_names_file_lines_and_label = function()
		expect.eq(Dump.where(fib(true), 0x80000054), "fib.s:32-35, print_u64")
		expect.eq(Dump.where(fib(true), 0x80000100), "built-in prelude, memcpy")
	end,

	sentences_name_the_access = function()
		local cases: { [string]: Dump.Trap } = {
			["error: 4-byte write at 0x00001010, in read-only data"] = {
				kind = "readOnly",
				addr = 0x1010,
				size = 4,
				store = true,
				message = "",
			},
			["error: 2-byte read at 0x00000008, below the start of data"] = {
				kind = "belowData",
				addr = 8,
				size = 2,
				store = false,
				message = "",
			},
			["error: jump to 0x80000002, which isn't code"] = {
				kind = "badJump",
				addr = 0x80000002,
				message = "",
			},
			["error: divide by zero, or the quotient doesn't fit"] = {
				kind = "divide",
				message = "",
			},
			["error: unknown system call 999"] = {
				kind = "syscall",
				number = 999,
				message = "",
			},
			["error: stopped after 500 blocks (maxTurns)"] = {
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
			string.find(text, "+ 0x100001ff7     rsi (set on line 32)", 1, true) ~= nil,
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
				"  --> memcpy (prelude), called from line 33, in print_u64\n\n     32 │",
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
