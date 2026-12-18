A client's proof has only the contracts of what it calls. `app` learns that `new` gives 0 cars,
and that each `enter` adds at most one. That allows 0, 1 or 2 cars, so `result ≡ 2` doesn't
follow.

In `parking/src/lib.rt`, make `enter` say how many there are:
`ensures { self.new ≡ self.old + 1 }`.
