import collections
import concurrent.futures
import ctypes
import pathlib
import re
import struct
import subprocess
import sys
import tempfile

# Reads what glibc's own iconv does, from a machine that has all of its modules.
OUT = pathlib.Path(__file__).parents[2] / "runtime/src/system/data"
MODULES = pathlib.Path("/usr/lib/x86_64-linux-gnu/gconv")
DIGITS = [chr(c) for c in range(33, 127) if chr(c) not in '"\\`{']
UNICODE = ("UTF-16", "UTF-32", "UNICODE")
# TSCII writes Tamil in the order it is seen, which no table can say.
LEFT_OUT = {"TSCII"}
SPECIAL = {
    "ISO-2022-JP": 2, "ISO-2022-JP-2": 3, "ISO-2022-JP-3": 4, "ISO-2022-KR": 5, "ISO-2022-CN": 6,
    "ISO-2022-CN-EXT": 7, "UTF-7": 8, "UTF-7-IMAP": 9,
}
SHIFTS = {"IBM930", "IBM933", "IBM935", "IBM937", "IBM939", "IBM1364", "IBM1371", "IBM1388", "IBM1390", "IBM1399"}
# The large ones first, each with those it has the most in common with.
LARGE = {
    "EUC-JP": [], "SJIS": ["EUC-JP"], "CP932": ["SJIS"], "IBM932": ["CP932"], "IBM943": ["CP932"],
    "EUC-JP-MS": ["EUC-JP", "CP932"], "EUC-JISX0213": ["EUC-JP"], "Shift_JISX0213": ["EUC-JISX0213"],
    "EUC-KR": [], "UHC": ["EUC-KR"], "JOHAB": ["EUC-KR"], "EUC-CN": [], "ISO-IR-165": ["EUC-CN"],
    "GBK": ["EUC-CN"], "GB18030": ["GBK"], "BIG5": [], "BIG5HKSCS": ["BIG5"], "EUC-TW": ["BIG5"],
    "IBM930": ["EUC-JP"], "IBM939": ["IBM930"], "IBM1390": ["IBM930"], "IBM1399": ["IBM1390"],
    "IBM933": ["EUC-KR"], "IBM1364": ["IBM933", "UHC"], "IBM935": ["EUC-CN"], "IBM1388": ["IBM935", "GBK"],
    "IBM937": ["BIG5"], "IBM1371": ["IBM937"],
}
NEEDS = {
    "ISO-2022-JP": ["EUC-JP"], "ISO-2022-JP-2": ["EUC-JP", "EUC-CN", "EUC-KR", "ISO-8859-7"],
    "ISO-2022-JP-3": ["EUC-JP", "EUC-JISX0213"], "ISO-2022-KR": ["EUC-KR"], "ISO-2022-CN": ["EUC-CN", "EUC-TW"],
    "ISO-2022-CN-EXT": ["EUC-CN", "EUC-TW", "ISO-IR-165"], "UTF-7": [], "UTF-7-IMAP": [],
}
BAD, SHORT = 84, 22
SCRIPT = 190000

libc = ctypes.CDLL("libc.so.6", use_errno=True)
libc.iconv_open.restype = ctypes.c_void_p
libc.iconv.argtypes = [ctypes.c_void_p] * 5
libc.iconv.restype = ctypes.c_long
given, taken = ctypes.create_string_buffer(64), ctypes.create_string_buffer(64)


def opened(to, start):
    cd = libc.iconv_open(to.encode(), start.encode())
    if cd in (None, 2**64 - 1):
        sys.exit(f"glibc can't go from {start} to {to}")
    return cd


def one(cd, data):
    # The error, what came out, and what came out only at the end.
    libc.iconv(cd, None, None, None, None)
    ctypes.memmove(given, data, len(data))
    at, to = ctypes.c_void_p(ctypes.addressof(given)), ctypes.c_void_p(ctypes.addressof(taken))
    left, room = ctypes.c_size_t(len(data)), ctypes.c_size_t(64)
    done = libc.iconv(cd, *map(ctypes.byref, (at, left, to, room)))
    error = ctypes.get_errno() if done < 0 else 0
    body = 64 - room.value
    libc.iconv(cd, None, None, ctypes.byref(to), ctypes.byref(room))
    return error, taken.raw[:body], taken.raw[body : 64 - room.value]


def codes(data):
    return struct.unpack(f"<{len(data) // 4}I", data)


def runs(numbers):
    out = []
    for n in sorted(numbers):
        if out and out[-1][0] + out[-1][1] == n:
            out[-1][1] += 1
        else:
            out.append([n, 1])
    return out


def linear(key):
    a, b, c, d = key
    return (((a - 0x81) * 10 + b - 0x30) * 126 + c - 0x81) * 10 + d - 0x30


def probe(name):
    found = {"decode": {}, "encode": {}, "far": [], "leads": set(), "skips": [], "marks": [], "holds": [], "waits": []}
    if name in SPECIAL:
        return name, found
    mark, start, codec = b"", b"", name
    if name == "ISO-IR-165":
        codec, start = "ISO-2022-CN-EXT", b"\x1b$)E\x0e"
        found["leads"] = set(range(0x21, 0x7F))
    cd = opened("UCS-4LE", codec)
    skipping = opened("UCS-4LE//IGNORE", codec)
    decode = found["decode"]

    def look(before, last):
        for byte in range(256):
            data = before + bytes([byte])
            error, body, tail = one(cd, start + mark + data)
            if not error and body + tail:
                decode[mark + data] = codes(body + tail)
                if tail and not body:
                    found["holds"].append(byte)
            elif error == SHORT and len(data) < last:
                if len(data) == 1 and not mark:
                    found["leads"].add(byte)
                look(data, last)

    if start:
        look(b"", 2)
        return name, found
    look(b"", 2 if name == "GB18030" else 4)
    if name in SHIFTS:
        mark = b"\x0e"
        look(b"", 2)
    if not mark:
        for lead in found["leads"]:
            for byte in range(256):
                data = bytes([lead, byte])
                if one(cd, data)[0] == BAD:
                    # One byte was skipped if the second still counts, alone or before another.
                    rest = next((pair[1:] for pair in decode if len(pair) == 2 and pair[0] == byte), b"")
                    alone = decode.get(data[1:] + rest)
                    if alone and codes(b"".join(one(skipping, data + rest)[1:])) != alone:
                        found["skips"].append(lead << 8 | byte)
    back = opened(codec, "UCS-4LE")
    wide = len(decode) > 300
    for code in [*range(0xD800), *range(0xE000, 0x110000 if name == "GB18030" else 0x30000 if wide else 0x10000)]:
        error, body, tail = one(back, code.to_bytes(4, "little"))
        if error:
            continue
        found["encode"][code] = body + tail
        if tail and not body and not mark:
            found["waits"].append(code)
    if name == "GB18030":
        four = sorted((linear(key), code) for code, key in found["encode"].items() if len(key) == 4)
        for at, code in four:
            last = found["far"][-1] if found["far"] else None
            if last and at - last[0] == last[2] and code - last[1] == last[2]:
                last[2] += 1
            else:
                found["far"].append([at, code, 1])
        found["encode"] = {code: key for code, key in found["encode"].items() if len(key) < 4}
    if found["holds"]:
        bases = {data for data, out in decode.items()}
        marks = [data for data, out in decode.items() if 0x300 <= out[0] < 0x370 or 0x591 <= out[0] < 0x5C8]
        seen = {data: out[0] for data, out in decode.items()}
        while bases:
            more = {}
            for base in bases:
                for after in marks:
                    out = codes(b"".join(one(cd, base + after)[1:]))
                    if len(out) == 1:
                        found["marks"].append((seen[base], seen[after], out[0]))
                        more[base + after] = out[0]
            seen.update(more)
            bases = set(more)
        found["marks"] = sorted(set(found["marks"]))
    return name, found


def number(n):
    out = ""
    while n >= 45:
        out += DIGITS[45 + n % 45]
        n //= 45
    return out + DIGITS[n]


def signed(n):
    return number(2 * n if n >= 0 else -2 * n - 1)


# How a stretch of a table is told: absent, counting up, as earlier, or one after another.
GAP, UP, AGAIN, EACH = range(4)


def tokens(history, values):
    places = collections.defaultdict(list)
    for i in range(len(history) - 2):
        places[tuple(history[i : i + 3])].append(i)
    out, single, before = [], [], 0
    whole = history + values
    at, end = len(history), len(whole)

    def flush():
        if single:
            out.append(number(4 * len(single) + EACH) + "".join(single))
            single.clear()

    while at < end:
        size = 1
        if not whole[at]:
            while at + size < end and not whole[at + size]:
                size += 1
            best = size, number(4 * size + GAP)
        else:
            while at + size < end and whole[at + size] == whole[at + size - 1] + 1:
                size += 1
            best = size, number(4 * size + UP) + signed(whole[at] - before)
            for place in places.get(tuple(whole[at : at + 3]), [])[-60:]:
                size = 0
                while at + size < end and place + size < at and whole[at + size] == whole[place + size]:
                    size += 1
                told = number(4 * size + AGAIN) + number(at - place)
                if len(told) * best[0] < len(best[1]) * size:
                    best = size, told
        size, told = best
        if size == 1 and whole[at]:
            single.append(signed(whole[at] - before))
        else:
            flush()
            out.append(told)
        for i in range(at, at + size):
            if i >= 2:
                places[tuple(whole[i - 2 : i + 1])].append(i - 2)
        at += size
        before = whole[at - 1] or before
    flush()
    return "".join(out)


def grouped(found):
    # The parts of a table: a prefix, then one byte or two.
    singles, pairs = {}, collections.defaultdict(dict)
    for data, out in found["decode"].items():
        if len(data) == 1:
            singles[data[0]] = out[0]
        else:
            pairs[data[:-2]][data[-2], data[-1]] = out[0] if len(out) == 1 else 0
    parts = []
    if singles:
        low, high = min(singles), max(singles)
        parts.append((b"", 0, 0, low, high, [singles.get(i, 0) for i in range(low, high + 1)]))
    for prefix, table in sorted(pairs.items()):
        firsts, seconds = {a for a, _ in table}, {b for _, b in table}
        a, b, c, d = min(firsts), max(firsts), min(seconds), max(seconds)
        parts.append((prefix, a, b, c, d, [table.get((i, j), 0) for i in range(a, b + 1) for j in range(c, d + 1)]))
    return parts


def whole(data):
    return int.from_bytes(data, "big")


def row(name, found, parents, ids, flat):
    out = [number(1 if name in SHIFTS else SPECIAL.get(name, 0)), number(len(parents)), *(number(ids[p]) for p in parents)]
    history = [code for parent in parents for code in flat[parent]]
    parts = grouped(found)
    out.append(number(len(parts)))
    flat[name] = []
    for prefix, a, b, c, d, values in parts:
        out += [number(n) for n in (len(prefix), whole(prefix), a, b, c, d)]
        out.append(tokens(history, values))
        history = history + values
        flat[name] += values
    doubles = sorted((whole(data), out) for data, out in found["decode"].items() if len(out) == 2)
    out.append(number(len(doubles)))
    for key, (a, b) in doubles:
        out += [number(key), number(a), number(b)]
    # What a character is written as when that isn't the first thing read as it.
    first = {}
    for data in sorted(found["decode"], key=lambda data: (len(data), data)):
        code = found["decode"][data]
        if len(code) == 1:
            first.setdefault(code[0], data)
    if name in SHIFTS:
        first = {code: data + b"\x0f" if data[0] == 0x0E and len(data) == 3 else data for code, data in first.items()}
    others = []
    if name not in SPECIAL and name != "ISO-IR-165":
        for code in sorted({*first, *found["encode"]}):
            data = found["encode"].get(code, b"")
            if data == first.get(code, b""):
                continue
            if name in SHIFTS and len(data) == 4:
                assert data[0] == 14 and data[3] == 15
                data = data[:3]
            others.append((code, whole(data)))
    groups = []
    for code, key in others:
        last = groups[-1] if groups else None
        if last and code - last[0] == last[2] and key - last[1] == last[2]:
            last[2] += 1
        else:
            groups.append([code, key, 1])
    before = 0
    out.append(number(len(groups)))
    for code, key, count in groups:
        out += [number(code - before), number(key), number(count)]
        before = code
    out.append(number(len(found["marks"])))
    for triple in found["marks"]:
        out += map(number, triple)
    leads = found["leads"] - {data[0] for data in found["decode"] if len(data) > 1}
    for numbers in found["holds"], found["waits"], leads, found["skips"]:
        ranges, before = runs(numbers), 0
        out.append(number(len(ranges)))
        for start, count in ranges:
            out += [number(start - before), number(count)]
            before = start + count
    out.append(number(len(found["far"])))
    at = 0
    for start, code, count in found["far"]:
        out += [number(start - at), number(code), number(count)]
        at = start + count
    return "".join(out)


def listed():
    text = "\n".join(p.read_text() for p in [MODULES / "gconv-modules", *sorted((MODULES / "gconv-modules.d").glob("*.conf"))])
    names = re.findall(r"^module\s+([^\s(]\S*)//\s+INTERNAL", text, re.M)
    aliases = dict(re.findall(r"^alias\s+(\S+)//\s+(\S+)//", text, re.M))
    others = collections.defaultdict(list)
    for alias in aliases:
        name = alias
        while name in aliases:
            name = aliases[name]
        others[name].append(alias)
    names = [n for n in dict.fromkeys(names) if not n.startswith(UNICODE) and n not in LEFT_OUT]
    return names, others


# What `langinfo.h` calls _NL_CTYPE_TRANSLIT_TAB_SIZE and the like.
SIZE, FROM, FROM_TEXT, TO, TO_TEXT, MISSING_SIZE, MISSING, IGNORED = range(61, 69)


def letters(data):
    count = struct.unpack_from("<I", data, 4)[0]
    starts = [*struct.unpack_from(f"<{count}I", data, 8), len(data)]
    words = {i: codes(data[starts[i] : starts[i] + (starts[i + 1] - starts[i]) // 4 * 4]) for i in range(SIZE, IGNORED + 1)}
    assert not words[IGNORED][0]
    return spelled(words[SIZE][0], words[FROM], words[FROM_TEXT], words[TO], words[TO_TEXT], words[MISSING][: words[MISSING_SIZE][0]])


def spelled(size, starts, sources, places, targets, missing):
    def text(table, at):
        end = at
        while table[end]:
            end += 1
        return tuple(table[at:end])

    out = {}
    for i in range(size):
        source, at, choices = text(sources, starts[i]), places[i], []
        assert len(source) == 1
        # The first may be nothing at all.
        while not choices or at < len(targets) and targets[at]:
            choices.append(text(targets, at))
            at += len(choices[-1]) + 1
        out[source[0]] = tuple(choices)
    # What stands for anything else, which not every locale has.
    out[0] = (tuple(missing),) if missing else ()
    return out


PLAIN = r"""
#include <langinfo.h>
#include <stdio.h>
#define WORD(item) (unsigned)(unsigned long)nl_langinfo(item)
int main(void)
{
    unsigned size = WORD(_NL_CTYPE_TRANSLIT_TAB_SIZE);
    const unsigned *all[4] = { (void *)nl_langinfo(_NL_CTYPE_TRANSLIT_FROM_IDX), (void *)nl_langinfo(_NL_CTYPE_TRANSLIT_FROM_TBL),
                               (void *)nl_langinfo(_NL_CTYPE_TRANSLIT_TO_IDX), (void *)nl_langinfo(_NL_CTYPE_TRANSLIT_TO_TBL) };
    for (unsigned i = 0; i < size; i++) {
        printf("%u", all[1][all[0][i]]);
        const unsigned *to = all[3] + all[2][i];
        do {
            printf(" ;");
            for (; *to; to++)
                printf(" %u", *to);
        } while (*++to);
        puts("");
    }
    printf("0");
    for (unsigned i = 0; i < WORD(_NL_CTYPE_TRANSLIT_DEFAULT_MISSING_LEN); i++)
        printf(" ; %u", ((unsigned *)nl_langinfo(_NL_CTYPE_TRANSLIT_DEFAULT_MISSING))[i]);
}
"""


def plain(folder):
    (folder / "plain.c").write_text(PLAIN)
    subprocess.run(["gcc", "-w", "-D_GNU_SOURCE", "-o", folder / "plain", folder / "plain.c"], check=True)
    out = {}
    for line in subprocess.run([folder / "plain"], check=True, capture_output=True, text=True).stdout.splitlines():
        code, *choices = line.split(";")
        out[int(code)] = tuple(tuple(map(int, choice.split())) for choice in choices)
    return out


def changes(base, table):
    # How a locale's table differs from another: characters it lacks come with no choices.
    wanted = [(code, table.get(code, ())) for code in sorted({*base, *table}) if base.get(code) != table.get(code)]
    out, before = [number(len(wanted))], 0
    last = 0
    for code, choices in wanted:
        out += [number(code - before), number(len(choices))]
        before = code
        for choice in choices:
            out.append(number(len(choice)))
            for each in choice:
                out.append(signed(each - last))
                last = each
    return "".join(out)


def syllables(table):
    # Korean spells each syllable by its letters, which 68 numbers say.
    given = {code: choices for code, choices in table.items() if 0xAC00 <= code < 0xD7A4}
    if len(given) < 11172:
        assert not given
        return number(0)
    first = [given[0xAC00 + 588 * i][0][0] for i in range(19)]
    middle = [given[0xAC00 + 28 * i][0][1] for i in range(21)]
    last = [0] + [given[0xAC00 + i][0][2] for i in range(1, 28)]
    for code, choices in given.items():
        at = code - 0xAC00
        word = first[at // 588], middle[at // 28 % 21], last[at % 28]
        assert choices == (tuple(c for c in word if c),)
        del table[code]
    return number(1) + "".join(map(number, first + middle + last))


def spellings(folder):
    names = [line.split()[0] for line in open("/usr/share/i18n/SUPPORTED") if line.split()[1:] == ["UTF-8"]]
    names = sorted({*names, "C.UTF-8"})

    def compiled(name):
        language, _, modifier = name.partition("@")
        made = folder / name if name != "C.UTF-8" else pathlib.Path("/usr/lib/locale/C.utf8")
        if not (made / "LC_CTYPE").exists():
            made.mkdir(exist_ok=True)
            source = language.split(".")[0] + ("@" + modifier if modifier else "")
            subprocess.run(["localedef", "-i", source, "-f", "UTF-8", "--no-archive", f"{made}/"], stderr=subprocess.DEVNULL)
        return name.replace(".UTF-8", ".utf8"), letters((made / "LC_CTYPE").read_bytes())

    with concurrent.futures.ThreadPoolExecutor() as pool:
        found = dict(pool.map(compiled, names))
    kinds, users = {}, collections.defaultdict(list)
    for name, table in [("C", plain(folder)), *found.items()]:
        korean = syllables(table)
        users[kinds.setdefault((tuple(sorted(table.items())), korean), len(kinds))].append(name)
    tables, endings = [dict(key) for key, _ in kinds], [korean for _, korean in kinds]
    # The most common one is told whole, and each other after the one it is closest to.
    order = sorted(range(len(tables)), key=lambda i: -len(users[i]))
    lines, rows = [], []
    for place, i in enumerate(order):
        choices = [(changes(tables[order[j]], tables[i]), j + 1) for j in range(place)] or [(changes({}, tables[i]), 0)]
        text, parent = min(choices, key=lambda choice: len(choice[0]))
        lines.append(number(parent) + text + endings[i])
        rows.append(users[i])
    return lines, rows


def quoted(text):
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main(folder):
    names, others = listed()
    order = [*LARGE, *(n for n in names if n not in LARGE and n not in SPECIAL), *SPECIAL]
    with concurrent.futures.ProcessPoolExecutor() as pool:
        found = dict(pool.map(probe, order))
    ids = {name: i + 1 for i, name in enumerate(order)}
    flat, lines = {}, []
    singles = ["ISO-8859-1", "IBM037", "IBM437", "CP1252"]
    for name in order:
        parents = LARGE.get(name, NEEDS.get(name))
        if parents is None:
            choices = [row(name, found[name], [p] if p else [], ids, flat) for p in ("", *singles) if not p or p in flat and p != name]
            lines.append(min(choices, key=len))
        else:
            lines.append(row(name, found[name], parents, ids, flat))
    spelled_lines, users = spellings(folder)
    chunks = [[]]
    for line in lines:
        if sum(map(len, chunks[-1])) + len(line) > SCRIPT - 6 * len(lines):
            chunks.append([])
        chunks[-1].append(line)
    assert len(chunks) == 2, len(chunks)
    for letter, chunk in zip("AB", chunks):
        text = "".join(f"\t{quoted(line)},\n" for line in chunk)
        (OUT / f"Charsets{letter}.luau").write_text(f"--!strict\nreturn {{\n{text}}}\n")
    called = "".join(f"\t\t{quoted(' '.join([n, *others.get(n, [])]) if n != 'ISO-IR-165' else '')},\n" for n in order)
    spelt = "".join(f"\t\t{quoted(line)},\n" for line in spelled_lines)
    who = "".join(f"\t\t{quoted(' '.join(row))},\n" for row in users)
    (OUT / "CharsetNames.luau").write_text(
        f"--!strict\nreturn {{\n\tnames = {{\n{called}\t}},\n\tspellings = {{\n{spelt}\t}},\n\tlocales = {{\n{who}\t}},\n}}\n"
    )
    for name, line in zip(order, lines):
        if len(line) > 2500:
            print(name, len(line))
    print(sum(map(len, lines)), sum(map(len, spelled_lines)))


if __name__ == "__main__":
    if len(sys.argv) > 1:
        main(pathlib.Path(sys.argv[1]).resolve())
    else:
        with tempfile.TemporaryDirectory() as temporary:
            main(pathlib.Path(temporary))
