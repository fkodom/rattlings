A method stands inside its type's `impl` block, and its first parameter is `&self`. The build
says for each test that `Rectangle` has no method `longer_side` in scope, so write one there:
`pub fn longer_side(&self) -> u8 { .. }`.

Its body can be `if self.width > self.height { self.width } else { self.height }`.
