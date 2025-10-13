// Rust 所有权演示

fn main() {
    // 1. 变量绑定和所有权的转移
    println!("--- 所有权转移 ---");
    {
        let s1 = String::from("hello"); // s1 拥有字符串 "hello"
        println!("s1: {}", s1);

        let s2 = s1; // 所有权从 s1 转移到 s2
        // println!("s1: {}", s1); // 这一行会报错！因为 s1 不再有效
        println!("s2: {}", s2);
    } // s2 在这里离开作用域并被释放

    // 2. 函数调用和所有权
    println!("\n--- 函数调用与所有权 ---");
    {
        let s3 = String::from("world");
        println!("调用函数前 s3: {}", s3);

        takes_ownership(s3); // s3 的所有权被移动到函数内部

        // println!("调用函数后 s3: {}", s3); // 这一行会报错！因为 s3 不再有效
    }

    // 3. 返回值和所有权
    println!("\n--- 返回值与所有权 ---");
    {
        let s4 = gives_ownership(); // 函数返回一个值，所有权被移动给 s4
        println!("gives_ownership 返回后 s4: {}", s4);

        let s5 = String::from("Rust");
        println!("调用函数前 s5: {}", s5);
        let s6 = takes_and_gives_back(s5); // s5 被移动进函数，然后所有权又被移动出来赋给 s6
        // println!("调用函数后 s5: {}", s5); // 这一行会报错！因为 s5 不再有效
        println!("takes_and_gives_back 返回后 s6: {}", s6);
    }
}

// 这个函数获取一个 String 的所有权
fn takes_ownership(some_string: String) {
    println!("在函数内部接收到: {}", some_string);
    // some_string 在这里离开作用域并被释放
}

// 这个函数创建一个 String 并将其所有权返回
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // some_string 的所有权被返回
}

// 这个函数获取一个 String 的所有权，然后又将其返回
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string 被原样返回，所有权也随之转移
}