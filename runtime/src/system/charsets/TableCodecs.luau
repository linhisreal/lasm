--!strict
const Codec = require("./Codec")
const Tables = require("./Tables")

const BAD, SHORT = Codec.BAD, Codec.SHORT
const OUT, IN = 0x0E, 0x0F

const function linear(key: number): number
	-- GB18030's characters of four bytes count up in this order.
	const a, b = key // 0x1000000, key // 0x10000 % 256
	const c, d = key // 0x100 % 256, key % 256
	return (((a - 0x81) * 10 + b - 0x30) * 126 + c - 0x81) * 10 + d - 0x30
end
const function key(at: number): number
	const d = at % 10 + 0x30
	const c = at // 10 % 126 + 0x81
	const b = at // 1260 % 10 + 0x30
	return ((at // 12600 + 0x81) * 256 + b) * 0x10000 + c * 256 + d
end

const function far(all: Tables.Table): (Codec.Codec) -> Codec.Codec
	const segments = all.far
	const function find(value: number, field: "at" | "code"): number
		local lo, hi = 1, #segments
		while lo < hi do
			const middle = (lo + hi + 1) // 2
			if (segments[middle] :: any)[field] <= value then
				lo = middle
			else
				hi = middle - 1
			end
		end
		return lo
	end
	-- By the characters they stand for too, since a few are out of order.
	const byCode = table.clone(segments)
	table.sort(byCode, function(a: Tables.Stretch, b: Tables.Stretch)
		return a.code < b.code
	end)

	return function(near)
		return {
			plain = true,
			read = function(mem, at, left, state)
				const first = buffer.readu8(mem, at)
				if first < 0x81 or first == 0xFF or left < 2 then
					return near.read(mem, at, left, state)
				end
				const second = buffer.readu8(mem, at + 1)
				if second < 0x30 or second > 0x39 then
					return near.read(mem, at, left, state)
				elseif left < 4 then
					return SHORT
				end
				const third = buffer.readu8(mem, at + 2)
				if third < 0x81 or third == 0xFF then
					return BAD, 3
				end
				const fourth = buffer.readu8(mem, at + 3)
				if fourth < 0x30 or fourth > 0x39 then
					return BAD, 4
				end
				const place = linear(((first * 256 + second) * 256 + third) * 256 + fourth)
				const segment = segments[find(place, "at")]
				if place < segment.at or place >= segment.at + segment.count then
					return BAD, 4
				end
				return 4, segment.code + place - segment.at
			end,
			write = function(code, state, to, at)
				if all.encode[code] then
					return near.write(code, state, to, at)
				end
				local lo, hi = 1, #byCode
				while lo < hi do
					const middle = (lo + hi + 1) // 2
					if byCode[middle].code <= code then
						lo = middle
					else
						hi = middle - 1
					end
				end
				const segment = byCode[lo]
				if code < segment.code or code >= segment.code + segment.count then
					return nil
				end
				return Codec.bytes(to, at, key(segment.at + code - segment.code))
			end,
		}
	end
end

const function simple(all: Tables.Table): Codec.Codec
	const decode, encode, leads = all.decode, all.encode, all.leads
	const skips, doubles = all.skips, all.doubles
	local plain = true
	for i = 0, 127 do
		plain = plain and decode[i] == i and not leads[i]
	end
	return {
		plain = plain,
		read = function(mem, at, left)
			local whole = buffer.readu8(mem, at)
			local size = 1
			while true do
				const code = decode[whole]
				if code and (whole >= 256 or size == 1) then
					return size, code
				end
				const double = doubles[whole]
				if double then
					return size, double[1], double[2]
				elseif not leads[whole] then
					return BAD, if size == 1 or skips[whole] then math.min(size, 2) else 1
				elseif size == left then
					return SHORT
				end
				whole = whole * 256 + buffer.readu8(mem, at + size)
				size += 1
			end
		end,
		write = function(code, _, to, at)
			const found = encode[code]
			return if found then Codec.bytes(to, at, found) else nil
		end,
	}
end

const function marked(all: Tables.Table, base: Codec.Codec): Codec.Codec
	-- A letter is kept until what follows is known not to be a mark for it.
	return {
		plain = false,
		read = function(mem, at, left, state)
			const size, code = base.read(mem, at, left, state)
			if size < 0 or not code then
				return size, code
			end
			const held = state[1]
			const whole = if all.marks[held] then all.marks[held][code] else nil
			if whole then
				state[1] = if all.marks[whole] then whole else 0
				return size, if all.marks[whole] then nil else whole
			end
			if held ~= 0 then
				-- One that isn't kept in turn is read again once this one is out.
				state[1] = if all.holds[buffer.readu8(mem, at)] then code else 0
				return if state[1] ~= 0 then size else 0, held
			end
			state[1] = if all.holds[buffer.readu8(mem, at)] then code else 0
			return size, if state[1] ~= 0 then nil else code
		end,
		last = function(state)
			const held = state[1]
			state[1] = 0
			return if held ~= 0 then held else nil
		end,
		write = base.write,
	}
end

const function paired(all: Tables.Table, base: Codec.Codec): Codec.Codec
	const function close(state: Codec.State, to: buffer, at: number): number
		const held = state[1]
		state[1] = 0
		return if held ~= 0 then Codec.bytes(to, at, all.encode[held]) else at
	end
	return {
		plain = false,
		read = base.read,
		close = close,
		write = function(code, state, to, at)
			const held = state[1]
			const both = if held ~= 0 then all.pairs[held][code] else nil
			if both then
				state[1] = 0
				return Codec.bytes(to, at, both)
			end
			const found = all.encode[code]
			if not found then
				return nil
			end
			at = close(state, to, at)
			if all.waits[code] then
				state[1] = code
				return at
			end
			return Codec.bytes(to, at, found)
		end,
	}
end

const function shifted(all: Tables.Table): Codec.Codec
	-- Two bytes for each character between the bytes 14 and 15. The keys of these start with 14.
	const decode, encode = all.decode, all.encode
	return {
		plain = false,
		read = function(mem, at, left, state)
			const first = buffer.readu8(mem, at)
			if first == OUT or first == IN then
				state[1] = if first == OUT then 1 else 0
				return 1
			elseif state[1] == 0 then
				const code = decode[first]
				if code then
					return 1, code
				end
				return BAD, 1
			elseif left < 2 then
				return SHORT
			end
			const code = decode[(OUT * 256 + first) * 256 + buffer.readu8(mem, at + 1)]
			if code then
				return 2, code
			end
			return BAD, 2
		end,
		write = function(code, state, to, at)
			const found = encode[code]
			if not found then
				return nil
			end
			const double = if found >= OUT * 0x10000 then 1 else 0
			if double ~= state[1] then
				buffer.writeu8(to, at, if double == 1 then OUT else IN)
				state[1] = double
				at += 1
			end
			if double == 0 then
				buffer.writeu8(to, at, found)
				return at + 1
			end
			buffer.writeu8(to, at, found // 256 % 256)
			buffer.writeu8(to, at + 1, found % 256)
			return at + 2
		end,
		close = function(state, to, at)
			if state[1] == 0 then
				return at
			end
			state[1] = 0
			buffer.writeu8(to, at, IN)
			return at + 1
		end,
	}
end

export function new(all: Tables.Table): Codec.Codec
	if all.kind == 1 then
		return shifted(all)
	end
	const base = simple(all)
	if #all.far > 0 then
		return far(all)(base)
	elseif next(all.marks) then
		return marked(all, base)
	elseif next(all.pairs) then
		return paired(all, base)
	end
	return base
end
