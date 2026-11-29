// error: cannot pop xs while r is still used: it may hold a reference or slice into it (§5.1)
fn main() {
    var xs: i64[>..] = [1, 2];
    let r = &xs[1];
    defer { print(r); }
    defer { xs.pop(); xs.push(888); }
}
