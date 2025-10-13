fn main() {
    // 1. 基本所有权转移示例
    println!("--- 基本所有权转移 ---");
    let s1 = String::from("hello");
    let s2 = s1; // s1 的所有权被移动到 s2
    // println!("{}", s1); // 这行会报错，因为 s1 不再有效
    println!("s2 = {}", s2);

    // 2. 函数所有权转移示例
    println!("\n--- 函数所有权转移 ---");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 的所有权被移动到函数内部
    // println!("{}", s3); // 这行会报错，因为 s3 不再有效

    let x = 5;
    makes_copy(x); // x 是 Copy 类型，会被复制，原值依然有效
    println!("x is still valid: {}", x); // 这行可以正常执行

    // 3. 函数返回值和作用域示例
    println!("\n--- 函数返回值和作用域 ---");
    let s4 = gives_ownership(); // 函数返回一个值，所有权被移动到这里
    println!("s4 received ownership: {}", s4);

    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // 传入一个值，并返回一个值
    // s5 在传入函数时已经失效
    println!("s6 received and returned ownership: {}", s6);

    // 4. 引用和借用示例
    println!("\n--- 引用和借用 ---");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 将 s7 的引用传递给函数
    println!("The length of '{}' is {}.", s7, len); // s7 仍然有效，因为只是借用了它的引用

    // 5. 可变引用示例
    println!("\n--- 可变引用 ---");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递一个可变引用
    println!("After change: {}", s8);
}

fn takes_ownership(some_string: String) { // some_string 进入作用域
    println!("{}", some_string);
} // some_string 离开作用域并被丢弃

fn makes_copy(some_integer: i32) { // some_integer 进入作用域
    println!("{}", some_integer);
} // some_integer 离开作用域，因为 i32 是 Copy 类型，所以它被简单地复制，没有被移动

fn gives_ownership() -> String { // 函数获取一个 String 并将其返回给调用者
    let some_string = String::from("hello");
    some_string // some_string 被返回，所有权被移动到调用者
}

fn takes_and_gives_back(a_string: String) -> String { // 获取一个 String
    a_string // 返回 String 的所有权
}

fn calculate_length(s: &String) -> usize { // s 是一个对 String 的引用
    s.len() // 引用 s 不获取所有权，所以 s 不会被丢弃
} // s 离开作用域，但它不拥有引用对象的所有权，所以什么都不会发生

fn change(some_string: &mut String) { // 获取一个可变引用
    some_string.push_str(", world"); // 修改引用的对象
} // 可变引用离开作用域