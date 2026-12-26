--!strict
const CallContext = require("./CallContext")
const CharsetCalls = require("./CharsetCalls")
const EventCalls = require("./EventCalls")
const FileCalls = require("./FileCalls")
const LinuxCalls = require("./LinuxCalls")
const LinuxNumbers = require("./LinuxNumbers")
const OrderCalls = require("./OrderCalls")
const PathCalls = require("./PathCalls")
const ProfileCalls = require("./ProfileCalls")
const SignalCalls = require("./SignalCalls")
const SocketCalls = require("./SocketCalls")
const UserCalls = require("./UserCalls")
const Errno = require("@lasm/system/Errno")

type Handler = CallContext.Handler

-- The calls that raise SIGPIPE, with the argument that may have MSG_NOSIGNAL.
const BREAKS = { writev = 0, pwrite64 = 0, send = 4, sendto = 4, sendmsg = 3 }

const RESOLVE = 0xFF5

-- What only a system's administrator may do.
const PRIVILEGED = string.split(
	"acct bpf chroot clock_settime clock_settime64 delete_module fanotify_init finit_module init_module ioperm iopl kexec_file_load kexec_load mount move_mount fsopen fsmount open_tree open_by_handle_at perf_event_open pivot_root ptrace quotactl reboot setdomainname setgroups setgroups32 sethostname setns settimeofday stime swapoff swapon syslog umount umount2 vhangup",
	" "
)

export function new(context: CallContext.Context): { [number]: Handler }
	const named: { [string]: Handler } = {}
	for
		_, calls in {
			LinuxCalls.new(context),
			SignalCalls.new(context),
			UserCalls.new(context),
			PathCalls.new(context),
			SocketCalls.new(context),
			EventCalls.new(context),
		}
	do
		for name, call in calls do
			const flags = BREAKS[name]
			named[name] = if flags then
					FileCalls.breaking(context.options, call, flags)
				else
					function(args, mem, store)
						return true, call(args, mem, store)
					end
		end
	end
	for name, handler in SignalCalls.ending(context) do
		named[name] = handler
	end
	const function always(result: number): Handler
		return function()
			return true, result
		end
	end
	for _, name in PRIVILEGED do
		named[name] = always(Errno.EPERM)
	end
	const handlers = LinuxNumbers.numbered(context.abi.arch, named)
	handlers[RESOLVE] = named.lasm_resolve
	-- Programs are ready for a kernel that hasn't got some call.
	const missing = always(Errno.ENOSYS)
	for number in LinuxNumbers.names(context.abi.arch) do
		handlers[number] = handlers[number] or missing
	end
	for
		_, calls in {
			OrderCalls.new(context),
			CharsetCalls.new(context),
			ProfileCalls.new(context)
		}
	do
		for number, call in calls do
			handlers[number] = function(args, mem, store)
				return true, call(args, mem, store)
			end
		end
	end
	return handlers
end
