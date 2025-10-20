use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new user
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a "random" filename using current time in milliseconds
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let timestamp = duration.as_millis();
    let random_filename = format!("user_data_{}.txt", timestamp);
    
    // Format the user data as a string
    let user_data = format!("User {{ name: \"{}\", age: {} }}", user.name, user.age);
    
    // Write the user data to the file
    let mut file = File::create(&random_filename).expect("Unable to create file");
    file.write_all(user_data.as_bytes()).expect("Unable to write to file");
    
    println!("User data saved to file: {}", random_filename);
    println!("User details - Name: {}, Age: {}", user.name, user.age);
}