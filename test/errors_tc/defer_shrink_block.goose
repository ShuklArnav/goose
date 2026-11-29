// error: cannot let a returned reference or slice into xs outlive a defer that may shrink it (§5.1, §6.6)
fn main() {
	var xs: i64[>..] = [1, 2];
	let r: i64& .= block {
		defer { xs.pop(); xs.push(777); }
		break xs[1];
	};
	print(r);
}
