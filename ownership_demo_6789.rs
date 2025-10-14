// Rust 所有权演示

fn main() {
    // 1. 变量绑定和所有权的获得
    let s1 = String::from("hello"); // s1 拥有这个字符串
    println!("s1: {}", s1);

    // 2. 移动语义 (Move)
    // 当我们将 s1 赋值给 s2 时，s1 的所有权被移动到 s2
    // s1 从此不再有效，如果我们尝试使用 s1，编译器会报错
    let s2 = s1;
    // println!("s1: {}", s1); // 这一行会报错！
    println!("s2: {}", s2);

    // 3. 克隆 (Clone)
    // 如果我们想让 s1 和 s3 都拥有相同的数据，我们需要克隆它
    let s3 = s2.clone();
    println!("s2: {}, s3: {}", s2, s3);

    // 4. 函数和所有权
    // 将 s3 传递给函数会将其所有权移入函数
    takes_ownership(s3);

    // s3 在这里不再有效
    // println!("{}", s3); // 这一行会报错！

    // 5. 传递值和返回值
    // 变量可以被函数获取所有权，然后通过返回值将所有权移回
    let s4 = String::from("world");
    let s5 = gives_ownership(s4); // s4 的所有权被移入 gives_ownership，然后所有权被移回给 s5
    println!("s5: {}", s5);

    // 6. 借用 (Borrowing)
    // 我们可以借用一个值的引用，而不是获取其所有权
    let len = calculate_length(&s5); // 传递 s5 的引用
    println!("The length of '{}' is {}.", s5, len); // s5 仍然有效，因为它的所有权没有被移动
}

// 这个函数获取一个 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

// 这个函数获取一个 String 的所有权，然后返回它，将所有权移回
fn gives_ownership(some_string: String) -> String {
    // some_string 在这里被返回，所有权移交给调用者
    some_string
}

// 这个函数接收一个字符串切片的引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    // &s 是一个指向 String 的引用
    s.len() // len() 不需要获取所有权，只需读取数据
    // s 的引用在这里离开作用域，但它指向的数据不会被释放
    // 因为它并不拥有该数据
}