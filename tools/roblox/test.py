import concurrent.futures, json, os, pathlib, random, subprocess, sys, time, urllib.error, urllib.request

ROOT = pathlib.Path(__file__).parents[2]
WORK = ROOT / "build/roblox"
API = os.environ.get("ROBLOX_API", "https://apis.roblox.com") + "/cloud/v2/"
KEY = os.environ["ROBLOX_API_KEY"].strip()
UNIVERSE = f"universes/{os.environ['ROBLOX_UNIVERSE_ID']}"
PLACE = f"{UNIVERSE}/places/{os.environ['ROBLOX_PLACE_ID']}"
PART = 16_000_000
DIRS = {
    "riscv": ["", "riscv/c", "riscv/libc", "riscv/vector", "riscv/long"],
    "x86-64": ["x86_64", "x86_64/avx512", "x86_64/c", "x86_64/libc"],
    "aarch64": ["aarch64", "aarch64/c", "aarch64/libc", "aarch64/long"],
    "armv7": ["arm", "arm/c", "arm/libc"],
}
SCRIPT = (ROOT / "tools/roblox/tests.luau").read_text()


def compile(arch, folder, source):
    base = source.stem.split("-")[0] if folder.name in ("c", "libc") else source.stem
    name = f"{arch}-{folder.name}-{source.stem}"
    lines = source.read_text().split("\n", 2)
    flags = []
    if folder.name == "long":
        mark = "# vector-bits: "
        flags = ["--vector-bits", lines[1][len(mark):] if lines[1].startswith(mark) else "256"]
    made = WORK / "programs" / f"{name}.luau"
    command = [ROOT / "target/release/lasm", "build", source, "--arch", arch, "--quiet", "--no-comments"]
    subprocess.run([*command, "-o", made, *flags], check=True)
    out, typed = folder / f"{base}.out", ROOT / f"tests/programs/libc/{base}.in"
    return {
        "name": name,
        "path": made,
        "size": made.stat().st_size,
        "exit": int(lines[0][7:]) if lines[0].startswith("# exit:") else 0,
        "out": out.read_bytes() if out.exists() else b"",
        "stdin": typed.read_bytes() if typed.exists() else None,
    }


def quoted(data):
    return '"' + "".join(chr(b) if 32 <= b < 127 and b not in b'"\\' else f"\\{b:03}" for b in data) + '"'


def model(number, tests):
    folder = WORK / f"part{number}"
    folder.mkdir(exist_ok=True)
    rows = []
    for test in tests:
        stdin = "nil" if test["stdin"] is None else quoted(test["stdin"])
        rows.append(f'\t{{ name = "{test["name"]}", exit = {test["exit"]}, out = {quoted(test["out"])}, stdin = {stdin} }},\n')
    (folder / "Tests.luau").write_text("return {\n" + "".join(rows) + "}\n")
    programs = {test["name"]: {"$path": str(test["path"])} for test in tests}
    tree = {
        "$className": "Folder",
        "Runtime": {"$path": str(ROOT / "dist")},
        "Programs": {"$className": "Folder", **programs},
        "Tests": {"$path": "Tests.luau"},
    }
    project = folder / "default.project.json"
    project.write_text(json.dumps({"name": "LasmTests", "tree": tree}))
    subprocess.run(["rojo", "build", project, "-o", folder / "model.rbxm"], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return (folder / "model.rbxm").read_bytes()


def send(path, request, timeout):
    # Roblox takes a few uploads a minute, so uneven waits keep one from losing its turn every time.
    for wait in (5, 15, *[40] * 15, None):
        try:
            with urllib.request.urlopen(request, timeout=timeout) as reply:
                return reply.read()
        except urllib.error.HTTPError as error:
            text = error.read().decode(errors="replace")[:500]
            if wait is None or error.code != 429 and error.code < 500:
                raise RuntimeError(f"HTTP {error.code} from {path}: {text}") from None
        time.sleep(wait * random.uniform(0.5, 1.5))


def ask(path, body=None):
    data = None if body is None else json.dumps(body).encode()
    headers = {"x-api-key": KEY, "Content-Type": "application/json"}
    return json.loads(send(path, urllib.request.Request(API + path, data, headers), 60))


def run(number, tests):
    data = model(number, tests)
    upload = ask(f"{UNIVERSE}/luau-execution-session-task-binary-inputs", {"size": len(data)})
    headers = {"Content-Type": "application/octet-stream"}
    send("the upload", urllib.request.Request(upload["uploadUri"], data, headers, method="PUT"), 300)
    task = ask(f"{PLACE}/luau-execution-session-tasks", {"script": SCRIPT, "timeout": "300s", "binaryInput": upload["path"]})
    path = task["path"]
    while task["state"] in ("STATE_UNSPECIFIED", "QUEUED", "PROCESSING"):
        time.sleep(5)
        task = ask(path)
    if task["state"] == "COMPLETE":
        return task["output"]["results"][0], None
    logs = ask(f"{path}/logs").get("luauExecutionSessionTaskLogs", [])
    said = [line for log in logs for line in log.get("messages", [])]
    return [], f"{json.dumps(task.get('error'))}, last output: {said[-5:]}"


def pack(tests):
    parts, size = [[]], 0
    for test in tests:
        if parts[-1] and size + test["size"] > PART:
            parts.append([])
            size = 0
        parts[-1].append(test)
        size += test["size"]
    return parts


def main():
    (WORK / "programs").mkdir(parents=True, exist_ok=True)
    jobs = []
    for arch, folders in DIRS.items():
        for folder in (ROOT / "tests/programs" / name for name in folders):
            for source in sorted(folder.glob("*.s")):
                if folder.name != "c" or source.stem.endswith("-O2") or "-" not in source.stem:
                    jobs.append((arch, folder, source))
    pool = concurrent.futures.ThreadPoolExecutor(4)
    tests = list(pool.map(lambda job: compile(*job), jobs))
    print(f"{len(tests)} programs, {sum(test['size'] for test in tests) / 1e6:.0f} MB", flush=True)

    faults, passed, count = [], 0, 0
    waiting = {}

    def start(part):
        nonlocal count
        count += 1
        waiting[pool.submit(run, count, part)] = (count, part)

    for part in pack(tests):
        start(part)
    while waiting:
        done, _ = concurrent.futures.wait(waiting, return_when=concurrent.futures.FIRST_COMPLETED)
        for future in done:
            number, part = waiting.pop(future)
            outcomes, error = future.result()
            print(f"part {number}: {len(outcomes)} of {len(part)} programs, {sum(o['seconds'] for o in outcomes):.0f} s", flush=True)
            for outcome in outcomes:
                if outcome.get("fault"):
                    faults.append(f"{outcome['name']}: {outcome['fault']}")
                else:
                    passed += 1
            if error and len(part) == 1:
                faults.append(f"{part[0]['name']}: {error}")
            elif error:
                # Halving finds the program that took the others down with it.
                print(f"part {number}: {error}", flush=True)
                start(part[: len(part) // 2])
                start(part[len(part) // 2 :])
            elif outcomes and part[len(outcomes) :]:
                start(part[len(outcomes) :])
            elif not outcomes:
                faults.append(f"part {number} ran nothing")
    print("\n".join(faults))
    print(f"{passed} of {len(tests)} programs passed in Roblox")
    sys.exit(passed != len(tests))


main()
