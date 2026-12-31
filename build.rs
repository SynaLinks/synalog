// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! macOS refuses to link a library with undefined symbols, and the Python
//! extension's are defined by the interpreter that loads it. maturin passes
//! these arguments itself; a plain `cargo build` or `cargo test` needs them here.
fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    let macos = std::env::var("CARGO_CFG_TARGET_OS").is_ok_and(|os| os == "macos");
    if macos && std::env::var_os("CARGO_FEATURE_PYTHON").is_some() {
        println!("cargo:rustc-cdylib-link-arg=-undefined");
        println!("cargo:rustc-cdylib-link-arg=dynamic_lookup");
    }
}
