// Rust 所有权演示

fn main() {
    // 1. 所有权转移 (Move)
    println!("--- 所有权转移 ---");
    let s1 = String::from("hello");
    let s2 = s1; // s1 的所有权转移给 s2，s1 不再有效

    // println!("{}", s1); // 这行代码会报错！因为 s1 已经被移动

    println!("s2 = {}", s2);

    // 2. 克隆 (Clone)
    println!("\n--- 克隆 ---");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建 s3 的深拷贝，s3 和 s4 都有效

    println!("s3 = {}", s3);
    println!("s4 = {}", s4);

    // 3. 函数传参与返回
    println!("\n--- 函数传参与返回 ---");
    let s5 = String::from("Rust");
    println!("main 函数中 s5 的值: {}", s5);

    let len = calculate_length(s5); // s5 的所有权转移到函数 calculate_length
    // println!("main 函数中 s5 的值: {}", s5); // 这行代码会报错！因为 s5 已经被移动

    println!("字符串的长度是: {}", len);

    let s6 = String::from("Ownership");
    println!("main 函数中 s6 的值: {}", s6);

    let (s7, len2) = calculate_length_v2(s6); // 通过元组将所有权返回给 main
    println!("main 函数中 s7 的值: {}", s7);
    println!("字符串的长度是: {}", len2);
}

// 函数获取所有权，并消费这个值
fn calculate_length(s: String) -> usize {
    s.len()
    // s 在这里离开作用域并被丢弃
}

// 函数获取所有权，然后将所有权和值一起返回
fn calculate_length_v2(s: String) -> (String, usize) {
    let length = s.len();
    (s, length) // 返回元组，将所有权归还给调用者
}