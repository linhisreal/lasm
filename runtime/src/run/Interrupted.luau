--!strict
const Hart = require("./Hart")
const UnseenTypes = require("@lasm/arm/UnseenTypes")

-- What a thread was doing when a signal's handler began, for a process made in the handler.
export type Kept = {
	regs: { [number]: number },
	pc: number,
	copy: UnseenTypes.Copy?,
	lengths: { normal: number, streaming: number }?,
	-- What the units outside the registers hold.
	extended: any,
	vector: any,
}

export function keep(hart: Hart.Hart): Kept
	const unseen, lengths, rt = hart.unseen, hart.lengths, hart.rt
	const units = rt.Vector
	const vector = if units then units.keep :: (() -> any)? else nil
	return {
		regs = table.clone(hart.regs),
		pc = if unseen then unseen.exact() or hart.loop.pc() else hart.loop.pc(),
		copy = if unseen then unseen.state().copy else nil,
		lengths = if lengths then
				{ normal = lengths.normal, streaming = lengths.streaming }
			else
				nil,
		extended = if rt.Extended then rt.Extended.keep() else nil,
		vector = if vector then vector() else nil,
	}
end

export function take(hart: Hart.Hart, kept: Kept)
	const unseen, lengths, rt = hart.unseen, hart.lengths, hart.rt
	for slot, value in kept.regs do
		hart.regs[slot] = value
	end
	if lengths and kept.lengths then
		lengths.normal, lengths.streaming = kept.lengths.normal, kept.lengths.streaming
	end
	if kept.extended then
		rt.Extended.take(kept.extended)
	end
	if kept.vector then
		rt.Vector.take(kept.vector)
	end
	if unseen then
		unseen.halt()
		unseen.resume(kept.copy)
	end
	const load = rt.load :: (() -> ())?
	if load then
		load()
	end
	hart.loop.move(kept.pc, 0)
end
