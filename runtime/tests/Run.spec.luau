--!strict
const expect = require("./expect")
const Runtime = require("@lasm")

const ENTRY = 0x80000000

const function program(blocks: any, data: string?): Runtime.Program
	return {
		arch = "riscv32",
		entry = ENTRY,
		dataBase = 0x1000,
		data = data or "",
		bssSize = 0,
		blocks = blocks,
	}
end

const function x86(blocks: any, data: string?): Runtime.Program
	const p = program(blocks, data)
	p.arch = "x86_64"
	return p
end

const function aarch64(blocks: any, data: string?): Runtime.Program
	const p = program(blocks, data)
	p.arch = "aarch64"
	return p
end

const function scripted(script: string): Runtime.Program
	-- A program that runs `script` in the shell, with the variables it was given.
	local data = "/bin/sh\0sh\0-c\0" .. script .. "\0"
	data ..= string.rep("\0", -#data % 4)
	const list = 0x1000 + #data
	data ..= string.pack("<I4I4I4I4", 0x1008, 0x100B, 0x100E, 0)
	return program(function(r, _, sys)
		return {
			[ENTRY] = function(): number?
				r[10], r[11], r[17] = 0x1000, list, 221
				if not sys() then
					return nil
				end
				return 0
			end,
		}
	end, data)
end

const function capture(): ({ string }, (string) -> ())
	const out = {}
	return out, function(text)
		table.insert(out, text)
	end
end

const function copied(change: (m: buffer) -> ()): Runtime.RunResult
	-- The function at 0x1000 adds one to x0; `change` may write to its copy at 0x1010 first.
	const p = aarch64(function(r, m)
		return {
			[ENTRY] = function(): number?
				buffer.copy(m, 0x1010, m, 0x1000, 8)
				change(m)
				r[0], r[60] = 0, ENTRY + 4
				return 0x1010
			end,
			[ENTRY + 4] = function(): number?
				return 0
			end,
			[0x1000] = function(): number?
				r[0] += 1
				return r[60]
			end,
		}
	end, "abcdefgh")
	p.bssSize = 64
	p.copies = { { entry = 0x1000, base = 0x1000, size = 8 } }
	return Runtime.run(p)
end

const function mapped(length: number, flags: number, memorySize: number?): (number, number)
	local first, second = 0, 0
	Runtime.run(aarch64(function(r, _, sys)
		const function map(): number
			r[0], r[2], r[3], r[6], r[16], r[17] = 0, length, 0, flags, 222, 0
			sys()
			return r[0]
		end

		return {
			[ENTRY] = function(): number?
				first = map()
				second = map()
				return 0
			end,
		}
	end, "data"), { memorySize = memorySize })
	return first, second
end

return {
	a_copy_of_a_function_runs_as_the_original = function()
		expect.eq(copied(function()
		end).exitCode, 1)
	end,

	a_changed_copy_does_not_run = function()
		expect.errors(function()
			copied(function(m)
				buffer.writeu8(m, 0x1017, 0)
			end)
		end, "lasm: jump to 0x00001010, which is not an instruction")
	end,

	mmap_gives_fresh_pages = function()
		const first, second = mapped(5000, 0x22)
		expect.eq(first % 4096, 0)
		expect.eq(second, first + 0x2000)
	end,

	getrandom_fills_the_whole_buffer = function()
		local results, zeros = {}, 0
		Runtime.run(aarch64(function(r, m, sys)
			const function get(size: number, flags: number)
				r[0], r[2], r[4], r[16], r[17] = 0x1000, size, flags, 278, 0
				sys()
				table.insert(results, r[0])
			end
			return {
				[ENTRY] = function(): number?
					get(64, 0)
					get(64, 8)
					for at = 0x1000, 0x103C, 4 do
						zeros += if buffer.readu32(m, at) == 0 then 1 else 0
					end
					return 0
				end,
			}
		end, string.rep("\0", 64)))
		expect.eq(results[1], 64)
		expect.eq(results[2], 0x100000000 - 22)
		expect.eq(zeros < 3, true)
	end,

	a_fault_goes_on_at_the_handler_with_what_happened = function()
		local seen = ""
		local tries = 0
		const function faulting(taken: boolean): Runtime.RunResult
			return Runtime.run(aarch64(function(r, m, sys, rt)
				const function handle(entry: number)
					r[0], r[2], r[16], r[17] = entry, 0x1000, 0xFFB, 0
					sys()
				end
				return {
					[ENTRY] = function(): number?
						handle(ENTRY + 8)
						return ENTRY + 4
					end,
					[ENTRY + 4] = function(): number?
						return rt.at(0x20, 4, 4)
					end,
					[ENTRY + 8] = function(): number?
						const function word(i: number): number
							return buffer.readu32(m, 0x1000 + 4 * i)
						end
						seen = `{word(0)} {word(1)} {word(2)} {word(4) - ENTRY}`
						buffer.writeu32(m, 0x1000, 0)
						tries += 1
						if tries < 3 then
							return ENTRY + 4
						end
						if not taken then
							handle(0)
						end
						r[0] = 9
						return 0
					end,
				}
			end, string.rep("\0", 32)), {
				yield = function()
				end
			})
		end
		expect.eq(faulting(true).exitCode, 9)
		expect.eq(seen, "11 1 36 4")
		expect.eq(tries, 3)
		expect.errors(function()
			faulting(false)
		end, "0x00000024")
	end,

	main_gets_its_arguments = function()
		const function given(
			arch: string,
			slots: { number },
			pointer: number,
			label: string?
		): string
			local seen = ""
			const p = program(function(r, m)
				return {
					[ENTRY] = function(): number?
						seen = `{r[slots[1]]}`
						for i = 0, r[slots[1]] - 1 do
							const at = buffer.readu32(m, r[slots[2]] + i * pointer)
							seen ..= " "
								.. (string.match(buffer.readstring(m, at, 8), "^%Z*") :: string)
						end
						if r[slots[1]] > 0 then
							expect.eq(buffer.readu32(m, r[slots[3]] - pointer), 0)
							expect.eq(buffer.readu32(m, r[slots[3]]), 0)
						end
						return 0
					end,
				}
			end, "data")
			p.arch = arch :: any
			p.debug = {
				file = "a/tool.s",
				lines = {},
				labels = { [ENTRY] = label or "main" },
				calls = {},
			} :: any
			Runtime.run(p, { args = { "-x", "" } })
			return seen
		end
		expect.eq(given("riscv32", { 10, 11, 12 }, 4), "3 tool -x ")
		expect.eq(given("x86_64", { 14, 12, 4 }, 8), "3 tool -x ")
		expect.eq(given("aarch64", { 0, 2, 4 }, 8), "3 tool -x ")
		expect.eq(given("arm", { 0, 2, 4 }, 4), "3 tool -x ")
		expect.eq(given("arm", { 0, 2, 4 }, 4, "_start"), "0")
	end,

	mmap_reports_what_it_cannot_do = function()
		expect.eq(mapped(0, 0x22), -22 % 4294967296)
		expect.eq(mapped(4096, 0x32), -12 % 4294967296)
		expect.eq(mapped(4096, 0x02), -9 % 4294967296)
		expect.eq(mapped(0x100000, 0x22), -12 % 4294967296)
		expect.eq(mapped(4096, 0x22, 0x10000), -12 % 4294967296)
	end,

	result_counts_turns_and_output_and_logs_syscalls = function()
		const lines, log = capture()
		const _, stdout = capture()
		const result = Runtime.run(program(function(r, m, sys)
			return {
				[ENTRY] = function(): number?
					buffer.writestring(m, 0x1000, "hi")
					r[10], r[11], r[12], r[17] = 1, 0x1000, 2, 64
					sys()
					return ENTRY + 4
				end,
				[ENTRY + 4] = function(): number?
					r[10], r[17] = 0, 93
					sys()
					return nil
				end,
			}
		end), { stdout = stdout, syscalls = log, yieldEvery = 1 })
		expect.eq(result.turns, 2)
		expect.eq(result.written, 2)
		expect.eq(result.yields, 1)
		expect.eq(#lines, 2)
		expect.eq(string.find(lines[1], 'write  "hi" to stdout', 1, true) ~= nil, true, lines[1])
		expect.eq(string.find(lines[2], "exit   with code 0", 1, true) ~= nil, true, lines[2])
	end,

	span_checks_a_whole_range = function()
		local seen: { boolean } = {}
		Runtime.run(program(function(_, _, _, rt)
			return {
				[ENTRY] = function(): number?
					seen = {
						rt.span(0x1000, 0, 16),
						rt.span(0x1000, -1, 4),
						rt.span(1024 * 1024 - 8, 0, 8),
						rt.span(1024 * 1024 - 8, 4, 8),
						rt.span(0xFFFFFFF0, 0x10, 0x1010),
					}
					return nil
				end,
			}
		end), {
			stdout = function()
			end
		})
		expect.eq(seen[1], true)
		expect.eq(seen[2], false)
		expect.eq(seen[3], true)
		expect.eq(seen[4], false)
		expect.eq(seen[5], false)
	end,

	x86_write_and_exit = function()
		const out, stdout = capture()
		const result = Runtime.run(x86(function(r, _, sys)
			return {
				[ENTRY] = function(): number?
					r[0], r[14], r[12], r[4] = 1, 1, 0x1000, 3
					sys()
					r[0], r[14] = 60, 7
					if not sys() then
						return nil
					end
					return ENTRY
				end,
			}
		end, "hi\n"), { stdout = stdout })
		expect.eq(table.concat(out), "hi\n")
		expect.eq(result.exitCode, 7)
	end,

	exit_block_runs_before_the_exit_code_is_read = function()
		const result = Runtime.run(program(function(r)
			local a0 = 0
			return {
				[0] = function(): number?
					r[10] = a0
					return nil
				end,
				[ENTRY] = function(): number?
					a0 = 7
					return 0
				end,
			}
		end))
		expect.eq(result.exitCode, 7)
	end,

	aarch64_writes_and_exits_through_x8 = function()
		const out, stdout = capture()
		const result = Runtime.run(aarch64(function(r, _, sys)
			return {
				[ENTRY] = function(): number?
					-- x0 = 1, x1 = 0x1000, x2 = 3, x8 = 64 (write), each as two words.
					r[0], r[2], r[4], r[16] = 1, 0x1000, 3, 64
					sys()
					r[0], r[16] = 9, 93
					if not sys() then
						return nil
					end
					return ENTRY
				end,
			}
		end, "hi\n"), { stdout = stdout })
		expect.eq(table.concat(out), "hi\n")
		expect.eq(result.exitCode, 9)
	end,

	aarch64_ret_to_zero_exits_with_x0_and_stack_is_at_the_top = function()
		local seen = {}
		const result = Runtime.run(aarch64(function(r)
			return {
				[ENTRY] = function(): number?
					seen = { r[62], r[60] }
					r[0], r[1] = 42, 0xFFFFFFFF
					return r[60]
				end,
			}
		end))
		expect.eq(seen[1], 1024 * 1024)
		expect.eq(seen[2], 0)
		expect.eq(result.exitCode, 42)
	end,

	x86_ret_to_zero_exits_with_rax = function()
		const result = Runtime.run(x86(function(r, m)
			return {
				[ENTRY] = function()
					r[0], r[1] = 0xFFFFFFFF, 0xFFFFFFFF
					return buffer.readu32(m, r[8])
				end,
			}
		end))
		expect.eq(result.exitCode, -1)
	end,

	x86_stack_starts_below_memory_top = function()
		const seen = {}
		Runtime.run(x86(function(r, m)
			return {
				[ENTRY] = function()
					seen.rsp, seen.high = r[8], r[9]
					seen.ret = buffer.readu32(m, r[8]) + buffer.readu32(m, r[8] + 4)
					seen.xmm = r[95]
					return 0
				end,
			}
		end), { memorySize = 0x10000 })
		expect.eq(seen.rsp, 0x10000 - 8)
		expect.eq(seen.high, 0)
		expect.eq(seen.ret, 0)
		expect.eq(seen.xmm, 0)
	end,

	x86_write_result_sign_extends = function()
		const seen = {}
		Runtime.run(x86(function(r, _, sys)
			return {
				[ENTRY] = function()
					r[0], r[14], r[12], r[4] = 1, 5, 0x1000, 0
					sys()
					seen.lo, seen.hi = r[0], r[1]
					return 0
				end,
			}
		end))
		expect.eq(seen.lo, 4294967287)
		expect.eq(seen.hi, 0xFFFFFFFF)
	end,

	ret_from_main_exits_with_a0 = function()
		const result = Runtime.run(program(function(r)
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
		const out = {}
		const result = Runtime.run(program(function(r, _, sys)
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
		end, "hey"), {
			stdout = function(text)
				table.insert(out, text)
			end,
		})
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
						return buffer.readu32(m, rt.at(0, 0, 4))
					end,
				}
			end))
		end, "memory access at 0x00000000 is out of bounds")
	end,

	store_to_rodata_traps = function()
		const p = x86(function(_, m, _, rt)
			return {
				[ENTRY] = function()
					buffer.writeu32(m, rt.atStore(0x1000, 4, 4), 1)
					buffer.writeu8(m, rt.atStore(0x1000, 2, 1), 1)
					return 0
				end,
			}
		end, "abcdefgh")
		p.rodata = { base = 0x1004, size = 4 }
		expect.errors(function()
			Runtime.run(p)
		end, "write to read-only memory at 0x00001004")
	end,

	store_beside_rodata_passes = function()
		const p = x86(function(_, m, _, rt)
			return {
				[ENTRY] = function()
					buffer.writeu32(m, rt.atStore(0x1000, 0, 4), 1)
					buffer.writeu8(m, rt.atStore(0x1008, 0, 1), 1)
					return nil
				end,
			}
		end, "abcdefghi")
		p.rodata = { base = 0x1004, size = 4 }
		Runtime.run(p)
	end,

	store_to_constants_traps = function()
		const p = x86(function(_, m, _, rt)
			return {
				[ENTRY] = function()
					buffer.writeu32(m, rt.atStore(0x1000, 4, 4), 1)
					expect.eq(rt.stores(0x1000, 4, 4), true)
					expect.eq(rt.stores(0x1000, 0, 8), false)
					expect.eq(rt.span(0x1000, 0, 8), true)
					buffer.writeu8(m, rt.atStore(0x1000, 3, 1), 1)
					return 0
				end,
			}
		end, "abcdefgh")
		p.constants = 0x1004
		expect.errors(function()
			Runtime.run(p)
		end, "write to read-only memory at 0x00001003")
	end,

	bridge_store_checks_rodata = function()
		const p = x86(function(r, _, sys)
			return {
				[ENTRY] = function()
					r[0] = 0x1000
					sys()
					return nil
				end,
			}
		end, "abcdefgh")
		p.rodata = { base = 0x1004, size = 4 }
		expect.errors(function()
			Runtime.run(p, {
				bridge = {
					[0x1000] = function(_, mem, store)
						buffer.writeu32(mem, store(0x1000, 4), 1)
						buffer.writeu32(mem, store(0x1004, 4), 1)
						return true, nil
					end,
				},
			})
		end, "write to read-only memory at 0x00001004")
	end,

	high_access_names_address = function()
		expect.errors(function()
			Runtime.run(program(function(_, m, _, rt)
				return {
					[ENTRY] = function()
						buffer.writeu32(m, rt.at(0xFFFF0, 0xE, 4), 1)
						return 0
					end,
				}
			end))
		end, "memory access at 0x000ffffe is out of bounds")
	end,

	at_adds_and_wraps = function()
		local seen = {}
		Runtime.run(program(function(_, _, _, rt)
			return {
				[ENTRY] = function(): number?
					seen = {
						rt.at(0x2000, 0x10, 4),
						rt.at(0x2010, -0x10, 4),
						rt.at(0xFFFFFFFC, 0x1008, 4),
					}
					return nil
				end,
			}
		end))
		expect.eq(seen[1], 0x2010)
		expect.eq(seen[2], 0x2000)
		expect.eq(seen[3], 0x1004)
	end,

	wrapped_access_names_wrapped_address = function()
		expect.errors(function()
			Runtime.run(program(function(_, m, _, rt)
				return {
					[ENTRY] = function()
						return buffer.readu32(m, rt.at(0xFFFFFFF0, 0x20, 4))
					end,
				}
			end))
		end, "memory access at 0x00000010 is out of bounds")
	end,

	blocks_report_the_turns_they_ran = function()
		local count, yields = 0, 0
		Runtime.run(program(function()
			return {
				[ENTRY] = function(): (number?, number)
					count += 1
					return if count > 10 then nil else ENTRY, 30
				end,
			}
		end), {
			yieldEvery = 128,
			yield = function()
				yields += 1
			end,
		})
		expect.eq(yields, 2)
	end,

	profile_counts_turns_per_block = function()
		local calls = 0
		const profile: { [number]: number } = {}
		Runtime.run(program(function()
			return {
				[ENTRY] = function(): (number?, number?)
					calls += 1
					if calls == 3 then
						return nil, nil
					end
					return ENTRY + 4, 3
				end,
				[ENTRY + 4] = function(): (number?, number?)
					return ENTRY, nil
				end,
			}
		end), { profile = profile })
		expect.eq(profile[ENTRY], 7)
		expect.eq(profile[ENTRY + 4], 2)
	end,

	sleeping_yields_until_the_time_has_passed = function()
		local yields = 0
		const sleeps = {}
		const p = program(function(r, m, sys)
			return {
				[ENTRY] = function(): number?
					const function sleep(clock: number, flags: number, at: number)
						r[17], r[10], r[11], r[12], r[13] = 407, clock, flags, at, 0
						sys()
						table.insert(sleeps, r[10])
					end
					buffer.writeu32(m, 0x1008, 20000000)
					sleep(1, 0, 0x1000)
					buffer.writeu32(m, 0x1008, 1000000000)
					sleep(1, 0, 0x1000)
					sleep(1, 0, 0xFFFFFFF0)
					sleep(3, 0, 0x1000)
					return nil
				end,
			}
		end)
		p.bssSize = 16
		const started = os.clock()
		Runtime.run(p, {
			yield = function()
				yields += 1
			end,
		})
		expect.eq(os.clock() - started >= 0.02, true)
		expect.eq(yields > 0, true)
		expect.eq(table.concat(sleeps, " "), "0 4294967274 4294967282 4294967274")
	end,

	yields_every_n = function()
		local count, yields = 0, 0
		Runtime.run(program(function()
			return {
				[ENTRY] = function(): number?
					count += 1
					return if count == 25 then nil else ENTRY
				end,
			}
		end), {
			yieldEvery = 10,
			yield = function()
				yields += 1
			end,
		})
		expect.eq(yields, 2)
	end,

	bridge_syscall = function()
		const result = Runtime.run(program(function(r, _, sys)
			return {
				[ENTRY] = function()
					r[17] = 0x1000
					sys()
					return r[1]
				end,
			}
		end), {
			bridge = {
				[0x1000] = function()
					return true, 42
				end,
			},
		})
		expect.eq(result.exitCode, 42)
	end,

	zero_yield_every_errors = function()
		expect.errors(function()
			Runtime.run(program(function()
				return {}
			end), { yieldEvery = 0 })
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

	report_receives_dump_and_error_is_short = function()
		const p = program(function()
			return {
				[ENTRY] = function()
					return 0x80000002
				end,
			}
		end)
		p.debug = { file = "a.s", lines = { [ENTRY] = { 3, 4 } }, labels = { [ENTRY] = "main" } }
		local dump: string? = nil
		expect.errors(function()
			Runtime.run(p, {
				report = function(text)
					dump = text
				end,
			})
		end, "lasm: jump to 0x80000002, which is not an instruction (a.s:3-4, main)")
		expect.eq(dump ~= nil and string.find(dump, "✕ a.s crashed", 1, true) == 1, true, dump)
	end,

	divide_and_float_errors_reach_the_dump_with_their_values = function()
		const function crash(message: string): string
			const p = x86(function()
				return {
					[ENTRY] = function()
						error(message, 0)
					end,
				}
			end)
			p.debug = {
				file = "a.s",
				lines = { [ENTRY] = { 3, 4 } },
				labels = { [ENTRY] = "main" }
			}
			local dump = ""
			const ok = pcall(Runtime.run, p, {
				report = function(text: string)
					dump = text
				end,
			} :: Runtime.RunOptions)
			expect.eq(ok, false)
			return dump
		end

		const zero = crash("lasm: divide error: 0x7 / 0x0, unsigned 32-bit quotient")
		expect.eq(string.find(zero, "\nerror: divide by zero\n", 1, true) ~= nil, true, zero)
		const wide = crash("lasm: divide error: 0x100000000 / 0x1, unsigned 32-bit quotient")
		expect.eq(string.find(wide, "edx isn't 0", 1, true) ~= nil, true, wide)
		const float = crash("lasm: floating-point exception: ZE OE")
		expect.eq(
			string.find(float, "divide by zero (ZE) and overflow (OE)", 1, true) ~= nil,
			true,
			float
		)
	end,

	no_debug_keeps_old_message = function()
		expect.errors(function()
			Runtime.run(program(function(_, m, _, rt)
				return {
					[ENTRY] = function()
						buffer.writeu8(m, rt.at(0, 0, 1), 1)
						return nil
					end,
				}
			end))
		end, "lasm: memory access at 0x00000000 is out of bounds (in block 0x80000000)")
	end,

	max_turns_stops = function()
		expect.errors(function()
			Runtime.run(program(function()
				return {
					[ENTRY] = function()
						return ENTRY
					end,
				}
			end), { maxTurns = 500 })
		end, "lasm: stopped after 500 blocks")
	end,
	max_turns_names_the_block_that_ran = function()
		expect.errors(function()
			Runtime.run(program(function()
				return {
					[ENTRY] = function()
						return ENTRY + 4
					end,
					[ENTRY + 4] = function()
						return ENTRY
					end,
				}
			end), { maxTurns = 500 })
		end, "lasm: stopped after 500 blocks (in block 0x80000004)")
	end,

	a_bad_debug_table_keeps_the_real_error = function()
		const p = program(function()
			return {
				[ENTRY] = function()
					return 0x80000002
				end,
			}
		end)
		p.debug = { file = "a.s", lines = { [ENTRY] = 5 }, labels = 5 } :: any
		expect.errors(function()
			Runtime.run(p, {
				report = function()
				end
			})
		end, "lasm: jump to 0x80000002, which is not an instruction")
	end,
	["the shell runs the programs the host has"] = function()
		const out, stdout = capture()
		local loaded = 0
		const hello = program(function(r, _, sys)
			return {
				[ENTRY] = function(): number?
					r[10], r[11], r[12], r[17] = 1, 0x1000, 6, 64
					sys()
					r[10] = 5
					return 0
				end,
			}
		end, "hello\n")
		const options: Runtime.RunOptions = {
			stdout = stdout,
			env = { NAME = "a b", PATH = "/games:/bin" },
			programs = {
				["/games/hello"] = function()
					loaded += 1
					return hello
				end,
				["/bin/never"] = function(): Runtime.Program
					error("not asked for")
				end,
			},
		}
		const result = Runtime.run(
			scripted('hello; echo $? "$NAME"; ls /games; cp /games/hello h; ./h | cat; exit 3'),
			options
		)
		expect.eq(table.concat(out), "hello\n5 a b\nhello\nhello\n")
		expect.eq(result.exitCode, 3)
		expect.eq(loaded, 2)
	end,
	["a shell's child that writes to a closed pipe ends quietly"] = function()
		const out, stdout = capture()
		const result = Runtime.run(
			scripted("while :; do echo y; done | head -n 2; echo $?; kill -9 $$"),
			{ stdout = stdout }
		)
		expect.eq(table.concat(out), "y\ny\n0\n")
		expect.eq(result.exitCode, 137)
	end,
}
