// Rust Ownership Demo
// This program demonstrates the core concepts of ownership in Rust

fn main() {
    // Ownership example 1: Basic ownership transfer
    println!("=== Ownership Transfer Example ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2);
    
    // Ownership example 2: Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    
    // The following line would cause a compile error:
    // println!("{}", s3); // Error: value borrowed here after move
    
    let s4 = String::from("hello again");
    let s5 = calculate_length(s4); // s4 is moved to the function, but returned value is assigned to s5
    
    println!("s5: {}", s5);
    
    // Ownership example 3: Borrowing
    println!("\n=== Borrowing Example ===");
    let s6 = String::from("borrowed");
    let len = calculate_length_ref(&s6); // s6 is borrowed, not moved
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    
    // Mutable borrowing example
    println!("\n=== Mutable Borrowing Example ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7); // Pass a mutable reference
    println!("After modification: {}", s7);
    
    // Demonstrate that we can't have multiple mutable references
    // let r1 = &mut s7;
    // let r2 = &mut s7; // This would cause a compile error
    // println!("{}, {}", r1, r2);
    
    // But we can have multiple immutable references
    let r1 = &s7;
    let r2 = &s7;
    println!("r1: {}, r2: {}", r1, r2); // This is fine
    
    // Ownership example 4: Dangling references prevention
    println!("\n=== Dangling Reference Prevention ===");
    let s8 = no_dangle(); // This works because ownership is transferred
    println!("Returned string: {}", s8);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("The string '{}' was moved into this function.", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that takes ownership but returns it
fn calculate_length(s: String) -> String {
    let length = s.len();
    println!("The length of '{}' is {}.", s, length);
    s // Return ownership to the caller
}

// Function that borrows a string (immutable reference)
fn calculate_length_ref(s: &String) -> usize {
    s.len() // We can use s but don't own it
} // s goes out of scope here, but nothing happens since we don't own the value

// Function that borrows a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}

// Function that returns a new String to avoid dangling reference
fn no_dangle() -> String {
    let s = String::from("I won't dangle!");
    s // Return the String, moving ownership to the caller
}