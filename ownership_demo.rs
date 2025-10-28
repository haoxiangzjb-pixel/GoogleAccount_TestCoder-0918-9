// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1不再有效
    println!("s2: {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数中
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移

    let x = 5;
    make_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x); // x仍然可用

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，然后返回值的所有权转移给s6
    // println!("{}", s5); // 这行会报错，因为s5的所有权已转移
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然可用

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 使用可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（注释掉，因为这会产生编译错误）
    // println!("\n=== 悬垂引用（演示编译错误）===");
    // let reference_to_nothing = dangle(); // 这会产生编译错误
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
} // some_string在这里离开作用域并被丢弃

// Copy类型的值会被复制而不是移动
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
} // some_integer在这里离开作用域，但因为是Copy类型，所以没有问题

// 函数返回值的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权转移给调用者
}

// 接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只是借用
} // 引用离开作用域，但不释放引用指向的值

// 使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
} // 可变引用离开作用域

// 这个函数会产生编译错误（悬垂引用）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s // 尝试返回一个指向被销毁值的引用
} // s离开作用域，值被销毁，返回的引用将指向无效内存
*/