`main`'s `ensures io` rests on `print`'s, since a caller knows only a contract. In a function
other than `main`, `io.new` is the list of the program's calls when the function returns.

Below `print`'s `always io`, add `ensures io { result ≡ 0 → specs.Behind text.now io.new [] }`.
The build then refuses the body, which gives back 0 even if the write failed. Replace its two
lines by `match io::write_all(OUTPUT, text) { Ok(()) => 0, Err(_) => 1 }`.
