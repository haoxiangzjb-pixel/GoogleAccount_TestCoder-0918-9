# Rust Ownership Demo

This repository contains a Rust program demonstrating the core concepts of ownership in Rust.

## Files

- `ownership_demo_1.rs`: Rust code demonstrating ownership concepts

## About Rust Ownership

This code demonstrates the following Rust ownership concepts:

1. **Ownership Transfer**: How values are moved between variables
2. **Function Ownership**: How ownership is transferred when passing values to functions
3. **Borrowing**: How to use references without taking ownership
4. **Mutable Borrowing**: How to modify data through mutable references
5. **Dangling References Prevention**: How Rust prevents dangling references at compile time

## How to Run

To run this code, you need to have Rust installed on your system. If you don't have Rust installed, you can install it by following the instructions at https://www.rust-lang.org/tools/install

Once Rust is installed, run the following commands:

```bash
rustc ownership_demo_1.rs
./ownership_demo_1  # On Unix/Linux/macOS
# or
ownership_demo_1.exe  # On Windows
```

Alternatively, you can create a new Cargo project and place the code in `src/main.rs`:

```bash
cargo new ownership_demo
cd ownership_demo
# Replace src/main.rs with the content of ownership_demo_1.rs
cargo run
```