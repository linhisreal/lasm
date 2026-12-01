--!strict
local Access = require("./Access")
local Dump = require("../dump/Dump")
local Hart = require("./Hart")
local Jobs = require("./Jobs")
local Types = require("./Types")

local TWO_32 = 4294967296
-- How many turns go by between two looks at the clock.
local TURNS = 2000
local PAUSED = {}

local Worker = {}

-- Gives what runs one job after another of the same program.
function Worker.new(program: Types.Program): (job: Jobs.Job) -> Jobs.Done?
	local hart: Hart.Hart? = nil
	local mem = buffer.create(0)
	local offset, stop = 0, 0

	local function raise(trap: Dump.Trap): ()
		error(trap.message, 0)
	end

	local function set(job: Jobs.Job): Hart.Hart
		local threads = program.threads
		if not threads then
			error("lasm: this program starts no threads", 0)
		end
		mem = buffer.create(buffer.len(job.memory))
		local regs = {}
		Jobs.unpack(job.regs, regs)
		local new = Hart.new({
			program = program,
			mem = mem,
			access = Access.new(program, buffer.len(mem), nil, raise),
			clock = function()
				local us = math.floor((os.clock() + offset) * 1e6)
				return us % TWO_32, us // TWO_32
			end,
			sys = function(): boolean
				error("lasm: a worker makes no system calls", 0)
			end,
			loop = {
				yieldEvery = TURNS,
				yield = function()
					if os.clock() >= stop then
						error(PAUSED, 0)
					end
				end,
				hold = function() end,
			},
			raise = raise,
		}, regs, job.pc)
		-- What other threads have to see at once is done where they are.
		local function leave(): nil
			return nil
		end
		for _, entry in threads.syncs do
			new.blocks[entry] = leave :: any
		end
		return new
	end

	return function(job)
		if not hart or buffer.len(mem) ~= buffer.len(job.memory) then
			hart = set(job)
		end
		local own = hart :: Hart.Hart
		local now = os.clock()
		offset, stop = job.elapsed - now, now + job.seconds
		buffer.copy(mem, 0, job.memory)
		Jobs.unpack(job.regs, own.regs)
		local load, save = own.rt.load :: (() -> ())?, own.rt.save :: (() -> ())?
		if load then
			load()
		end
		local before = own.loop.totals()
		own.loop.move(job.pc, 0)
		local ok, err = pcall(own.loop.go)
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

return Worker
