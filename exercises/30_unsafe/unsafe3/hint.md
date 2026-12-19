A safe function can hold unsafe code, if it proves by itself what that code requires. Here a
test of the index does that, so the callers of `checked_byte_at` need no `unsafe` and no proof.

Replace the body's last line with
`if index < bytes.len() { Some(unsafe { byte_at(bytes, index) }) } else { None }`.
