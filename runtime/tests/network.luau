--!strict
const Runtime = require("@lasm")

const function echo(): Runtime.Connection
	const said: { string } = {}
	local over = false
	local quiet = 3
	return {
		send = function(text)
			over = over or string.find(text, "bye") ~= nil
			table.insert(said, string.upper(text))
		end,
		receive = function()
			-- An answer takes a while.
			quiet -= 1
			if quiet > 0 then
				return ""
			end
			quiet = 3
			const text = table.remove(said, 1)
			return text or if over then nil else ""
		end,
	}
end

-- What answers under `--network`: something that shouts back on port 7, and a web server.
const function new(): Runtime.Network
	const web = Runtime.http(function(request)
		if string.find(request.Url, "/broken", 1, true) then
			error("no such place", 0)
		end
		const names = {}
		for name, value in request.Headers do
			table.insert(names, `{name}={value}`)
		end
		table.sort(names)
		return {
			StatusCode = 200,
			StatusMessage = "OK",
			Headers = { ["content-type"] = "text/plain", ["content-encoding"] = "gzip" },
			Body = `{request.Method} {request.Url} [{table.concat(names, " ")}] {request.Body
				or "-"}\n`,
		}
	end)
	return {
		connect = function(host, port)
			if port == 7 then
				return echo()
			end
			return if host == "closed.test" then nil else web.connect(host, port)
		end,
	}
end

return { new = new }
