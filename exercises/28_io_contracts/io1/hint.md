`main` makes a system call, so it needs a clause about IO. That is `always io`: a claim which
holds of the log after each call.

Put `always io { specs.Own (specs.Printing specs.line) io.log }` on a line of its own, between
`fn main() -> u8` and the `{` of its body.
