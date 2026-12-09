--!strict
const function names(declaration: string): { string }
	const found = {}
	const left = string.match(declaration, "^export const ([^=]*)")
	if left then
		const plain = string.gsub(string.gsub(left, "%b()", ""), "%b{}", "")
		for part in string.gmatch(plain, "[^,]+") do
			table.insert(found, string.match(part, "[%w_]+"))
		end
	else
		table.insert(found, string.match(declaration, "export function ([%w_]+)"))
	end
	return found
end

const function visit(node: Node, ctx: Context)
	if node:parent() then
		return
	end
	const fields = {}
	const statements = node:children()
	for at, statement in statements do
		const kind, text = statement:kind(), statement:text()
		local plain = text
		if kind == "Local" or kind == "Function" then
			if string.find(text, "^export local") then
				error("export a const: a table can't follow a local that changes later")
			end
			for _, name in names(text) do
				table.insert(fields, `{name} = {name}`)
			end
			plain = string.gsub(plain, "^export const ", "const ")
			plain = string.gsub(plain, "^export function ", "const function ")
			plain = string.gsub(plain, "^(@[^\n]*\n)export function ", "%1const function ")
		end
		if at == #statements and #fields > 0 then
			plain ..= `\nreturn table.freeze(\{ {table.concat(fields, ", ")} })`
		end
		if plain ~= text then
			ctx:replace(statement, plain)
		end
	end
end

const worm: Worm = { rules = { table = { visit = visit } } }

return worm
