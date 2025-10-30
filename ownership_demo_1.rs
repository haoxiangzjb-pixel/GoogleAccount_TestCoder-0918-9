// Rust Ownership Demonstration
// This code shows the core concepts of Rust's ownership system

fn main() {
    // Ownership concept 1: Each value has a single owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Ownership concept 2: Moving ownership (not copying)
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // Ownership concept 3: Functions take ownership
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("s3: {}", s3); // This would cause a compile error!

    // Ownership concept 4: Functions can return ownership
    let s4 = gives_ownership();
    println!("s4 (returned from function): {}", s4);

    // Ownership concept 5: References (borrowing)
    let s5 = String::from("borrowed");
    let len = calculate_length(&s5); // &s5 creates a reference to s5
    println!("The length of '{}' is {}", s5, len);

    // Mutable borrowing example
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change_string(&mut s6); // &mut allows mutable borrowing
    println!("After mutation: {}", s6);

    // Demonstrating scope and automatic deallocation
    {
        let s7 = String::from("scoped");
        println!("s7: {}", s7);
        // s7 goes out of scope here and is automatically deallocated
    } // s7 is no longer accessible here
}

// Function that takes ownership of a string
fn takes_ownership(some_string: String) {
    println!("This function took ownership of: {}", some_string);
    // some_string will be dropped (deallocated) when this function ends
}

// Function that gives ownership back to the caller
fn gives_ownership() -> String {
    let some_string = String::from("I'm being returned");
    some_string // Ownership is transferred to the caller
}

// Function that borrows a reference to calculate length
fn calculate_length(s: &String) -> usize {
    s.len() // We can read s but we don't own it
} // s is a reference, so nothing is dropped here

// Function that mutably borrows a string to change it
fn change_string(s: &mut String) {
    s.push_str(", world!"); // We can modify s because it's a mutable reference
}