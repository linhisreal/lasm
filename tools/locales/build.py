"""Writes the locales of runtime/src from this machine's glibc (needs localedef and its sources).

LocaleTimes.luau and LocaleText.luau hold the text of every UTF-8 locale in the SUPPORTED list,
without the wide copies and LC_IDENTIFICATION. Collations*.luau hold the order of characters: one
table, and for each locale that sorts another way what it changes. Compiling all locales takes ten
minutes; give a folder to keep them in, or to use them from.
"""
import collections
import concurrent.futures
import hashlib
import itertools
import os
import pathlib
import struct
import subprocess
import sys
import tempfile

RUNTIME = pathlib.Path(__file__).parents[2] / "runtime/src"
SOURCES = pathlib.Path("/usr/share/i18n")
DIGITS = [chr(c) for c in range(33, 127) if chr(c) not in '"\\`{']
assert len(DIGITS) == 90
HEADER = "--!strict\n-- {} of glibc {}, made by tools/locales/build.py. Its authors claim no copyright.\n"

# What each category keeps, by item: strings, single bytes and words.
TEXT = {
    "LC_NUMERIC": "sss",
    "LC_MONETARY": "sssssssbbbbbbbbsbbbbbb",
    "LC_MESSAGES": "ssss",
    "LC_PAPER": "ww",
    "LC_NAME": "ssssss",
    "LC_ADDRESS": "ssssss" + "w" + "sssss",
    "LC_TELEPHONE": "ssss",
    "LC_MEASUREMENT": "b",
    # The digits of a locale, as one list.
    "LC_CTYPE": "l",
}
# Names, formats and eras, then the first days of weeks, then the names of months on their own.
TIMES = [*range(50), 103, 104, 105, 106, 108, *range(111, 123), *range(135, 147)]
SPLIT, INNER = "<", ">"


def number(n):
    out = ""
    while n >= 45:
        out += DIGITS[45 + n % 45]
        n //= 45
    return out + DIGITS[n]


def signed(n):
    return number(2 * n if n >= 0 else -2 * n - 1)


def items(path):
    data = path.read_bytes()
    count = struct.unpack_from("<I", data, 4)[0]
    starts = [*struct.unpack_from(f"<{count}I", data, 8), len(data)]
    return [data[a:b] for a, b in zip(starts, starts[1:])]


def digits(path):
    return INNER.join(d.rstrip(b"\0").decode() for d in items(path)[41:51])


def text(data, kind):
    if kind == "b":
        return str(data[0])
    if kind == "w":
        return str(struct.unpack_from("<I", data)[0])
    out = data.rstrip(b"\0").decode()
    assert SPLIT not in out and INNER not in out, out
    # Eras and digits are lists of strings.
    return out.replace("\0", INNER)


def quoted(line):
    out = line.replace("\\", "\\\\").replace('"', '\\"')
    return '"' + "".join(c if c >= " " else f"\\{ord(c):03}" for c in out) + '"'


def times(data):
    out = [text(data[i], "b" if 102 < i < 107 else "s") for i in TIMES]
    # A name on its own is mostly the usual one.
    for own, usual in ((55, 26), (67, 14)):
        for i in range(12):
            if out[own + i] == out[usual + i]:
                out[own + i] = "="
    return SPLIT.join(out)


def name_of(line):
    name, _, modifier = line.partition("@")
    name = name.replace(".UTF-8", ".utf8")
    return name + ("@" + modifier if modifier else "")


def compiled(folder, name):
    language, _, modifier = name.partition("@")
    source = language.split(".")[0] + ("@" + modifier if modifier else "")
    out = folder / name
    if not out.exists():
        made = folder / (name + ".part")
        command = ["localedef", "-i", source, "-f", "UTF-8", "--no-archive", f"{made}/"]
        made.mkdir(exist_ok=True)
        subprocess.run(command, stderr=subprocess.DEVNULL)
        made.rename(out)


# What a character without an entry sorts as.
UNKNOWN = 0x110000


class Order:
    """The LC_COLLATE file of a locale: the weights of each character and sequence."""

    def __init__(self, path):
        parts = items(path)
        self.levels = struct.unpack_from("<I", parts[0])[0]
        self.entries = {}
        if not self.levels:
            return
        rules = parts[1].ljust(2 * self.levels, b"\0")
        self.rules = [rules[i : i + self.levels] for i in range(0, 2 * self.levels, self.levels)]
        self.raw = parts[9]
        words = [struct.unpack(f"<{len(p) // 4}i", p[: len(p) // 4 * 4]) for p in parts[9:13]]
        self.table, self.weights, self.extra, self.indirect = words
        for c in range(0x110000):
            at = self.look(c)
            if at > 0:
                self.entries[(c,)] = self.weight(at)
            elif at < 0:
                self.sequences(c, -at)
        self.entries[(UNKNOWN,)] = self.weight(0)
        self.rank()

    def rank(self):
        """Weights become their places among those the level has, from 1."""
        ranks = []
        for level in range(self.levels):
            used = {w for _, ws in self.entries.values() for w in ws[level]}
            ranks.append({w: i + 1 for i, w in enumerate(sorted(used))})
        for key, (rule, weights) in self.entries.items():
            self.entries[key] = rule, tuple(
                tuple(ranks[i][w] for w in ws) for i, ws in enumerate(weights)
            )

    def look(self, c):
        shift, bound, shift2, mask2, mask3 = self.table[:5]
        first = self.table[5 + (c >> shift)] if c >> shift < bound else 0
        if first:
            second = struct.unpack_from("<i", self.raw, first + 4 * (c >> shift2 & mask2))[0]
            if second:
                return struct.unpack_from("<i", self.raw, second + 4 * (c & mask3))[0]
        return 0

    def sequences(self, c, at):
        found = []
        while True:
            index, count = self.extra[at : at + 2]
            at += 2
            after = self.extra[at : at + count]
            at += count
            if index < 0:
                last = self.extra[at : at + count]
                at += count
                assert after[:-1] == last[:-1]
                for end in range(after[-1], last[-1] + 1):
                    place = self.indirect[-index + end - after[-1]]
                    if place:
                        found.append(((c, *after[:-1], end), self.weight(place)))
            else:
                found.append(((c, *after), self.weight(index)))
                if not count:
                    break
        lengths = [len(key) for key, _ in found]
        # The longest match wins.
        assert lengths == sorted(lengths, reverse=True) and len(dict(found)) == len(found)
        self.entries.update(found)

    def weight(self, index):
        at, out = index & 0xFFFFFF, []
        for _ in range(self.levels):
            count = self.weights[at]
            out.append(tuple(self.weights[at + 1 : at + 1 + count]))
            at += 1 + count
        return index >> 24 & 127, tuple(out)


def in_step(pairs):
    """The (new, old, uses) with both going up that have the most uses, as new -> old."""
    size = max((old for _, old, _ in pairs), default=0) + 1
    # best[i] is the most uses of a run that ends in a stretch of old weights that i covers.
    best, before = [(0, -1)] * (size + 1), []
    for i, (_, old, uses) in enumerate(pairs):
        at, top = old, (0, -1)
        while at:
            top = max(top, best[at])
            at &= at - 1
        before.append(top[1])
        at = old + 1
        while at <= size:
            best[at] = max(best[at], (top[0] + uses, i))
            at += at & -at
    at, top = size, (0, -1)
    while at:
        top = max(top, best[at])
        at &= at - 1
    kept, i = {}, top[1]
    while i >= 0:
        kept[pairs[i][0]] = pairs[i][1]
        i = before[i]
    return kept


def places(base, order):
    """For each level, the weights as those of `base`, or how many after one, in steps of 1 / STEP."""
    out = []
    for level in range(order.levels):
        votes = {}
        for key, (_, weights) in order.entries.items():
            other = base.entries.get(key)
            if other and len(other[1][level]) == len(weights[level]):
                for old, new in zip(other[1][level], weights[level]):
                    votes.setdefault(new, collections.Counter())[old] += 1
        pairs = [(new, *count.most_common(1)[0]) for new, count in sorted(votes.items())]
        kept = in_step(pairs)
        place, last, more = {}, 0, 0
        for new in sorted({w for _, ws in order.entries.values() for w in ws[level]}):
            last, more = (kept[new], 0) if new in kept else (last, more + 1)
            assert more < STEP
            place[new] = last * STEP + more
        out.append(place)
    return out


def line_of(base, order):
    """What `order` changes in `base`: the entries it lacks, runs of characters and other entries."""
    place, left = places(base, order), {}
    for key, (rule, weights) in order.entries.items():
        new = rule, tuple(tuple(place[i][w] for w in ws) for i, ws in enumerate(weights))
        old = base.entries.get(key)
        if not old or (old[0], tuple(tuple(w * STEP for w in ws) for ws in old[1])) != new:
            left[key] = new
    out = number(order.levels) + "".join(number(r) for rules in order.rules for r in rules)
    gone = sorted(base.entries.keys() - order.entries.keys())
    out += fold(packed({key: (0, NONE) for key in gone}, {})[1])
    # Characters that only have a weight on level 1, each the next after the one before it.
    plain = sorted(
        (weights[0][0], key[0], rule)
        for key, (rule, weights) in left.items()
        if len(key) == 1 and len(weights[0]) == 1 and not any(weights[1:])
    )
    runs = []
    for weight, c, rule in plain:
        if runs and runs[-1][0] == rule and runs[-1][1] + len(runs[-1][2]) == weight:
            runs[-1][2].append(c)
        else:
            runs.append((rule, weight, [c]))
    # Characters in code order are shorter as entries that repeat.
    runs = [run for run in runs if len(run[2]) > 3 * (1 + in_order(run[2]))]
    out += number(len(runs))
    before = 0
    for rule, weight, found in runs:
        out += number(rule) + number(weight) + number(len(found))
        for c in found:
            out += signed(c - before)
            before = c
            del left[(c,)]
    return out + table(*packed(left, base.entries))


def in_order(found):
    return sum(b == a + 1 for a, b in zip(found, found[1:]))


NONE = ((), (), (), ())
STEP = 131072


def packed(entries, base):
    """Entries in order, their weights from those the base has there or else the ones before."""
    shapes, tokens = {}, []
    before, last = 0, [0, 0, 0, 0]
    for key in sorted(entries, key=lambda key: (len(key), key)):
        rule, weights = entries[key]
        # Levels 2 and 3 have few different values.
        shape = tuple(len(ws) if level in (0, 3) else ws for level, ws in enumerate(weights))
        shape = rule, *shape, *(0, (), (), 0)[len(shape) :]
        out = number(shapes.setdefault(shape, len(shapes)))
        out += number(len(key) - 1) + "".join(number(c) for c in key[:-1]) + signed(key[-1] - before)
        before = key[-1]
        old = base.get(key, (0, NONE))[1]
        for level in (0, 3):
            for i, w in enumerate(weights[level]) if level < len(weights) else ():
                same = len(old[level]) == len(weights[level])
                out += signed(w - (old[level][i] * STEP if same else last[level]))
                last[level] = w
        tokens.append(out)
    return shapes, tokens


def fold(tokens):
    """Equal tokens in a row are counted, and those used more than once are named by their place."""
    runs = [(token, len(list(same))) for token, same in itertools.groupby(tokens)]
    uses = collections.Counter(token for token, _ in runs)
    listed = [token for token, count in uses.most_common() if count > 1]
    place = {token: i + 1 for i, token in enumerate(listed)}
    out = number(len(listed)) + "".join(listed) + number(len(runs))
    for token, count in runs:
        out += number(2 * place.get(token, 0) + (count > 1)) + ("" if token in place else token)
        out += number(count) if count > 1 else ""
    return out


def table(shapes, tokens):
    names = ""
    for rule, first, second, third, fourth in shapes:
        names += number(rule) + number(first)
        for level in (second, third):
            names += number(len(level)) + "".join(number(w) for w in level)
        names += number(fourth)
    return number(len(shapes)) + names + fold(tokens)


def main(folder):
    names = [name_of(line.split()[0]) for line in open(SOURCES / "SUPPORTED") if line.split()[1:] == ["UTF-8"]]
    names = sorted(set(names) - {"C.utf8"})
    with concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        list(pool.map(lambda name: compiled(folder, name), names))
    version = subprocess.run(["ldd", "--version"], capture_output=True, text=True).stdout.split("\n")[0].split()[-1]
    kinds, distinct = {c: {} for c in (*TEXT, "LC_TIME")}, {}
    rows = {}
    for name in names:
        row = []
        for category, kind in TEXT.items():
            path = folder / name / category
            data = items(path / "SYS_LC_MESSAGES" if category == "LC_MESSAGES" else path)
            line = digits(path) if kind == "l" else SPLIT.join(text(data[i], k) for i, k in enumerate(kind))
            row.append(kinds[category].setdefault(line, len(kinds[category]) + 1))
        line = times(items(folder / name / "LC_TIME"))
        row.append(kinds["LC_TIME"].setdefault(line, len(kinds["LC_TIME"]) + 1))
        raw = (folder / name / "LC_COLLATE").read_bytes()
        distinct.setdefault(hashlib.sha256(raw).digest(), []).append(name)
        rows[name] = row
    orders = sorted(distinct.values(), key=lambda found: (-len(found), found))
    lines = []
    nothing = Order.__new__(Order)
    nothing.entries = {}
    for place, found in enumerate(orders):
        for name in found:
            rows[name].append(place + 1)
        order = Order(folder / found[0] / "LC_COLLATE")
        base = order if not place else base
        if order.levels == base.levels and place:
            line = number(1) + line_of(base, order)
        else:
            line = number(0) + (line_of(nothing, order) if order.levels else number(0))
        lines.append(line)
    def listed(key, found):
        return f"\t{key} = {{\n" + "".join(f"\t\t{quoted(line)},\n" for line in found) + "\t},\n"

    text_out = HEADER.format("The text of the locales", version) + "return {\n"
    text_out += "\tlocales = {\n"
    for name, row in rows.items():
        key = name if name.replace("_", "").isalnum() else f'["{name}"]'
        text_out += f'\t\t{key} = "{" ".join(map(str, row))}",\n'
    sizes = " ".join(str(len(line)) for line in lines)
    text_out += f'\t}},\n\torders = "{sizes}",\n' + "".join(listed(c, kinds[c]) for c in TEXT) + "}\n"
    (RUNTIME / "LocaleText.luau").write_text(text_out)
    (RUNTIME / "LocaleTimes.luau").write_text(
        HEADER.format("The dates of the locales", version) + listed("return", kinds["LC_TIME"]).replace("\treturn = {", "return {").replace("\n\t\t", "\n\t").replace("\n\t},", "\n}")
    )
    # Roblox takes scripts of up to 200,000 characters.
    whole = "".join(lines)
    chunks = [whole[at : at + 190000] for at in range(0, len(whole), 190000)]
    assert len(chunks) == 3
    title = HEADER.format("The order of characters in the locales", version)
    for letter, chunk in zip("ABC", chunks):
        (RUNTIME / f"Collations{letter}.luau").write_text(f"{title}return {quoted(chunk)}\n")


if len(sys.argv) > 1:
    main(pathlib.Path(sys.argv[1]).resolve())
else:
    with tempfile.TemporaryDirectory() as temporary:
        main(pathlib.Path(temporary))
