use std::fs;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::sync::Mutex;
use std::sync::atomic::{AtomicUsize, Ordering};

fn root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("../..")
        .canonicalize()
        .unwrap()
}

fn build(input: &Path, output: &Path) -> std::process::Output {
    build_for("riscv", input, output)
}

fn lune() -> Command {
    // Lune can't read `export` yet, so programs run on what larvae writes to `dist`.
    static DIST: std::sync::Once = std::sync::Once::new();
    DIST.call_once(|| {
        let made = Command::new("larvae")
            .arg("process")
            .current_dir(root())
            .output()
            .expect("larvae is on PATH");
        assert!(
            made.status.success(),
            "{}",
            String::from_utf8_lossy(&made.stderr)
        );
    });
    Command::new("lune")
}

fn build_for(arch: &str, input: &Path, output: &Path) -> std::process::Output {
    Command::new(env!("CARGO_BIN_EXE_lasm"))
        .arg("build")
        .arg(input)
        .args(["--arch", arch, "-o"])
        .arg(output)
        .args(vector_bits(input))
        .output()
        .unwrap()
}

fn vector_bits(input: &Path) -> Vec<String> {
    // Programs in `long/` are for 256-bit vectors, or as many bits as their second line says.
    if input.parent().and_then(Path::file_name) != Some("long".as_ref()) {
        return Vec::new();
    }
    let source = fs::read_to_string(input).unwrap();
    let bits = (source.lines().nth(1)).and_then(|line| line.strip_prefix("# vector-bits: "));
    vec!["--vector-bits".into(), bits.unwrap_or("256").into()]
}

fn expected_exit_code(source: &str) -> i32 {
    source
        .lines()
        .next()
        .and_then(|line| line.strip_prefix("# exit:"))
        .map_or(0, |code| code.trim().parse().unwrap())
}

fn expected_output(input: &Path) -> PathBuf {
    // Compiler output in `c/` and `libc/` is named `<program>-<flags>.s` and shares `<program>.out`.
    let dir = input.parent().and_then(Path::file_name);
    if dir == Some("c".as_ref()) || dir == Some("libc".as_ref()) {
        let stem = input.file_stem().unwrap().to_string_lossy();
        let program = stem.split('-').next().unwrap();
        return input.with_file_name(format!("{program}.out"));
    }
    input.with_extension("out")
}

#[test]
fn programs_produce_expected_output() {
    let root = root();
    let out_dir = std::env::temp_dir().join("lasm-e2e");
    fs::create_dir_all(&out_dir).unwrap();
    let mut inputs: Vec<_> = [
        ("tests/programs", "riscv"),
        ("tests/programs/x86_64", "x86-64"),
        ("tests/programs/x86_64/avx512", "x86-64"),
        ("tests/programs/x86_64/c", "x86-64"),
        ("tests/programs/x86_64/libc", "x86-64"),
        ("tests/programs/riscv/c", "riscv"),
        ("tests/programs/riscv/libc", "riscv"),
        ("tests/programs/riscv/vector", "riscv"),
        ("tests/programs/riscv/long", "riscv"),
        ("tests/programs/aarch64", "aarch64"),
        ("tests/programs/aarch64/c", "aarch64"),
        ("tests/programs/aarch64/libc", "aarch64"),
        ("tests/programs/aarch64/long", "aarch64"),
        ("tests/programs/arm", "armv7"),
        ("tests/programs/arm/c", "armv7"),
        ("tests/programs/arm/libc", "armv7"),
    ]
    .into_iter()
    .flat_map(|(dir, arch)| {
        fs::read_dir(root.join(dir))
            .unwrap()
            .map(move |entry| (entry.unwrap().path(), arch))
    })
    .filter(|(path, _)| path.extension().is_some_and(|ext| ext == "s"))
    .collect();
    inputs.sort();

    // Up to four at a time, taken off one shared list.
    let next = AtomicUsize::new(0);
    let failures = Mutex::new(Vec::new());
    std::thread::scope(|s| {
        for _ in 0..std::thread::available_parallelism().map_or(1, |n| n.get().min(4)) {
            s.spawn(|| {
                while let Some((input, arch)) = inputs.get(next.fetch_add(1, Ordering::Relaxed)) {
                    let found = failures_of(&root, &out_dir, input, arch);
                    failures.lock().unwrap().extend(found);
                }
            });
        }
    });

    let failures = failures.into_inner().unwrap();
    assert!(!inputs.is_empty(), "no programs found in tests/programs");
    assert!(failures.is_empty(), "{}", failures.join("\n"));
}

fn failures_of(root: &Path, out_dir: &Path, input: &Path, arch: &str) -> Vec<String> {
    let mut failures = Vec::new();
    let name = format!("{arch}-{}", input.file_stem().unwrap().to_string_lossy());
    let output = out_dir.join(format!("{name}.luau"));
    let source = fs::read_to_string(input).unwrap();
    for flags in [&[][..], &["--no-opt"]] {
        let name = format!("{name}{}", flags.join(""));
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(input)
            .args(["--arch", arch, "--quiet", "-o"])
            .arg(&output)
            .args(flags)
            .args(vector_bits(input))
            .output()
            .unwrap();
        if !built.status.success() {
            failures.push(format!(
                "{name}: build failed: {}",
                String::from_utf8_lossy(&built.stderr)
            ));
            continue;
        }

        // What a program reads is beside its C source.
        let typed = root.join("tests/programs/libc").join(
            (expected_output(input).with_extension("in"))
                .file_name()
                .unwrap(),
        );
        let stdin = fs::File::open(typed).map_or(Stdio::null(), Stdio::from);
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root)
            .stdin(stdin)
            .output()
            .expect("could not start `lune`; install the tools with `rokit install`");
        let stdout = String::from_utf8_lossy(&ran.stdout);
        let expected = fs::read_to_string(expected_output(input)).unwrap_or_default();
        if stdout != expected {
            failures.push(format!(
                "{name}: stdout {stdout:?}, expected {expected:?}; stderr: {}",
                String::from_utf8_lossy(&ran.stderr)
            ));
        }
        let want = expected_exit_code(&source);
        if ran.status.code() != Some(want) {
            failures.push(format!(
                "{name}: exit code {:?}, expected {want}",
                ran.status.code()
            ));
        }
    }
    failures
}

fn build_with(input: &Path, output: &Path, flags: &[&str]) -> std::process::Output {
    Command::new(env!("CARGO_BIN_EXE_lasm"))
        .arg("build")
        .arg(input)
        .args(["--arch", "riscv", "-o"])
        .arg(output)
        .args(flags)
        .output()
        .unwrap()
}

fn sample(dir: &str) -> (PathBuf, PathBuf) {
    let dir = std::env::temp_dir().join(dir);
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("x.s");
    fs::write(&input, "main:\n    li t0, 3\n    addi a0, t0, 4\n    ret\n").unwrap();
    (input, dir.join("y.luau"))
}

#[test]
fn build_reports_stats() {
    let (input, output) = sample("lasm-e2e-report");
    let built = build_with(&input, &output, &[]);
    assert!(built.status.success());
    let stderr = String::from_utf8_lossy(&built.stderr);
    let line = stderr.strip_suffix(" ms\n").expect(&stderr);
    let (head, rest) = line.split_once(": ").expect(&stderr);
    assert!(
        head.contains("x.s -> ") && head.ends_with("y.luau"),
        "{stderr}"
    );
    assert!(
        rest.starts_with("3 instructions, 1 block, 47 lines, "),
        "{stderr}"
    );
    assert!(
        rest.contains(" lines, ") && rest.contains(" KB before cleanup), "),
        "{stderr}"
    );
    let plain = build_with(&input, &output, &["--no-opt"]);
    assert!(!String::from_utf8_lossy(&plain.stderr).contains("before cleanup"));
}

#[test]
fn inputs_that_would_share_an_output_are_refused() {
    let dir = std::env::temp_dir().join("lasm-e2e-shared");
    let _ = fs::remove_dir_all(&dir);
    for name in ["a", "b"] {
        fs::create_dir_all(dir.join(name)).unwrap();
        fs::write(dir.join(name).join("x.s"), "main:\n    ret\n").unwrap();
    }
    fs::write(dir.join("y.s"), "main:\n    ret\n").unwrap();
    let run = |inputs: &[&str]| {
        Command::new(env!("CARGO_BIN_EXE_lasm"))
            .current_dir(&dir)
            .arg("build")
            .args(inputs)
            .args(["--arch", "riscv", "--out-dir", "out"])
            .output()
            .unwrap()
    };
    let refused = run(&["y.s", "a/x.s", "b/x.s"]);
    let message = String::from_utf8_lossy(&refused.stderr).replace('\\', "/");
    assert_eq!(refused.status.code(), Some(1));
    assert!(
        message.contains("a/x.s and b/x.s would both be written to out/x.luau"),
        "{message}"
    );
    assert!(!dir.join("out").exists());
    assert!(run(&["y.s", "a/x.s"]).status.success());
    assert!(dir.join("out/x.luau").exists() && dir.join("out/y.luau").exists());
}

#[test]
fn quiet_build_prints_nothing() {
    let (input, output) = sample("lasm-e2e-quiet");
    let built = build_with(&input, &output, &["--quiet"]);
    assert!(built.status.success());
    assert!(
        built.stderr.is_empty(),
        "{}",
        String::from_utf8_lossy(&built.stderr)
    );
}

#[test]
fn switches_change_the_output() {
    let (input, output) = sample("lasm-e2e-switches");
    let read = |flags: &[&str]| {
        assert!(build_with(&input, &output, flags).status.success());
        fs::read_to_string(&output).unwrap()
    };
    let (full, plain, bare) = (read(&[]), read(&["--no-opt"]), read(&["--no-comments"]));
    assert!(plain.contains("t0 = 3"), "{plain}");
    assert_ne!(full, plain);
    assert!(full.contains("-- 0x80000000 x.s:2  li t0, 3"), "{full}");
    assert!(!bare.contains("-- 0x8"), "{bare}");
}

#[test]
fn reports_errors_with_location() {
    let dir = std::env::temp_dir().join("lasm-e2e-errors");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("bad.s");
    fs::write(&input, "main:\n    addi a0, a0, 5000\n").unwrap();
    let built = build(&input, &dir.join("bad.luau"));
    assert!(!built.status.success());
    let stderr = String::from_utf8_lossy(&built.stderr);
    assert!(
        stderr.starts_with("✕ ") && stderr.contains("bad.s didn't build"),
        "{stderr}"
    );
    assert!(stderr.contains("▶ 2 │ addi a0, a0, 5000"), "{stderr}");
}

#[test]
fn reports_errors_as_json() {
    let dir = std::env::temp_dir().join("lasm-e2e-json");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("bad.s");
    fs::write(&input, "main:\n    addi a0, a0, 5000\n").unwrap();
    let built = build_with(&input, &dir.join("bad.luau"), &["--json"]);
    assert!(!built.status.success());
    let stdout = String::from_utf8_lossy(&built.stdout);
    assert!(stdout.starts_with(r#"{"file":"#), "{stdout}");
    assert!(stdout.contains(r#""line":2,"col":18"#), "{stdout}");
}

#[test]
fn a_string_can_hold_bytes_that_are_not_utf8() {
    let dir = std::env::temp_dir().join("lasm-e2e-bytes");
    fs::create_dir_all(&dir).unwrap();
    let (input, output) = (dir.join("bytes.s"), dir.join("bytes.luau"));
    let text =
        b".data\ns: .ascii \"\\\\\xE9\"\n.text\n# \xE9\"\nmain:\n la t0, s\n lbu a0, 1(t0)\n ret\n";
    fs::write(&input, text).unwrap();
    let built = build(&input, &output);
    let stderr = String::from_utf8_lossy(&built.stderr);
    assert!(built.status.success(), "{stderr}");
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert_eq!(ran.status.code(), Some(0xE9));
}

#[test]
fn included_files() {
    let dir = std::env::temp_dir().join("lasm-e2e-include");
    fs::create_dir_all(dir.join("lib")).unwrap();
    let write = |name: &str, text: &str| fs::write(dir.join(name), text).unwrap();
    let (input, output) = (dir.join("main.s"), dir.join("main.luau"));
    write(
        "main.s",
        "    .include \"lib/base.inc\"\n    .if 0\n    .include \"missing\"\n    .endif\n\
         main:\n    la t0, bytes\n    lb a0, 0(t0)\n    lb a1, SECOND(t0)\n    twice\n    ret\n",
    );
    write(
        "lib/base.inc",
        "# constants\n    .include \"more.inc\"\n    SECOND = 1\n",
    );
    write(
        "lib/more.inc",
        "    .macro twice\n    add a0, a0, a1\n    .endm\n    .data\nbytes: .incbin \"raw\", 1, 2\n    .text\n",
    );
    fs::write(dir.join("lib/raw"), [9, 40, 2, 9]).unwrap();
    let built = build(&input, &output);
    assert!(
        built.status.success(),
        "{}",
        String::from_utf8_lossy(&built.stderr)
    );
    let text = fs::read_to_string(&output).unwrap();
    assert!(text.contains("main.s:7  lb a0, 0(t0)"), "{text}");
    assert!(text.contains("main.s:1  add a0, a0, a1"), "{text}");
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert_eq!(ran.status.code(), Some(42));

    write("lib/more.inc", "    .data\n    .word 1\n    .wrod 2\n");
    let built = build(&input, &output);
    let stderr = String::from_utf8_lossy(&built.stderr);
    assert!(stderr.contains("more.inc line 3"), "{stderr}");
    assert!(stderr.contains("▶ 3 │ .wrod 2"), "{stderr}");

    write("main.s", "    .include \"missing\"\n");
    let built = build(&input, &output);
    let stderr = String::from_utf8_lossy(&built.stderr);
    assert!(stderr.contains("can't include \"missing\""), "{stderr}");
}

#[test]
fn examples_compile() {
    let root = root();
    let out_dir = std::env::temp_dir().join("lasm-e2e-examples");
    fs::create_dir_all(&out_dir).unwrap();
    for (dir, arch) in [
        ("examples/riscv", "riscv"),
        ("examples/x86_64", "x86-64"),
        ("examples/aarch64", "aarch64"),
    ] {
        let mut count = 0;
        for entry in fs::read_dir(root.join(dir)).unwrap() {
            let input = entry.unwrap().path();
            let output = out_dir.join(input.with_extension("luau").file_name().unwrap());
            let built = build_for(arch, &input, &output);
            assert!(
                built.status.success(),
                "{}: {}",
                input.display(),
                String::from_utf8_lossy(&built.stderr)
            );
            count += 1;
        }
        assert!(count > 0, "no examples in {dir}");
    }
}

#[test]
fn null_pointer_reports_address() {
    let dir = std::env::temp_dir().join("lasm-e2e-null");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("null.s");
    fs::write(&input, "main:\n    lw a0, 0(zero)\n    ret\n").unwrap();
    let output = dir.join("null.luau");
    assert!(build(&input, &output).status.success());
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert!(!ran.status.success());
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert!(
        stderr.contains("at 0x00000000, below the start of data"),
        "{stderr}"
    );
}

#[test]
fn a_fault_off_another_base_inside_a_span_is_reported_first() {
    let dir = std::env::temp_dir().join("lasm-e2e-span-other");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("span.s");
    fs::write(
        &input,
        "main:\n    li t0, 0x100000\n    li t1, 0x100004\n    lw a1, -4(t0)\n    lw a2, 0(t1)\n    lw a3, 0(t0)\n    ret\n",
    )
    .unwrap();
    let output = dir.join("span.luau");
    assert!(build(&input, &output).status.success());
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert!(!ran.status.success());
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert!(
        stderr.contains("at 0x00100004, past the end of memory"),
        "{stderr}"
    );
}

#[test]
fn a_span_across_a_base_step_reports_the_access_that_faults() {
    let dir = std::env::temp_dir().join("lasm-e2e-span-step");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("span.s");
    fs::write(
        &input,
        "main:\n    addi t0, sp, 4\n    sw a0, -8(t0)\n    addi t0, t0, 4\n    sw a0, -8(t0)\n    ret\n",
    )
    .unwrap();
    let output = dir.join("span.luau");
    assert!(build(&input, &output).status.success());
    let luau = fs::read_to_string(&output).unwrap();
    assert_eq!(luau.matches("span(").count(), 1, "{luau}");
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert!(!ran.status.success());
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert!(
        stderr.contains("at 0x00100000, past the end of memory"),
        "{stderr}"
    );
}

#[test]
fn a_spanned_check_reports_the_access_that_faults() {
    let dir = std::env::temp_dir().join("lasm-e2e-span");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("span.s");
    fs::write(
        &input,
        "main:\n    li t0, 0x100000\n    sw a0, -4(t0)\n    sw a0, 0(t0)\n    sw a0, -8(t0)\n    ret\n",
    )
    .unwrap();
    let output = dir.join("span.luau");
    assert!(build(&input, &output).status.success());
    let luau = fs::read_to_string(&output).unwrap();
    assert!(luau.contains("span("), "{luau}");
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert!(!ran.status.success());
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert!(
        stderr.contains("at 0x00100000, past the end of memory"),
        "{stderr}"
    );
}

#[test]
fn x86_divide_by_zero_traps() {
    let dir = std::env::temp_dir().join("lasm-e2e-divide");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("div.s");
    fs::write(
        &input,
        "main:\n    xorl %ecx, %ecx\n    cqto\n    idivq %rcx\n    ret\n",
    )
    .unwrap();
    let output = dir.join("div.luau");
    assert!(build_for("x86-64", &input, &output).status.success());
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert!(!ran.status.success());
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert!(stderr.contains("error: divide by zero"), "{stderr}");
}

#[test]
fn sockets_reach_what_the_host_offers() {
    let dir = std::env::temp_dir().join("lasm-e2e-network");
    fs::create_dir_all(&dir).unwrap();
    let programs = root().join("tests/programs/network");
    let expected = fs::read_to_string(programs.join("outside.out")).unwrap();
    for arch in ["riscv", "x86-64", "aarch64", "armv7"] {
        let input = programs.join(format!("outside-{arch}.s"));
        let output = dir.join(format!("{arch}.luau"));
        assert!(build_for(arch, &input, &output).status.success(), "{arch}");
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .arg("--network")
            .current_dir(root())
            .output()
            .unwrap();
        assert_eq!(String::from_utf8_lossy(&ran.stdout), expected, "{arch}");
    }
}

#[test]
fn symbols_are_an_elf_file_with_the_functions() {
    let dir = std::env::temp_dir().join("lasm-e2e-symbols");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("two.s");
    fs::write(
        &input,
        "main:\n    ret\n.Lpart:\n    ret\nother:\n    ret\n",
    )
    .unwrap();
    for (arch, class, size) in [("x86-64", 2, 24), ("riscv", 1, 16)] {
        let symbols = dir.join(format!("{arch}.elf"));
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .args(["build", "--arch", arch, "--quiet", "-o"])
            .arg(dir.join("two.luau"))
            .arg("--symbols")
            .arg(&symbols)
            .arg(&input)
            .status()
            .unwrap();
        assert!(built.success());
        let elf = fs::read(&symbols).unwrap();
        assert_eq!((&elf[..4], elf[4]), (&b"\x7FELF"[..], class));
        let (head, section) = if class == 2 { (64, 64) } else { (52, 40) };
        let table = head + 4 * section;
        assert!(elf[table + 3 * size..].ends_with(b".strtab\0main\0other\0"));
        let value = table + 2 * size + if class == 2 { 8 } else { 4 };
        let at = u32::from_le_bytes(elf[value..value + 4].try_into().unwrap());
        let two = if class == 2 { 2 } else { 8 };
        assert_eq!(at, 0x8000_0000 + two, "{arch}");
    }
}

#[test]
fn the_system_log_is_kept_when_nothing_reads_it() {
    let dir = std::env::temp_dir().join("lasm-e2e-syslog");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("log.s");
    fs::write(
        &input,
        "name: .string \"tool\"\ntext: .string \"hello %d\\n\"\n\
         show: .string \"sed 's/^[A-Z][a-z][a-z] [ 0-9][0-9] [0-9:]* //' /var/log/syslog\"\n\
         .text\nmain:\n    pushq %rbx\n    leaq name(%rip), %rdi\n    xorl %esi, %esi\n    \
         xorl %edx, %edx\n    call openlog\n    movl $3, %edi\n    leaq text(%rip), %rsi\n    \
         movl $5, %edx\n    xorl %eax, %eax\n    call syslog\n    call closelog\n    \
         leaq show(%rip), %rdi\n    call system\n    popq %rbx\n    ret\n",
    )
    .unwrap();
    let output = dir.join("log.luau");
    assert!(build_for("x86-64", &input, &output).status.success());
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .current_dir(root())
        .output()
        .unwrap();
    assert_eq!(String::from_utf8_lossy(&ran.stdout), "lasm tool: hello 5\n");
}

#[test]
fn checked_addresses_trap_past_4_gib() {
    let dir = std::env::temp_dir().join("lasm-e2e-check-addresses");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("far.s");
    fs::write(
        &input,
        ".data\nv: .long 7\n.text\nmain:\n    movl $1, %eax\n    shlq $32, %rax\n    \
         orq $0x1000, %rax\n    movl (%rax), %eax\n    ret\n",
    )
    .unwrap();
    let run = |flags: &[&str]| {
        let output = dir.join("far.luau");
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(&input)
            .args(["--arch", "x86-64", "-o"])
            .arg(&output)
            .args(flags)
            .output()
            .unwrap();
        assert!(built.status.success(), "{built:?}");
        lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap()
    };
    assert_eq!(run(&[]).status.code(), Some(7));
    let checked = run(&["--check-addresses"]);
    let stderr = String::from_utf8_lossy(&checked.stderr);
    assert!(
        stderr.contains("error: memory address past 4 GiB at 0x8000000f"),
        "{stderr}"
    );
}

#[test]
fn float_abi_overrides_the_guess() {
    let dir = std::env::temp_dir().join("lasm-e2e-float-abi");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("abi.s");
    fs::write(
        &input,
        "main:\n    addi sp, sp, -16\n    sw ra, 12(sp)\n    li a0, 0\n    li a1, 0x40100000\n    \
         call sqrt\n    fmvp.d.x fa0, a0, a1\n    fcvt.w.d a0, fa0\n    lw ra, 12(sp)\n    \
         addi sp, sp, 16\n    ret\n",
    )
    .unwrap();
    let run = |flags: &[&str]| {
        let output = dir.join("abi.luau");
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(&input)
            .args(["--arch", "riscv", "-o"])
            .arg(&output)
            .args(flags)
            .output()
            .unwrap();
        assert!(built.status.success(), "{built:?}");
        lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap()
            .status
            .code()
    };
    assert_eq!(run(&[]), Some(4));
    assert_eq!(run(&["--float-abi", "ilp32"]), Some(2));
}

#[test]
fn output_is_deterministic() {
    // Each build is its own process, so hash-map seeds differ between the two runs.
    let root = root();
    let dir = std::env::temp_dir().join(format!("lasm-e2e-determinism-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    for (sub, arch) in [
        ("tests/programs", "riscv"),
        ("tests/programs/x86_64", "x86-64"),
        ("tests/programs/x86_64/avx512", "x86-64"),
        ("tests/programs/x86_64/c", "x86-64"),
        ("tests/programs/x86_64/libc", "x86-64"),
        ("tests/programs/riscv/c", "riscv"),
        ("tests/programs/riscv/libc", "riscv"),
        ("tests/programs/riscv/vector", "riscv"),
        ("tests/programs/riscv/long", "riscv"),
        ("tests/programs/aarch64", "aarch64"),
        ("tests/programs/aarch64/c", "aarch64"),
        ("tests/programs/aarch64/libc", "aarch64"),
        ("tests/programs/aarch64/long", "aarch64"),
        ("tests/programs/arm", "armv7"),
        ("tests/programs/arm/c", "armv7"),
        ("tests/programs/arm/libc", "armv7"),
    ] {
        for entry in fs::read_dir(root.join(sub)).unwrap() {
            let input = entry.unwrap().path();
            if input.extension() != Some("s".as_ref()) {
                continue;
            }
            let (a, b) = (dir.join("a.luau"), dir.join("b.luau"));
            assert!(build_for(arch, &input, &a).status.success());
            assert!(build_for(arch, &input, &b).status.success());
            assert!(
                fs::read(&a).unwrap() == fs::read(&b).unwrap(),
                "{}",
                input.display()
            );
        }
    }
}

#[test]
fn stats_count_emitted_blocks() {
    let dir = std::env::temp_dir().join("lasm-e2e-merged");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("x.s");
    fs::write(
        &input,
        "main:\n    li t0, 3\n    bnez t0, done\n    li a0, 1\ndone:\n    ret\n",
    )
    .unwrap();
    let built = build_with(&input, &dir.join("y.luau"), &[]);
    let stderr = String::from_utf8_lossy(&built.stderr);
    assert!(stderr.contains("4 instructions, 2 blocks, "), "{stderr}");
}

#[test]
fn trap_after_a_branch_keeps_output_and_names_the_merged_block() {
    let dir = std::env::temp_dir().join("lasm-e2e-merged-trap");
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("trap.s");
    fs::write(
        &input,
        ".data\nmsg: .ascii \"hi\\n\"\n.text\nmain:\n    li a0, 1\n    la a1, msg\n    li a2, 3\n    li a7, 64\n    ecall\n    beqz a0, done\n    lw a0, 0(zero)\ndone:\n    ret\n",
    )
    .unwrap();
    let mut runs = Vec::new();
    for flags in [&[][..], &["--no-opt"]] {
        let output = dir.join("trap.luau");
        assert!(build_with(&input, &output, flags).status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        runs.push(ran);
    }
    for ran in &runs {
        assert_eq!(String::from_utf8_lossy(&ran.stdout), "hi\n");
    }
    let merged = String::from_utf8_lossy(&runs[0].stderr);
    assert!(
        merged.contains("at 0x00000000, below the start of data\n  --> lines 5–11, in main"),
        "{merged}"
    );
}

#[test]
fn code_in_memory_when_asked() {
    // Takes the address of `main` apart bit by bit.
    let source = "    .text\n    .globl main\nmain:\n    stp x29, x30, [sp, #-16]!\n    adr x0, main\n    mov x1, #0\n    mov x2, #64\n1:  cmp x0, #0\n    cset x3, lt\n    add x1, x3, x1, lsl #1\n    lsl x0, x0, #1\n    subs x2, x2, #1\n    b.ne 1b\n    ldr w1, [x1, #4]\n    ldr x0, =text\n    bl printf\n    mov w0, #0\n    ldp x29, x30, [sp], #16\n    ret\n    .data\ntext: .asciz \"%08x\\n\"\n";
    let dir = std::env::temp_dir().join(format!("lasm-e2e-code-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let (input, output) = (dir.join("code.s"), dir.join("code.luau"));
    fs::write(&input, source).unwrap();
    for (flag, want) in [
        (
            None,
            "hint: 0x80000004 is an instruction, which lasm keeps out of memory; build with --code-in-memory",
        ),
        (Some("--code-in-memory"), "10ffffe0"),
    ] {
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(&input)
            .args(["--arch", "aarch64", "-o"])
            .arg(&output)
            .args(flag)
            .output()
            .unwrap();
        assert!(built.status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let text = String::from_utf8_lossy(&ran.stdout) + String::from_utf8_lossy(&ran.stderr);
        assert!(text.contains(want), "{text}");
    }
}

#[test]
fn constructors_run_with_code_in_memory() {
    for (dir, arch) in [("aarch64", "aarch64"), ("arm", "armv7")] {
        let input = root().join("tests/programs").join(dir).join("globals.s");
        let output = std::env::temp_dir().join(format!("lasm-e2e-globals-{arch}.luau"));
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(&input)
            .args(["--arch", arch, "--code-in-memory", "-q", "-o"])
            .arg(&output)
            .output()
            .unwrap();
        assert!(built.status.success(), "{built:?}");
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let want = fs::read_to_string(input.with_extension("out")).unwrap();
        assert_eq!(String::from_utf8_lossy(&ran.stdout), want, "{arch}");
        assert_eq!(ran.status.code(), Some(3));
    }
}

#[test]
fn memory_a_program_limits_traps() {
    let dir = std::env::temp_dir().join(format!("lasm-e2e-limits-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let programs = [
        (
            "x86-64",
            "main:\n    mov $9, %eax\n    xor %edi, %edi\n    mov $8192, %esi\n    mov $3, %edx\n    mov $0x22, %r10d\n    mov $-1, %r8\n    xor %r9d, %r9d\n    syscall\n    mov %rax, %rbx\n    mov $NUM, %eax\n    mov %rbx, %rdi\n    mov $4096, %esi\n    mov $PROT, %edx\n    syscall\n    mov (%rbx), %ecx\n    movb $1, 4(%rbx)\n    ret\n",
            "10",
            "11",
        ),
        (
            "riscv",
            "main:\n    li a7, 222\n    li a0, 0\n    li a1, 8192\n    li a2, 3\n    li a3, 0x22\n    li a4, -1\n    li a5, 0\n    ecall\n    mv s0, a0\n    li a7, NUM\n    li a1, 4096\n    li a2, PROT\n    ecall\n    lw t0, 0(s0)\n    sb t0, 4(s0)\n    ret\n",
            "226",
            "215",
        ),
        (
            "aarch64",
            "main:\n    mov x8, #222\n    mov x0, #0\n    mov x1, #8192\n    mov x2, #3\n    mov x3, #0x22\n    mov x4, #-1\n    mov x5, #0\n    svc #0\n    mov x19, x0\n    mov x8, #NUM\n    mov x1, #4096\n    mov x2, #PROT\n    svc #0\n    ldr w1, [x19]\n    strb w1, [x19, #4]\n    ret\n",
            "226",
            "215",
        ),
        (
            "armv7",
            "main:\n    mov r7, #192\n    mov r0, #0\n    mov r1, #8192\n    mov r2, #3\n    mov r3, #0x22\n    mvn r4, #0\n    mov r5, #0\n    svc #0\n    mov r8, r0\n    mov r7, #NUM\n    mov r1, #4096\n    mov r2, #PROT\n    svc #0\n    ldr r1, [r8]\n    strb r1, [r8, #4]\n    bx lr\n",
            "125",
            "91",
        ),
    ];
    for (arch, source, protect, unmap) in programs {
        for (call, prot, flag, want) in [
            (protect, "1", "", "1-byte write"),
            (protect, "1", "--no-opt", "in memory it made read-only"),
            (protect, "0", "", "in memory with PROT_NONE"),
            (unmap, "0", "--debug", "in memory it gave back"),
        ] {
            let input = dir.join("limits.s");
            fs::write(&input, source.replace("NUM", call).replace("PROT", prot)).unwrap();
            let output = dir.join("limits.luau");
            let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
                .arg("build")
                .arg(&input)
                .args(["--arch", arch, "-o"])
                .arg(&output)
                .args((!flag.is_empty()).then_some(flag))
                .output()
                .unwrap();
            assert!(
                built.status.success(),
                "{}",
                String::from_utf8_lossy(&built.stderr)
            );
            let ran = lune()
                .args(["run", "runtime/tests/run-program"])
                .arg(&output)
                .current_dir(root())
                .output()
                .unwrap();
            let err = String::from_utf8_lossy(&ran.stderr);
            assert!(err.contains(want), "{arch} {call} {prot}: {err}");
        }
    }
}

#[test]
fn store_to_rodata_traps_in_both_modes() {
    let dir = std::env::temp_dir().join(format!("lasm-e2e-rodata-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let input = dir.join("ro.s");
    fs::write(
        &input,
        "main:\n    movl w(%rip), %eax\n    movl %eax, w(%rip)\n    ret\n.section .rodata\nw: .long 3\n",
    )
    .unwrap();
    for flags in [&[][..], &["--no-opt"]] {
        let output = dir.join("ro.luau");
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(&input)
            .args(["--arch", "x86-64", "-o"])
            .arg(&output)
            .args(flags)
            .output()
            .unwrap();
        assert!(built.status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let err = String::from_utf8_lossy(&ran.stderr);
        assert!(err.contains("at 0x00001000, in read-only data"), "{err}");
    }
}

#[test]
fn debug_crash_names_exact_line() {
    let mut inputs = Vec::new();
    for (dir, arch) in [
        ("x86_64", "x86-64"),
        ("riscv", "riscv"),
        ("aarch64", "aarch64"),
        ("arm", "armv7"),
    ] {
        for entry in fs::read_dir(root().join("tests/crashes").join(dir)).unwrap() {
            let path = entry.unwrap().path();
            if path.extension().is_some_and(|e| e == "s") {
                inputs.push((path, arch));
            }
        }
    }
    assert!(inputs.len() >= 6);
    for (input, arch) in inputs {
        let name = input.file_stem().unwrap().to_string_lossy().into_owned();
        let output = std::env::temp_dir().join(format!("lasm-debug-crash-{arch}-{name}.luau"));
        let built = Command::new(env!("CARGO_BIN_EXE_lasm"))
            .arg("build")
            .arg(&input)
            .args(["--arch", arch, "--debug", "-q", "-o"])
            .arg(&output)
            .output()
            .unwrap();
        assert!(built.status.success(), "{built:?}");
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let want = fs::read_to_string(input.with_extension("err")).unwrap_or_default();
        assert_eq!(
            String::from_utf8_lossy(&ran.stderr),
            want,
            "{}",
            input.display()
        );
    }
}

#[test]
fn syscall_log_reads_as_sentences() {
    let input = root().join("tests/programs/hello.s");
    let output = std::env::temp_dir().join("lasm-syscall-log.luau");
    assert!(build(&input, &output).status.success());
    let ran = lune()
        .args(["run", "runtime/tests/run-program"])
        .arg(&output)
        .args(["--syscalls", "--stats"])
        .current_dir(root())
        .output()
        .unwrap();
    assert_eq!(String::from_utf8_lossy(&ran.stdout), "hello\n");
    assert_eq!(
        String::from_utf8_lossy(&ran.stderr),
        "lines 7–14  write  \"hello\\n\" to stdout                     → 6 bytes\n\
         lines 7–14  exit   with code 0\n\
         ✓ hello.s finished  riscv32\n\n  exit code 0, ended in _start on line 14\n  printed 6 bytes · ran 1 block\n"
    );
}

#[test]
fn dump_prints_a_listing() {
    let dir = std::env::temp_dir().join("lasm-e2e-dump");
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("t.s"), "main:\n    movq $3, %rax\n    ret\n").unwrap();
    let ran = Command::new(env!("CARGO_BIN_EXE_lasm"))
        .args(["dump", "t.s", "--arch", "x86-64", "--show", "listing"])
        .current_dir(&dir)
        .output()
        .unwrap();
    assert!(ran.status.success(), "{ran:?}");
    let stdout = String::from_utf8_lossy(&ran.stdout);
    assert!(
        stdout.starts_with("t.s compiled  x86-64 · -O2 · 3 lines → "),
        "{stdout}"
    );
    assert!(stdout.contains("      2 │ movq $3, %rax │ "), "{stdout}");
}

#[test]
fn dump_of_a_bad_program_reports_like_build() {
    let dir = std::env::temp_dir().join("lasm-e2e-dump-bad");
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("bad.s"), "main:\n    frob\n").unwrap();
    let ran = Command::new(env!("CARGO_BIN_EXE_lasm"))
        .args(["dump", "bad.s", "--arch", "x86-64"])
        .current_dir(&dir)
        .output()
        .unwrap();
    assert_eq!(ran.status.code(), Some(1));
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert!(
        stderr.starts_with("✕ bad.s didn't build  x86-64 · 1 problem"),
        "{stderr}"
    );
}

#[test]
fn dump_prints_views_in_the_order_given() {
    let dir = std::env::temp_dir().join("lasm-e2e-dump-order");
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("t.s"), "main:\n    movq $3, %rax\n    ret\n").unwrap();
    let ran = Command::new(env!("CARGO_BIN_EXE_lasm"))
        .args(["dump", "t.s", "--arch", "x86-64", "--show", "cfg,ir"])
        .current_dir(&dir)
        .output()
        .unwrap();
    let stdout = String::from_utf8_lossy(&ran.stdout);
    let cfg = stdout.find("\n\nmain\n  0x80000000").expect(&stdout);
    let ir = stdout.find("rax_lo = 3").expect(&stdout);
    assert!(cfg < ir, "{stdout}");
    assert_eq!(stdout.matches(" compiled ").count(), 1, "{stdout}");
}

#[test]
fn dump_only_shows_one_function_or_names_the_closest() {
    let dir = std::env::temp_dir().join("lasm-e2e-dump-only");
    fs::create_dir_all(&dir).unwrap();
    let src = "main:\n    call five\n    ret\nfive:\n    movq $5, %rax\n    ret\n";
    fs::write(dir.join("t.s"), src).unwrap();
    let run = |args: &[&str]| {
        Command::new(env!("CARGO_BIN_EXE_lasm"))
            .args(["dump", "t.s", "--arch", "x86-64", "--show", "listing,cfg"])
            .args(args)
            .current_dir(&dir)
            .output()
            .unwrap()
    };
    let ran = run(&["--only", "five"]);
    let stdout = String::from_utf8_lossy(&ran.stdout);
    assert!(stdout.contains("five  block 1 of 1"), "{stdout}");
    assert!(!stdout.contains("main  block"), "{stdout}");
    assert!(!stdout.contains("\nmain\n"), "{stdout}");
    let ran = run(&["--only", "fiv"]);
    assert_eq!(ran.status.code(), Some(1));
    let stderr = String::from_utf8_lossy(&ran.stderr);
    assert_eq!(
        stderr,
        "error: no label `fiv` in the program; did you mean `five`?\n"
    );
    let ran = run(&["--only", "fiv", "--json"]);
    assert_eq!(ran.status.code(), Some(1));
    assert_eq!(
        String::from_utf8_lossy(&ran.stdout),
        "{\"file\":\"t.s\",\"arch\":\"x86-64\",\"error\":\"no label `fiv` in the program; did you mean `five`?\"}\n"
    );
}

#[test]
fn dump_json_mirrors_the_views() {
    let dir = std::env::temp_dir().join("lasm-e2e-dump-json");
    fs::create_dir_all(&dir).unwrap();
    fs::write(
        dir.join("t.s"),
        ".data\nn: .long 7\n.text\nmain:\n    movq $3, %rax\n    ret\n",
    )
    .unwrap();
    let ran = Command::new(env!("CARGO_BIN_EXE_lasm"))
        .args(["dump", "t.s", "--arch", "x86-64", "--json"])
        .args(["--show", "listing,ir,cfg,passes,data"])
        .current_dir(&dir)
        .output()
        .unwrap();
    assert!(ran.status.success(), "{ran:?}");
    let stdout = String::from_utf8_lossy(&ran.stdout);
    assert!(stdout.starts_with(r#"{"file":"t.s","arch":"x86-64","views":{"listing":[{"block":"0x80000000","label":"main","reason":"the program starts here","preamble":[],"lines":[{"line":5,"text":"movq $3, %rax","luau":["#), "{stdout}");
    for key in [
        r#""ir":["#,
        r#""cfg":["#,
        r#""passes":["#,
        r#""data":{"memory":["#,
        r#""name":"n""#,
    ] {
        assert!(stdout.contains(key), "{key} in {stdout}");
    }
    assert!(stdout.ends_with("}}\n"), "{stdout}");
}

#[test]
fn only_lanes_that_are_on_check_their_tag() {
    let dir = std::env::temp_dir().join(format!("lasm-e2e-lanes-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let setup = "main:\n mov x0, #0\n mov x1, #4096\n mov x2, #0x23\n mov x3, #0x22\n mov x4, #-1\n mov x5, #0\n mov x8, #222\n svc #0\n mov x19, x0\n mov x0, #55\n ldr x1, =0x7fff3\n mov x2, #0\n mov x3, #0\n mov x4, #0\n mov x8, #167\n svc #0\n addg x19, x19, #0, #5\n stg x19, [x19]\n addg x20, x19, #0, #1\n add x21, x19, #8\n ptrue p0.b\n ptrue p1.b, vl8\n pfalse p2.b\n index z1.s, #0, #4\n index z2.s, #4, #4\n";
    for (n, (access, fault)) in [
        ("ld1b {z0.b}, p0/z, [x19]", None),
        ("ld1b {z0.b}, p1/z, [x21]", None),
        ("st1b {z0.b}, p2, [x20]", None),
        ("ld1w {z0.s}, p0/z, [x19, z1.s, uxtw]", None),
        ("ld1b {z0.b}, p0/z, [x21]", Some("tag 5, but")),
        ("st1b {z0.b}, p0, [x20]", Some("tag 6, but")),
        (
            "ld1w {z0.s}, p0/z, [x19, z2.s, uxtw]",
            Some("010 has tag 5, but"),
        ),
        ("ldr z0, [x20]", Some("tag 6, but")),
    ]
    .into_iter()
    .enumerate()
    {
        let (input, output) = (dir.join(format!("{n}.s")), dir.join(format!("{n}.luau")));
        fs::write(&input, format!("{setup} {access}\n mov w0, #0\n ret\n")).unwrap();
        assert!(build_for("aarch64", &input, &output).status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let err = String::from_utf8_lossy(&ran.stderr);
        assert_eq!(ran.status.success(), fault.is_none(), "{access}: {err}");
        assert!(err.contains(fault.unwrap_or("")), "{access}: {err}");
    }
}

#[test]
fn an_address_with_a_signature_stops_the_program() {
    let dir = std::env::temp_dir().join(format!("lasm-e2e-signed-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    // Run where it is, and as a copy the program makes, which the runtime interprets.
    let copied = "mov x0, #0\n mov x1, #4096\n mov x2, #7\n mov x3, #0x22\n mov x4, #-1\n mov x5, #0\n mov x8, #222\n svc #0\n mov x20, x0\n adr x1, work\n mov x2, #(end - work)\n1: ldr w3, [x1], #4\n str w3, [x0], #4\n subs x2, x2, #4\n b.ne 1b\n ic ivau, x20\n dsb ish\n isb\n mov x1, x19\n br x20\n";
    let cases = [
        ("ldr x0, [x1]", None),
        ("eor x1, x1, x18\n ldr x0, [x1]", Some("x1")),
        ("eor x1, x1, x18\n str x0, [x1, #8]!", Some("x1")),
        ("mov x2, #-1\n ldr x0, [x1, x2, lsl #3]", None),
        ("mov x3, #0\n ldr x0, [x3, x18, lsl #1]", Some("x3")),
        ("eor x1, x1, x18\n mov sp, x1\n ldr x0, [sp]", Some("sp")),
        ("eor x1, x1, x18\n prfm pldl1keep, [x1]", None),
        ("adr x2, f\n eor x2, x2, x18\n br x2", Some("x2")),
        (
            "eor x1, x1, x18\n mov x4, #0\n cpyfp [x19]!, [x1]!, x4!",
            None,
        ),
        (
            "eor x1, x1, x18\n mov x4, #8\n cpyfp [x19]!, [x1]!, x4!",
            Some("x1"),
        ),
        ("pacdza x1\n autdza x1\n ldr x0, [x1]", None),
    ];
    let lanes = [
        (
            "ptrue p0.d\n eor x1, x1, x18\n dup z1.d, x1\n ld1d {z0.d}, p0/z, [z1.d]",
            Some("z1"),
        ),
        (
            "ptrue p0.d, vl1\n index z1.d, x1, x18\n ld1d {z0.d}, p0/z, [z1.d]",
            None,
        ),
        (
            "pfalse p0.b\n eor x1, x1, x18\n st1d {z0.d}, p0, [x1]",
            None,
        ),
        (
            "ptrue p0.d\n setffr\n index z1.d, x1, x18\n ldff1d {z0.d}, p0/z, [z1.d]\n rdffr p1.b\n cntp x0, p0, p1.d\n sub x0, x0, #1\n cbnz x0, bad",
            None,
        ),
    ];
    let runs = (cases.iter().map(|c| (c, "")))
        .chain(cases.iter().map(|c| (c, copied)))
        .chain(lanes.iter().map(|c| (c, "")));
    for (n, ((body, bad), before)) in runs.enumerate() {
        let (input, output) = (dir.join(format!("{n}.s")), dir.join(format!("{n}.luau")));
        let src = format!(
            "main:\n ldr x19, =numbers\n mov x1, x19\n mov x18, #1 << 50\n{before}work: pacda x9, x9\n {body}\nf: mov x0, #7\n mov x8, #93\n svc #0\nend:\nbad: brk #0\n .data\n .balign 16\n .skip 16\nnumbers: .quad 1, 2, 3\n"
        );
        fs::write(&input, src).unwrap();
        assert!(build_for("aarch64", &input, &output).status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let err = String::from_utf8_lossy(&ran.stderr);
        match bad {
            None => assert_eq!(ran.status.code(), Some(7), "{body}: {err}"),
            Some(name) => {
                let want = format!("the pointer in {name} has a signature or isn't an address");
                assert!(err.contains(&want), "{body}: {err}");
            }
        }
    }
}

#[test]
fn an_instruction_the_mode_lacks_stops_the_program() {
    let dir = std::env::temp_dir().join(format!("lasm-e2e-mode-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let illegal = |name: &str| Some(format!("`{name}` is illegal in streaming mode"));
    let cases = [
        ("", "fadd v0.4s, v0.4s, v0.4s", None),
        ("smstart za", "fadd v0.4s, v0.4s, v0.4s", None),
        ("smstart sm", "fadd v0.4s, v0.4s, v0.4s", illegal("fadd")),
        ("smstart sm", "fadd d0, d0, d0", None),
        ("smstart sm", "ld1d {z0.d}, p0/z, [x1]", None),
        ("smstart sm", "ld1d {z0.d}, p0/z, [z1.d]", illegal("ld1d")),
        ("smstart\n smstop sm", "setffr", None),
        ("smstart sm", "setffr", illegal("setffr")),
        ("smstart", "fmopa za0.s, p0/m, p0/m, z0.s, z0.s", None),
        (
            "smstart sm",
            "fmopa za0.s, p0/m, p0/m, z0.s, z0.s",
            Some("`fmopa` needs streaming mode and `za` (`smstart`)".into()),
        ),
        ("smstart za", "zero {za}", None),
        (
            "smstart sm",
            "zero {za}",
            Some("`zero` needs `za` on (`smstart za`)".into()),
        ),
    ];
    for (n, (mode, body, stop)) in cases.iter().enumerate() {
        let (input, output) = (dir.join(format!("{n}.s")), dir.join(format!("{n}.luau")));
        let src = format!(
            "main:\n adrp x1, d\n add x1, x1, :lo12:d\n {mode}\n pfalse p0.b\n {body}\n smstop\n mov x0, #7\n ret\n .bss\n .balign 16\nd: .skip 16\n"
        );
        fs::write(&input, src).unwrap();
        assert!(build_for("aarch64", &input, &output).status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let err = String::from_utf8_lossy(&ran.stderr);
        match stop {
            None => assert_eq!(ran.status.code(), Some(7), "{mode}; {body}: {err}"),
            Some(message) => assert!(err.contains(message), "{mode}; {body}: {err}"),
        }
    }
}

#[test]
fn neon_after_code_made_at_run_time_starts_streaming_mode_stops_the_program() {
    let dir = std::env::temp_dir().join(format!("lasm-e2e-streaming-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let made = fs::read_to_string(root().join("tests/programs/aarch64/made_streaming.s")).unwrap();
    for (n, neon) in ["movi v3.4s, #1", "bl adds", "adr x3, adds\n blr x3"]
        .iter()
        .enumerate()
    {
        let (input, output) = (dir.join(format!("{n}.s")), dir.join(format!("{n}.luau")));
        let src = made.replacen("    bl allowed\n    ldr", &format!("{neon}\n    ldr"), 1)
            + "\n.text\nadds: add v0.4s, v0.4s, v0.4s\n ret\n";
        fs::write(&input, src).unwrap();
        assert!(build_for("aarch64", &input, &output).status.success());
        let ran = lune()
            .args(["run", "runtime/tests/run-program"])
            .arg(&output)
            .current_dir(root())
            .output()
            .unwrap();
        let err = String::from_utf8_lossy(&ran.stderr);
        assert!(
            err.contains("is illegal in streaming mode"),
            "{neon}: {err}"
        );
    }
}

#[test]
fn threads_run_in_workers() {
    let root = root();
    let dir = std::env::temp_dir().join("lasm-e2e-workers");
    fs::create_dir_all(&dir).unwrap();
    let arches = [
        ("x86_64", "x86-64"),
        ("aarch64", "aarch64"),
        ("arm", "armv7"),
        ("riscv", "riscv"),
    ];
    std::thread::scope(|s| {
        for (folder, arch) in arches {
            let (root, dir) = (&root, &dir);
            s.spawn(move || {
                for name in ["parallel", "tasks", "pthreads"] {
                    let input = root.join(format!("tests/programs/{folder}/libc/{name}.s"));
                    let output = dir.join(format!("{folder}-{name}.luau"));
                    assert!(build_for(arch, &input, &output).status.success());
                    let ran = lune()
                        .args(["run", "runtime/tests/run-program"])
                        .arg(&output)
                        .args(["--workers=3", "--stats"])
                        .current_dir(root)
                        .stdin(Stdio::null())
                        .output()
                        .unwrap();
                    let err = String::from_utf8_lossy(&ran.stderr);
                    let want = fs::read_to_string(input.with_extension("out")).unwrap();
                    let out = String::from_utf8_lossy(&ran.stdout);
                    assert_eq!(out, want, "{arch} {name}: {err}");
                    if name == "parallel" {
                        let words: Vec<&str> = err.split_whitespace().collect();
                        let [away, all] = [3, 5].map(|i| words[i].parse::<u64>().unwrap());
                        assert!(away > all / 4, "{arch}: {err}");
                    }
                }
            });
        }
    });
}
