// Rust所有权概念演示
fn main() {
    // 1. 基本的所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    // println!("{}", s1); // 这行如果取消注释会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    make_copy(x); // 基本数据类型实现了Copy trait，所以不会转移所有权
    println!("x is still available: {}", x); // x仍然可用

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移进函数，然后转移给s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然可用

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);

    // 6. 垂直作用域内的所有权
    println!("\n=== 垂直作用域内的所有权 ===");
    let s9;
    {
        let s10 = String::from("inner scope");
        s9 = s10; // 所有权转移给s9
    } // s10离开作用域，但其值的所有权已转移，所以不会被清理
    println!("s9 = {}", s9); // s9仍然有效
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域并被丢弃
}

// 函数复制值（适用于实现了Copy trait的类型）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以会被复制
}

// 函数返回值转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收到的所有权直接返回给调用者
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // s是引用，不拥有值的所有权，所以不会在离开作用域时被清理
}

// 修改通过可变引用传入的字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}