In a clause, a type with a model is its model. Here that's a number, and a number has no field
`seconds`. That is what the build's error says of `self.now.seconds`.

`self.now` is already the number of seconds, so write `ensures { result ≡ self.now }`.
