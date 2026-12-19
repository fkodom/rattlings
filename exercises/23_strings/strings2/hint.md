To a clause, a `String` is the list of its bytes, and a `&str` such as `text` is that list as
`text.now`. Below `exclaim`'s header, write `ensures { result ≡ text.now ++ [ 33 ] }`, with the
body's `{` on the line after it.

Then only `main`'s goal `returns` is open. `len` counts bytes, and `é` takes two of them, so
"café!" has 6. Make the claim `ensures { result ≡ 6 }`.
