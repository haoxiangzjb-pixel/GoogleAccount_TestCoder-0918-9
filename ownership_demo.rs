// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1 拥有这个字符串
        println!("s1: {}", s1);
        
        let s2 = s1;  // s1 的值被移动到 s2，s1 不再有效
        // println!("s1: {}", s1);  // 这行会报错，因为 s1 已经被移动了
        println!("s2: {}", s2);
    }  // s2 在这里被丢弃

    // 2. 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    {
        let s = String::from("hello");
        takes_ownership(s);  // s 的值被移动到函数中
        // println!("{}", s);  // 这行会报错，因为 s 已经被移动了
        
        let x = 5;
        makes_copy(x);  // i32 实现了 Copy trait，所以这里是复制而不是移动
        println!("x is still available: {}", x);  // 这行可以正常工作
    }

    // 3. 返回值和作用域
    println!("\n=== 返回值和作用域示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = gives_ownership();  // 函数返回值的所有权被移动给 s2
        let s3 = takes_and_gives_back(s1);  // s1 被移动到函数，然后返回值被移动给 s3
        
        println!("s2: {}", s2);
        println!("s3: {}", s3);
    }

    // 4. 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    {
        let s1 = String::from("hello");
        let len = calculate_length(&s1);  // 传递 s1 的引用，不转移所有权
        println!("The length of '{}' is {}.", s1, len);  // s1 仍然有效
        
        // 可变引用示例
        let mut s = String::from("hello");
        println!("Before change: {}", s);
        change(&mut s);  // 传递可变引用
        println!("After change: {}", s);
    }
}

// 这个函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里被丢弃
}

// 这个函数接收一个 Copy 类型，所以不会获取所有权
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里被复制，所以原值仍然有效
}

// 这个函数返回一个值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权被转移给调用者
}

// 这个函数接收一个值并返回它，转移所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回参数的所有权给调用者
}

// 这个函数接收一个引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 返回字符串长度，s 是引用，不获取所有权
}

// 这个函数接收一个可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");  // 修改引用的值
}