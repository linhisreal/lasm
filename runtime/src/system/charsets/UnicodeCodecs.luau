--!strict
const Codec = require("./Codec")

const BAD, SHORT = Codec.BAD, Codec.SHORT
const LAST = 0x10FFFF

const function surrogate(code: number): boolean
	return code >= 0xD800 and code < 0xE000
end

export const ascii: Codec.Codec = {
	plain = true,
	read = function(mem, at)
		const byte = buffer.readu8(mem, at)
		if byte < 128 then
			return 1, byte
		end
		return BAD, 1
	end,
	write = function(code, _, to, at)
		if code >= 128 then
			return nil
		end
		buffer.writeu8(to, at, code)
		return at + 1
	end,
}

const function skipped(mem: buffer, at: number, left: number): number
	local size = 1
	while size < math.min(left, 4) and buffer.readu8(mem, at + size) // 64 == 2 do
		size += 1
	end
	return size
end

export const utf8: Codec.Codec = {
	plain = true,
	read = function(mem, at, left)
		const first = buffer.readu8(mem, at)
		if first < 128 then
			return 1, first
		end
		const more = if first < 0xC2 or first > 0xF4 then
				0
			elseif first < 0xE0 then
				1
			elseif first < 0xF0 then
				2
			else
				3
		if more == 0 then
			return BAD, skipped(mem, at, left)
		end
		local code = first % 2 ^ (6 - more)
		for i = 1, more do
			if i >= left then
				return SHORT
			end
			const byte = buffer.readu8(mem, at + i)
			code = code * 64 + byte % 64
			if
				byte // 64 ~= 2
				or i == 1
				and more > 1
				and (
					code < (if more == 2 then 32 else 16)
					or surrogate(code * 64) and more == 2
					or code > 0x10F and more == 3
				)
			then
				return BAD, skipped(mem, at, left)
			end
		end
		return more + 1, code
	end,
	write = function(code, _, to, at)
		if code < 0x80 then
			buffer.writeu8(to, at, code)
			return at + 1
		elseif code < 0x800 then
			buffer.writeu8(to, at, 0xC0 + code // 64)
			buffer.writeu8(to, at + 1, 0x80 + code % 64)
			return at + 2
		elseif code < 0x10000 then
			if surrogate(code) then
				return nil
			end
			buffer.writeu8(to, at, 0xE0 + code // 4096)
			buffer.writeu8(to, at + 1, 0x80 + code // 64 % 64)
			buffer.writeu8(to, at + 2, 0x80 + code % 64)
			return at + 3
		elseif code > LAST then
			return nil
		end
		buffer.writeu8(to, at, 0xF0 + code // 0x40000)
		buffer.writeu8(to, at + 1, 0x80 + code // 4096 % 64)
		buffer.writeu8(to, at + 2, 0x80 + code // 64 % 64)
		buffer.writeu8(to, at + 3, 0x80 + code % 64)
		return at + 4
	end,
}

const function swap2(n: number): number
	return n % 256 * 256 + n // 256
end

export function utf16(big: boolean, pairs: boolean): Codec.Codec
	const function unit(mem: buffer, at: number): number
		const n = buffer.readu16(mem, at)
		return if big then swap2(n) else n
	end
	const function put(to: buffer, at: number, n: number)
		buffer.writeu16(to, at, if big then swap2(n) else n)
	end
	return {
		plain = false,
		read = function(mem, at, left)
			if left < 2 then
				return SHORT
			end
			const code = unit(mem, at)
			if not surrogate(code) then
				return 2, code
			elseif not pairs or code >= 0xDC00 then
				return BAD, 2
			elseif left < 4 then
				return SHORT
			end
			const low = unit(mem, at + 2)
			if low // 1024 ~= 0x37 then
				return BAD, 2
			end
			return 4, 0x10000 + (code - 0xD800) * 1024 + low - 0xDC00
		end,
		write = function(code, _, to, at)
			if surrogate(code) or code > (if pairs then LAST else 0xFFFF) then
				return nil
			elseif code < 0x10000 then
				put(to, at, code)
				return at + 2
			end
			put(to, at, 0xD800 + (code - 0x10000) // 1024)
			put(to, at + 2, 0xDC00 + code % 1024)
			return at + 4
		end,
	}
end

export function utf32(big: boolean, any: boolean, own: boolean?): Codec.Codec
	const function wrong(code: number): boolean
		-- UCS-4 has every number of 31 bits.
		return if any then code >= 0x80000000 else code > LAST or surrogate(code)
	end
	return {
		plain = false,
		read = function(mem, at, left)
			if left < 4 then
				return SHORT
			end
			const n = buffer.readu32(mem, at)
			const code = if big then bit32.byteswap(n) else n
			if wrong(code) and not own then
				return BAD, 4
			end
			return 4, code
		end,
		write = function(code, _, to, at)
			if wrong(code) then
				return nil
			end
			buffer.writeu32(to, at, if big then bit32.byteswap(code) else code)
			return at + 4
		end,
	}
end
