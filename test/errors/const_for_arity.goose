// error: fields requires 2, 3 or 4 binding(s)
struct S { a: i64 }
fn main() { const for <N, A, U, S, V> in fields<S> {} }
