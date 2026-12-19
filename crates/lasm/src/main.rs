use std::fs;
use std::io::IsTerminal;
use std::path::{Path, PathBuf};
use std::process::ExitCode;
use std::time::Instant;

use anyhow::{Context, Result, bail};
use clap::{Parser, Subcommand, ValueEnum};

mod report;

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
        /// Print build errors as JSON on stdout.
        #[arg(long)]
        json: bool,
    },
}

#[derive(Clone, Copy, ValueEnum)]
enum FloatAbi {
    #[value(name = "ilp32")]
    Soft,
    #[value(name = "ilp32d")]
    Double,
}

#[derive(Clone, Copy, ValueEnum)]
enum Arch {
    Riscv,
    #[value(name = "x86-64", alias = "x86_64")]
    X86_64,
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
    let Command::Build {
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
        json,
    } = cli.command;
    let switches = Switches {
        quiet,
        json,
        optimize: !no_opt,
        comments: !no_comments,
        check_addresses,
        debug,
        float_abi: float_abi.map(|abi| match abi {
            FloatAbi::Soft => lasm_riscv::FloatAbi::Soft,
            FloatAbi::Double => lasm_riscv::FloatAbi::Double,
        }),
    };
    if output.is_some() && inputs.len() > 1 {
        bail!("error: -o takes a single input; use --out-dir for several");
    }
    if let Some(dir) = &out_dir {
        fs::create_dir_all(dir).with_context(|| format!("error: creating {}", dir.display()))?;
    }
    for input in &inputs {
        let destination = match (&output, &out_dir) {
            (Some(file), _) => file.clone(),
            (None, Some(dir)) => {
                dir.join(input.with_extension("luau").file_name().unwrap_or_default())
            }
            (None, None) => unreachable!("clap requires -o or --out-dir"),
        };
        build(input, &destination, arch, &switches)?;
    }
    Ok(())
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
    check_addresses: bool,
    debug: bool,
    float_abi: Option<lasm_riscv::FloatAbi>,
}

fn build(input: &Path, output: &Path, arch: Arch, switches: &Switches) -> Result<()> {
    let start = Instant::now();
    let source =
        fs::read_to_string(input).with_context(|| format!("error: reading {}", input.display()))?;
    let program = match arch {
        Arch::Riscv => lasm_riscv::compile_report(&source, switches.float_abi),
        Arch::X86_64 => lasm_x86::compile_report(&source, switches.check_addresses),
    };
    let program = match program {
        Ok(program) => program,
        Err(problems) => {
            let file = input.display().to_string();
            let arch = match arch {
                Arch::Riscv => "riscv32",
                Arch::X86_64 => "x86-64",
            };
            if switches.json {
                print!("{}", report::problems_json(&file, arch, &problems));
            } else {
                let color =
                    std::io::stderr().is_terminal() && std::env::var_os("NO_COLOR").is_none();
                eprint!(
                    "{}",
                    report::problems(&file, arch, &source, &problems, color)
                );
            }
            return Err(Reported.into());
        }
    };
    let name = input.file_name().unwrap_or_default().to_string_lossy();
    let mut options = lasm_codegen::Options {
        comments: switches.comments,
        ops_before: None,
        debug: switches.debug,
    };
    let mut before = None;
    let mut optimized = program.clone();
    // The optimizer copies called blocks into their callers, which would hide calls from a debug build's ring.
    if switches.optimize && !switches.debug {
        before = Some(lasm_codegen::emit(&program, &name, &options).len());
        options.ops_before = Some(lasm_codegen::op_count(&program));
        match arch {
            Arch::Riscv => lasm_riscv::optimize(&mut optimized),
            Arch::X86_64 => lasm_x86::optimize(&mut optimized),
        }
    }
    let text = lasm_codegen::emit(&optimized, &name, &options);
    fs::write(output, &text).with_context(|| format!("error: writing {}", output.display()))?;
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
