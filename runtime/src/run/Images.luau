--!strict
const Types = require("./Types")
const Place = require("@lasm/shell/Place")
const Errno = require("@lasm/system/Errno")
const FileTree = require("@lasm/system/FileTree")
const Files = require("@lasm/system/Files")

export type Hosted = Types.Program | () -> Types.Program
export type Image = {
	program: Types.Program?,
	tool: Place.Tool?,
	args: { string },
}

const HOSTED, TOOL = FileTree.HOSTED, FileTree.TOOL
const MOST_SCRIPTS = 4

const function named(text: string, mark: string): string?
	return if string.sub(text, 1, #mark) == mark then string.sub(text, #mark + 1) else nil
end

export function tools(): { [string]: Place.Tool }
	-- They take a while to load, which most programs needn't wait for.
	return require("@lasm/shell/Tools")
end

export function find(
	files: Files.Files,
	tools: { [string]: Place.Tool },
	programs: { [string]: Hosted },
	own: { program: Types.Program?, tool: Place.Tool? },
	path: string,
	args: { string }
): (Image?, number)
	-- What the file at `path` runs, or why it can't.
	-- Linux gives a program at least an empty name.
	args = if #args > 0 then args else { "" }
	for _ = 0, MOST_SCRIPTS do
		if path == "/proc/self/exe" then
			return { program = own.program, tool = own.tool, args = args }, 0
		end
		const bad, text = files.program(path)
		if bad ~= 0 then
			return nil, bad
		end
		const program = named(text, HOSTED)
		const hosted: any = if program then programs[program] else nil
		if hosted then
			const loaded = if type(hosted) == "function" then
					(hosted :: () -> Types.Program)()
				else
					hosted
			return { program = loaded, args = args }, 0
		end
		const tool = tools[named(text, TOOL) or ""]
		if tool then
			return { tool = tool, args = args }, 0
		end
		const interpreter, word = string.match(text, "^#![ \t]*([^ \t\n]+)[ \t]*([^\n]*)")
		if not interpreter then
			return nil, Errno.ENOEXEC
		end
		const scripted = { interpreter :: string }
		const one = string.match(word :: string, "^(.-)[ \t]*$") :: string
		if one ~= "" then
			table.insert(scripted, one)
		end
		table.insert(scripted, path)
		for i = 2, #args do
			table.insert(scripted, args[i])
		end
		path, args = interpreter :: string, scripted
	end
	return nil, Errno.ELOOP
end
