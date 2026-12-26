--!strict
-- A connection to somewhere outside. `receive` gives "" when nothing has come yet, and nil at the end.
export type Connection = {
	send: (text: string) -> (),
	receive: () -> string?,
	close: (() -> ())?,
}
-- What a host offers. Nil means that nothing answers there. All of it but `close` may yield.
export type Network = {
	connect: (host: string, port: number) -> Connection?,
}

export type Request = {
	Url: string,
	Method: string,
	Headers: { [string]: string },
	Body: string?,
}
export type Response = {
	StatusCode: number,
	StatusMessage: string,
	Headers: { [string]: string },
	Body: string,
}

type Head = { method: string, target: string, version: string, fields: { [string]: string } }

const SECURE = 443
const PORTS = { [80] = true, [SECURE] = true }
-- Roblox sets these itself, and the body has already been put together or unpacked.
const OWN = {
	["host"] = true,
	["connection"] = true,
	["content-length"] = true,
	["transfer-encoding"] = true,
	["accept-encoding"] = true,
	["content-encoding"] = true,
	["keep-alive"] = true,
	["expect"] = true,
	["user-agent"] = true,
}

const function parse(text: string): Head?
	const lines = string.split(string.gsub(text, "\r\n", "\n"), "\n")
	const method, target, version = string.match(lines[1], "^(%u+) (%S+) HTTP/(1%.[01])$")
	if not method then
		return nil
	end
	const fields: { [string]: string } = {}
	for i = 2, #lines do
		const name, value = string.match(lines[i], "^([^:%s]+):%s*(.-)%s*$")
		if name then
			fields[string.lower(name)] = value
		end
	end
	return { method = method, target = target, version = version, fields = fields } :: Head
end

const function unchunk(text: string): (string?, number)
	-- The body and where it ends, or nil while some of it is still to come.
	const parts = {}
	local at = 1
	while true do
		const _, past, digits = string.find(text, "^(%x+)[^\n]*\n", at)
		if not past then
			return nil, 0
		end
		const size = tonumber(digits, 16) :: number
		at = past + 1
		if size == 0 then
			-- Fields may follow, up to an empty line.
			while true do
				const _, over, line = string.find(text, "^([^\n]*)\n", at)
				if not over then
					return nil, 0
				end
				at = over + 1
				if line == "" or line == "\r" then
					return table.concat(parts), at
				end
			end
		elseif #text < at + size + 1 then
			return nil, 0
		end
		table.insert(parts, string.sub(text, at, at + size - 1))
		const _, over = string.find(text, "^\r?\n", at + size)
		at = (over or at + size - 1) + 1
	end
end

const function answer(head: Head, response: Response, last: boolean): string
	const lines = { `HTTP/1.1 {response.StatusCode} {response.StatusMessage}` }
	for name, value in response.Headers do
		if not OWN[string.lower(name)] then
			table.insert(lines, `{name}: {value}`)
		end
	end
	table.insert(lines, `Content-Length: {#response.Body}`)
	table.insert(lines, `Connection: {if last then "close" else "keep-alive"}`)
	const body = if head.method == "HEAD" then "" else response.Body
	return table.concat(lines, "\r\n") .. "\r\n\r\n" .. body
end

export function http(request: (Request) -> Response): Network
	-- Gives programs that speak HTTP themselves what a function such as Roblox's RequestAsync does.
	const function connect(host: string, port: number): Connection
		local parts, size, need = {}, 0, 0
		local head: Head? = nil
		local ready: { string } = {}
		local over = false

		const function say(code: number, message: string, text: string, last: boolean)
			const response = {
				StatusCode = code,
				StatusMessage = message,
				Headers = {},
				Body = text
			}
			const none = { method = "", target = "", version = "", fields = {} }
			table.insert(ready, answer(head or none, response, last))
			over = over or last
		end

		const function ask(its: Head, body: string)
			const fields, headers = its.fields, {}
			for name, value in fields do
				if not OWN[name] then
					headers[name] = value
				end
			end
			-- The program can't encrypt what it says, so the port decides.
			const scheme = if port == SECURE then "https" else "http"
			const name = string.gsub(fields.host or host, ":%d+$", "")
			const place = if PORTS[port] then name else `{name}:{port}`
			const url = if string.find(its.target, "^https?://") then
					its.target
				else
					`{scheme}://{place}{its.target}`
			const wish = string.lower(fields.connection or "")
			const last = wish == "close" or its.version == "1.0" and wish ~= "keep-alive"
			const ok, response: any = pcall(request, {
				Url = url,
				Method = its.method,
				Headers = headers,
				Body = if #body > 0 then body else nil,
			})
			if ok then
				table.insert(ready, answer(its, response, last))
				over = over or last
			else
				say(502, "Bad Gateway", `{response}\n`, last)
			end
		end

		const function step(): boolean
			-- Does one more part of what was sent, if all of it is there.
			const text = table.concat(parts)
			parts = { text }
			local its = head
			local rest = text
			if not its then
				const _, past = string.find(text, "\r?\n\r?\n")
				if not past then
					if
						size > 0
						and not string.find(text, "^%u*$")
						and not string.find(text, "^%u+ ")
					then
						say(400, "Bad Request", "Only HTTP goes through here.\n", true)
					end
					return false
				end
				its = parse(string.gsub(string.sub(text, 1, past), "%s+$", ""))
				if not its then
					say(400, "Bad Request", "Only HTTP goes through here.\n", true)
					return false
				end
				head = its
				rest = string.sub(text, past + 1)
				if string.lower(its.fields.expect or "") == "100-continue" then
					table.insert(ready, "HTTP/1.1 100 Continue\r\n\r\n")
				end
			end
			const fields = (its :: Head).fields
			local body: string? = nil
			local past = 1
			if string.find(string.lower(fields["transfer-encoding"] or ""), "chunked") then
				body, past = unchunk(rest)
			else
				const length = tonumber(fields["content-length"] or "0") or 0
				if #rest >= length then
					body, past = string.sub(rest, 1, length), length + 1
				end
				need = length
			end
			if not body then
				parts, size = { rest }, #rest
				return false
			end
			rest = string.sub(rest, past)
			parts, size, need = { rest }, #rest, 0
			ask(its :: Head, body)
			head = nil
			return size > 0
		end

		return {
			send = function(text)
				if over then
					return
				end
				table.insert(parts, text)
				size += #text
				local more = size >= need
				while more and not over do
					more = step()
				end
			end,
			receive = function()
				if #ready == 0 then
					return if over then nil else ""
				end
				const text = table.concat(ready)
				ready = {}
				return text
			end,
		}
	end
	return { connect = connect }
end
