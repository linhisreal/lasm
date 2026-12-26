--!strict
-- What the later of two calls is on 32-bit systems, where the earlier one had shorter numbers.
const LATER = {
	stat64 = "stat",
	lstat64 = "lstat",
	fstat64 = "fstat",
	fstatat64 = "newfstatat",
	ugetrlimit = "getrlimit",
	fadvise64_64 = "fadvise64",
	arm_fadvise64_64 = "fadvise64",
	_newselect = "select",
	sync_file_range2 = "sync_file_range",
}
-- RISC-V has none of these.
const NARROW = {
	stat = true,
	lstat = true,
	fstat = true,
	select = true,
}

export function names(arch: string): { [number]: string }
	-- A number stands only where it isn't the one after the last.
	const all = {}
	local next = 0
	for word in string.gmatch(require("@lasm/system/data/LinuxNumbers")[arch], "%S+") do
		const number = tonumber(word)
		if number then
			next = number
		else
			all[next] = word
			next += 1
		end
	end
	return all
end

export function numbered<T>(arch: string, calls: { [string]: T }): { [number]: T }
	const all = {}
	const short = arch == "arm" or arch == "i386"
	const wide = arch == "x86_64" or arch == "aarch64"
	for number, name in names(arch) do
		if wide then
			all[number] = calls[name]
		elseif not NARROW[name] then
			-- `getresuid` and its like store shorter numbers where there is a `getresuid32`.
			name = if short and calls[`{name}16`] then `{name}16` else name
			all[number] = calls[name] or calls[LATER[name] or string.gsub(name, "32$", "")]
		end
	end
	return all
end
