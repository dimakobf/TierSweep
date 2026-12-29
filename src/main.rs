//! `TierSweep` command-line entry point.
//!
//! No features yet: the binary only reports its name and version, so the build,
//! lint, test and exe-size gates have something real to run against.

/// Prints the tool name and version.
fn main() {
    println!("{} {}", env!("CARGO_PKG_NAME"), env!("CARGO_PKG_VERSION"));
}
