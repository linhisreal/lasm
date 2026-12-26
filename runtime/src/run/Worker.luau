--!strict
const Access = require("./Access")
const Hart = require("./Hart")
const Jobs = require("./Jobs")
const Types = require("./Types")
const DumpProgram = require("@lasm/dump/DumpProgram")

const TWO_32 = 4294967296
-- How many turns go by between two looks at the clock.
const TURNS = 2000
const PAUSED = {}

export function new(program: Types.Program): (job: Jobs.Job) -> Jobs.Done?
	Hart.load(program)
	local hart: Hart.Hart? = nil
	local mem = buffer.create(0)
	local offset, stop = 0, 0

	const function raise(trap: DumpProgram.Trap): ()
		error(trap.message, 0)
	end

	const function set(job: Jobs.Job): Hart.Hart
		const threads = program.threads
		if not threads then
			error("lasm: this program starts no threads", 0)
		end
		mem = buffer.create(buffer.len(job.memory))
		const regs = {}
		Jobs.unpack(job.regs, regs)
		const fresh = Hart.new({
			program = program,
			mem = mem,
			access = Access.new(program, buffer.len(mem), nil, raise),
			clock = function()
				const us = math.floor((os.clock() + offset) * 1e6)
				return us % TWO_32, us // TWO_32
			end,
			sys = function(): boolean
				error("lasm: a worker makes no system calls", 0)
			end,
			loop = {
				yieldEvery = TURNS,
				sampler = {},
				yield = function()
					if os.clock() >= stop then
						error(PAUSED, 0)
					end
				end,
				hold = function()
				end,
			},
			raise = raise,
		}, regs, job.pc, nil, false, false)
		const function leave(): nil
			-- What other threads have to see at once is done where they are.
			return nil
		end
		for _, entry in threads.syncs do
			fresh.blocks[entry] = leave :: any
		end
		return fresh
	end

	return function(job)
		if not hart or buffer.len(mem) ~= buffer.len(job.memory) then
			hart = set(job)
		end
		const own = hart :: Hart.Hart
		const now = os.clock()
		offset, stop = job.elapsed - now, now + job.seconds
		buffer.copy(mem, 0, job.memory)
		Jobs.unpack(job.regs, own.regs)
		const load, save = own.rt.load :: (() -> ())?, own.rt.save :: (() -> ())?
		if load then
			load()
		end
		const before = own.loop.totals()
		own.loop.move(job.pc, 0)
		const ok, err = pcall(own.loop.go)
		if not ok and (err :: any) ~= PAUSED then
			return nil
		end
		if save then
			save()
		end
		return {
			pc = own.loop.pc(),
			regs = Jobs.pack(own.regs),
			seconds = os.clock() - now,
			turns = own.loop.totals() - before,
			changes = Jobs.compare(job.memory, mem),
		}
	end
end
