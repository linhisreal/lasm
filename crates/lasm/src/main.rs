use std::fs;
use std::path::{Path, PathBuf};
use std::process::ExitCode;

use anyhow::{Context, Result, bail};
use clap::{Parser, Subcommand, ValueEnum};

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
    },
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
            eprintln!("{err:#}");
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
    } = cli.command;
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
        build(input, &destination, arch)?;
    }
    Ok(())
}

fn build(input: &Path, output: &Path, arch: Arch) -> Result<()> {
    let source =
        fs::read_to_string(input).with_context(|| format!("error: reading {}", input.display()))?;
    let program = match arch {
        Arch::Riscv => lasm_riscv::compile(&source),
        Arch::X86_64 => lasm_x86::compile(&source),
    }
    .map_err(|d| {
        anyhow::anyhow!(
            "{}:{}:{}: error: {}",
            input.display(),
            d.line,
            d.col,
            d.message
        )
    })?;
    let name = input.file_name().unwrap_or_default().to_string_lossy();
    let options = lasm_codegen::Options {
        comments: true,
        ops_before: None,
    };
    fs::write(output, lasm_codegen::emit(&program, &name, &options))
        .with_context(|| format!("error: writing {}", output.display()))
}
