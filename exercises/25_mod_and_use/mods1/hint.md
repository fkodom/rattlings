A module's items are private unless they are marked `pub`: only code inside the module can name
them. The error "`adult` is private" points at the calls in `main`, which stands outside
`tickets`.

Inside `mod tickets`, write `pub fn adult() -> u8` in place of `fn adult() -> u8`.
