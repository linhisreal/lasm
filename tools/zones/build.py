import collections
import os
import pathlib
import struct
import subprocess
import tempfile

SOURCE = "/usr/share/zoneinfo/tzdata.zi"
OUT = pathlib.Path(__file__).parents[2] / "runtime/src/system/data/Zones.luau"
DIGITS = [chr(c) for c in range(33, 127) if chr(c) not in '"\\`{']
assert len(DIGITS) == 90


def number(n):
    out = ""
    while n >= 45:
        out += DIGITS[45 + n % 45]
        n //= 45
    return out + DIGITS[n]


def signed(n):
    return number(2 * n if n >= 0 else -2 * n - 1)


def parse(data):
    header = data[:44]
    counts = struct.unpack(">6I", header[20:])
    assert counts == (0, 0, 0, 0, 1, 1), counts
    second = data[51:]
    _, _, leaps, times, types, letters = struct.unpack(">6I", second[20:44])
    assert second[:44] == b"TZif" + second[4:5] + bytes(15) + struct.pack(
        ">6I", 0, 0, leaps, times, types, letters
    )
    assert leaps == 0 and header[4:5] == second[4:5]
    at = 44
    changes = struct.unpack(f">{times}q", second[at : at + 8 * times])
    at += 8 * times
    kinds = second[at : at + times]
    at += times
    offsets = [struct.unpack(">iBB", second[at + 6 * i : at + 6 * i + 6]) for i in range(types)]
    at += 6 * types
    names = second[at : at + letters]
    rule = second[at + letters :]
    assert rule[:1] == b"\n" and rule[-1:] == b"\n"
    return second[4] - 48, changes, kinds, offsets, names, rule[1:-1].decode()


with tempfile.TemporaryDirectory() as folder:
    subprocess.run(["zic", "-b", "slim", "-d", folder, SOURCE], check=True)
    files = {}
    for root, _, found in os.walk(folder):
        for name in found:
            path = pathlib.Path(root, name)
            files[str(path.relative_to(folder))] = path.read_bytes()

groups = collections.defaultdict(list)
for name in sorted(files):
    groups[files[name]].append(name)
parsed = {data: parse(data) for data in groups}
steps = collections.Counter()
for _, changes, *_ in parsed.values():
    steps.update(b - a for a, b in zip((0, *changes), changes))
order = [step for step, _ in sorted(steps.items(), key=lambda s: (-s[1], s[0]))]
places = {step: i for i, step in enumerate(order)}

lines = [
    "--!strict",
    "return {",
    "\tsteps = \"" + "".join(map(signed, order)) + "\",",
    f"\tcount = {len(order)},",
    "\tzones = {",
]
for data, names in sorted(groups.items(), key=lambda g: g[1]):
    form, changes, kinds, offsets, letters, rule = parsed[data]
    packed = number(form) + number(len(changes)) + number(len(offsets))
    for offset, summer, name in offsets:
        packed += signed(offset) + number(2 * name + summer)
    for a, b, kind in zip((0, *changes), changes, kinds):
        packed += number(places[b - a]) + number(kind)
    letters = letters[:-1].decode().replace("\0", " ")
    lines.append(f'\t\t["{" ".join(names)}"] = "{packed} {letters}|{rule}",')
lines += ["\t} :: { [string]: string },", "}", ""]
OUT.write_text("\n".join(lines))
text = pathlib.Path(SOURCE).read_text()
assert "]]" not in text
OUT.with_name("ZoneSource.luau").write_text("--!strict\nreturn [[\n" + text + "]]\n")
print(len(files), "names,", len(groups), "zones,", OUT.stat().st_size, "bytes")
