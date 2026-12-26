use std::collections::HashMap;
use std::fs;
use std::io::IsTerminal;
use std::path::{Path, PathBuf};
use std::process::ExitCode;
use std::time::Instant;

use anyhow::{Context, Result, bail};
use clap::{Parser, Subcommand, ValueEnum};
use lasm_ir::Diagnostic;

mod dump;
mod include;
mod json;
mod report;
mod symbols;

#[derive(Parser)]
#[command(version, about = "Compile assembly into Luau modules for Roblox")]
struct Cli {
    #[command(subcommand)]
    command: Command,
}

#[derive(Subcommand)]
enum Command {
    /// Compile assembly files into Luau modules.
    Build {
        #[arg(required = true)]
        inputs: Vec<PathBuf>,
        #[arg(long, value_enum)]
        arch: Arch,
        /// Output file, when building a single input.
        #[arg(
            short,
            long,
            conflicts_with = "out_dir",
            required_unless_present = "out_dir"
        )]
        output: Option<PathBuf>,
        /// Directory to write `<name>.luau` files into.
        #[arg(long)]
        out_dir: Option<PathBuf>,
        /// Print nothing on success.
        #[arg(short, long)]
        quiet: bool,
        /// Skip the cleanup passes.
        #[arg(long)]
        no_opt: bool,
        /// Leave source and instruction comments out of the output.
        #[arg(long)]
        no_comments: bool,
        /// x86-64: trap on a memory address past 4 GiB instead of using its low 32 bits.
        #[arg(long)]
        check_addresses: bool,
        /// Build for crash dumps: exact crash lines, the cause, recent calls and registers. Slower.
        #[arg(long)]
        debug: bool,
        /// RISC-V: how the prelude's float functions take floats; guessed from the program if unset.
        #[arg(long, value_enum)]
        float_abi: Option<FloatAbi>,
        /// AArch64 and RISC-V: the size of a scalable vector register.
        #[arg(long, value_enum, default_value = "128")]
        vector_bits: VectorBits,
        /// AArch64 and AArch32: put the code in memory, for programs that read it in a way lasm
        /// doesn't see.
        #[arg(long)]
        code_in_memory: bool,
        /// Write the functions' addresses as an ELF file too, for `gprof`, `nm` and `addr2line`.
        #[arg(long, value_name = "FILE", conflicts_with = "out_dir")]
        symbols: Option<PathBuf>,
        /// Print build errors as JSON on stdout.
        #[arg(long)]
        json: bool,
    },
    /// Show what the compiler made of a program: listing, IR, control flow, passes and data.
    Dump {
        input: PathBuf,
        #[arg(long, value_enum)]
        arch: Arch,
        /// The views to print, in order.
        #[arg(long, value_enum, value_delimiter = ',', default_value = "listing")]
        show: Vec<dump::View>,
        /// Only the blocks of this function or label.
        #[arg(long)]
        only: Option<String>,
        /// Print as JSON.
        #[arg(long)]
        json: bool,
        /// Show the program before the cleanup passes.
        #[arg(long)]
        no_opt: bool,
        /// AArch64 and RISC-V: the size of a scalable vector register.
        #[arg(long, value_enum, default_value = "128")]
        vector_bits: VectorBits,
        /// AArch64 and AArch32: put the code in memory, for programs that read it in a way lasm
        /// doesn't see.
        #[arg(long)]
        code_in_memory: bool,
    },
}

#[derive(Clone, Copy, ValueEnum)]
enum FloatAbi {
    #[value(name = "ilp32")]
    Soft,
    #[value(name = "ilp32f")]
    Single,
    #[value(name = "ilp32d")]
    Double,
}

#[derive(Clone, Copy, Default, ValueEnum)]
enum VectorBits {
    #[default]
    #[value(name = "128")]
    Short = 128,
    #[value(name = "256")]
    Long = 256,
    #[value(name = "512")]
    Longer = 512,
    #[value(name = "1024")]
    Longest = 1024,
    #[value(name = "2048")]
    Most = 2048,
}

#[derive(Clone, Copy, ValueEnum)]
enum Arch {
    Riscv,
    #[value(name = "x86-64", alias = "x86_64")]
    X86_64,
    #[value(name = "aarch64", alias = "arm64")]
    Aarch64,
    #[value(name = "armv7", alias = "arm")]
    Arm,
}

#[derive(Default)]
struct Machine {
    vector_bits: VectorBits,
    float_abi: Option<lasm_riscv::FloatAbi>,
    code_in_memory: bool,
    check_addresses: bool,
    debug: bool,
}

impl Arch {
    fn name(self) -> &'static str {
        match self {
            Arch::Riscv => "riscv32",
            Arch::X86_64 => "x86-64",
            Arch::Aarch64 => "aarch64",
            Arch::Arm => "armv7",
        }
    }

    fn compile(
        self,
        text: &str,
        on: &Machine,
    ) -> std::result::Result<lasm_ir::Program, Vec<Diagnostic>> {
        let bits = on.vector_bits as u32;
        match self {
            Arch::Riscv => lasm_riscv::compile_report(text, on.float_abi, bits),
            Arch::X86_64 => lasm_x86::compile_report(text, on.check_addresses, on.debug),
            Arch::Aarch64 => lasm_arm::a64::compile_report(text, bits, on.code_in_memory),
            Arch::Arm => lasm_arm::a32::compile_report(text, on.code_in_memory),
        }
    }

    fn ignored(self, text: &str) -> usize {
        match self {
            Arch::Riscv => lasm_riscv::ignored_directives(text),
            Arch::X86_64 => lasm_x86::ignored_directives(text),
            Arch::Aarch64 => lasm_arm::a64::ignored_directives(text),
            Arch::Arm => lasm_arm::a32::ignored_directives(text),
        }
    }
}

fn main() -> ExitCode {
    match run(Cli::parse()) {
        Ok(()) => ExitCode::SUCCESS,
        Err(err) => {
            if err.downcast_ref::<Reported>().is_none() {
                eprintln!("{err:#}");
            }
            ExitCode::FAILURE
        }
    }
}

fn run(cli: Cli) -> Result<()> {
    match cli.command {
        Command::Dump {
            input,
            arch,
            show,
            only,
            json,
            no_opt,
            vector_bits,
            code_in_memory,
        } => {
            let source = include::load(&input)?;
            let machine = Machine {
                vector_bits,
                code_in_memory,
                ..Machine::default()
            };
            let program = arch.compile(source.text(), &machine);
            match program {
                Ok(mut lowered) => {
                    source.settle(&mut lowered);
                    dump(
                        &input,
                        &source.main,
                        lowered,
                        &show,
                        only.as_deref(),
                        json,
                        !no_opt,
                    )
                }
                Err(problems) => Err(failed(&input, arch, &source, &problems, json)),
            }
        }
        Command::Build {
            inputs,
            arch,
            output,
            out_dir,
            quiet,
            no_opt,
            no_comments,
            check_addresses,
            debug,
            float_abi,
            vector_bits,
            code_in_memory,
            symbols,
            json,
        } => {
            let switches = Switches {
                quiet,
                json,
                optimize: !no_opt,
                comments: !no_comments,
                symbols,
                machine: Machine {
                    vector_bits,
                    float_abi: float_abi.map(|abi| match abi {
                        FloatAbi::Soft => lasm_riscv::FloatAbi::Soft,
                        FloatAbi::Single => lasm_riscv::FloatAbi::Single,
                        FloatAbi::Double => lasm_riscv::FloatAbi::Double,
                    }),
                    code_in_memory,
                    check_addresses,
                    debug,
                },
            };
            if output.is_some() && inputs.len() > 1 {
                bail!("error: -o takes a single input; use --out-dir for several");
            }
            let destination = |input: &PathBuf| match (&output, &out_dir) {
                (Some(file), _) => file.clone(),
                (None, Some(dir)) => {
                    dir.join(input.with_extension("luau").file_name().unwrap_or_default())
                }
                (None, None) => unreachable!("clap requires -o or --out-dir"),
            };
            let mut written = HashMap::new();
            for input in &inputs {
                let file = destination(input);
                if let Some(other) = written.insert(file.clone(), input) {
                    bail!(
                        "error: {} and {} would both be written to {}; build them into different directories",
                        other.display(),
                        input.display(),
                        file.display()
                    );
                }
            }
            if let Some(dir) = &out_dir {
                fs::create_dir_all(dir)
                    .with_context(|| format!("error: creating {}", dir.display()))?;
            }
            for input in &inputs {
                build(input, &destination(input), arch, &switches)?;
            }
            Ok(())
        }
    }
}

// The problems were already printed, so main only sets the exit code.
#[derive(Debug)]
struct Reported;

impl std::fmt::Display for Reported {
    fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
        f.write_str("build failed")
    }
}

impl std::error::Error for Reported {}

struct Switches {
    quiet: bool,
    json: bool,
    optimize: bool,
    comments: bool,
    symbols: Option<PathBuf>,
    machine: Machine,
}

fn build(input: &Path, output: &Path, arch: Arch, switches: &Switches) -> Result<()> {
    let start = Instant::now();
    let source = include::load(input)?;
    let program = match arch.compile(source.text(), &switches.machine) {
        Ok(mut program) => {
            source.settle(&mut program);
            program
        }
        Err(problems) => return Err(failed(input, arch, &source, &problems, switches.json)),
    };
    let name = input.file_name().unwrap_or_default().to_string_lossy();
    let mut options = lasm_codegen::Options {
        comments: switches.comments,
        ops_before: None,
        debug: switches.machine.debug,
    };
    let mut before = None;
    let mut optimized = program.clone();
    // The optimizer copies called blocks into their callers, which would hide calls from a debug build's ring.
    if switches.optimize && !switches.machine.debug {
        before = Some(lasm_codegen::emit(&program, &name, &options).len());
        options.ops_before = Some(lasm_codegen::op_count(&program));
        lasm_ir::opt::run(&mut optimized);
    }
    let text = lasm_codegen::emit(&optimized, &name, &options);
    fs::write(output, &text).with_context(|| format!("error: writing {}", output.display()))?;
    if let Some(path) = &switches.symbols {
        fs::write(path, symbols::elf(&program, arch))
            .with_context(|| format!("error: writing {}", path.display()))?;
    }
    if !switches.quiet {
        let before = before
            .map(|b| format!(" ({} before cleanup)", kilobytes(b)))
            .unwrap_or_default();
        eprintln!(
            "{} -> {}: {}, {}, {}, {}{before}, {} ms",
            input.display(),
            output.display(),
            count(program.sources.len(), "instruction"),
            count(optimized.blocks.len(), "block"),
            count(text.lines().count(), "line"),
            kilobytes(text.len()),
            start.elapsed().as_millis(),
        );
    }
    Ok(())
}

fn failed(
    input: &Path,
    arch: Arch,
    source: &include::Source,
    problems: &[Diagnostic],
    json: bool,
) -> anyhow::Error {
    let file = input.display().to_string();
    if json {
        print!(
            "{}",
            report::problems_json(&file, arch.name(), source, problems)
        );
    } else {
        let color = std::io::stderr().is_terminal() && std::env::var_os("NO_COLOR").is_none();
        let ignored = arch.ignored(source.text());
        eprint!(
            "{}",
            report::problems(&file, arch.name(), source, problems, ignored, color)
        );
    }
    Reported.into()
}

fn dump(
    input: &Path,
    source: &str,
    lowered: lasm_ir::Program,
    views: &[dump::View],
    only: Option<&str>,
    json: bool,
    optimize: bool,
) -> Result<()> {
    let mut program = lowered.clone();
    let mut passes = Vec::new();
    if optimize && views.contains(&dump::View::Passes) {
        lasm_ir::opt::run_observed(&mut program, &mut |name, p| {
            passes.push((name.to_string(), p.clone()));
        });
    } else if optimize {
        lasm_ir::opt::run(&mut program);
    }
    let only = match only {
        Some(label) => match dump::select(&program, label) {
            Ok(chosen) => Some(chosen),
            Err(message) if json => {
                println!(
                    "{{\"file\":{},\"arch\":\"{}\",\"error\":{}}}",
                    json::quote(&input.display().to_string()),
                    dump::arch_name(program.arch),
                    json::quote(message.trim_start_matches("error: "))
                );
                return Err(Reported.into());
            }
            Err(message) => {
                eprintln!("{message}");
                return Err(Reported.into());
            }
        },
        None => None,
    };
    let d = dump::Dump {
        file: &input.display().to_string(),
        lines: source.lines().count(),
        optimized: optimize,
        program: &program,
        lowered: &lowered,
        passes: &passes,
        only,
        color: std::io::stdout().is_terminal() && std::env::var_os("NO_COLOR").is_none(),
    };
    if json {
        print!("{}", dump::render_json(&d, views));
    } else {
        print!("{}", dump::render(&d, views));
    }
    Ok(())
}

fn count(n: usize, noun: &str) -> String {
    let plural = if n == 1 { "" } else { "s" };
    format!("{} {noun}{plural}", thousands(n))
}

fn kilobytes(bytes: usize) -> String {
    format!("{} KB", thousands(bytes.div_ceil(1024)))
}

fn thousands(n: usize) -> String {
    let digits = n.to_string();
    let mut out = String::new();
    for (i, c) in digits.chars().enumerate() {
        if i > 0 && (digits.len() - i).is_multiple_of(3) {
            out.push(',');
        }
        out.push(c);
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn counts_are_grouped_by_thousands() {
        assert_eq!(thousands(999), "999");
        assert_eq!(thousands(1180), "1,180");
        assert_eq!(thousands(1_234_567), "1,234,567");
        assert_eq!(count(1, "block"), "1 block");
        assert_eq!(kilobytes(1025), "2 KB");
    }
}
