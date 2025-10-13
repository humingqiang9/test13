fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    // Example 1: Basic ownership transfer (move)
    println!("--- Example 1: Ownership Transfer (Move) ---");
    let s1 = String::from("hello");
    println!("Initial owner s1: {}", s1);

    // Ownership of the value "hello" moves from s1 to s2.
    // s1 is no longer valid after this point.
    let s2 = s1; // This is a move, not a copy.
    // println!("s1 after move: {}", s1); // This would cause a compile-time error!

    println!("Value now owned by s2: {}", s2);
    println!("s1 is no longer accessible.\n");

    // Example 2: Cloning to avoid move
    println!("--- Example 2: Cloning to Avoid Move ---");
    let s3 = String::from("world");
    println!("Original value in s3: {}", s3);

    // To create a new independent copy, we use the clone() method.
    let s4 = s3.clone();
    println!("Cloned value in s4: {}", s4);
    println!("Original value in s3 still exists: {}", s3); // This is now valid.
    println!("Both s3 and s4 are valid and own different copies.\n");

    // Example 3: Ownership and functions
    println!("--- Example 3: Ownership and Functions ---");
    let s5 = String::from("Rust");
    println!("String s5 before function call: {}", s5);

    // The function takes ownership of the value.
    take_ownership(s5);
    // println!("s5 after function call: {}", s5); // s5 is no longer valid here.

    let x = 5; // i32 is a Copy type, so it behaves differently.
    println!("Integer x before function call: {}", x);
    make_copy(x); // x is copied, not moved.
    println!("Integer x after function call: {}", x); // x is still valid here.
    println!("");

    // Example 4: Returning values and scope
    println!("--- Example 4: Returning Values and Scope ---");
    let s6 = gives_ownership(); // Function returns ownership.
    println!("Value received by s6: {}", s6);

    let s7 = String::from("scope demo");
    println!("Value in s7 before function: {}", s7);
    let s8 = takes_and_gives_back(s7); // s7 is moved into the function, s8 receives the returned ownership.
    // println!("s7 after function: {}", s7); // s7 is no longer valid.
    println!("Value received by s8: {}", s8);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // `some_string` goes out of scope here and `drop` is called.
    // The memory is freed.
}

// Function that works with a Copy type
fn make_copy(some_integer: i32) {
    println!("Function received a copy of integer: {}", some_integer);
    // `some_integer` goes out of scope, but nothing special happens for Copy types.
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // The ownership of `some_string` is moved to the calling function.
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    println!("Function took ownership of: {}", a_string);
    a_string // The ownership is returned to the calling function.
}