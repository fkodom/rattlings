In a clause, a type with a model is its model. Here that's a number, and a number has no field
`seconds`. The build's error says so of `self.now.seconds`: "projects from a record" means that
it reads a field, and `Stopwatch-Value` is the model's type, which is `ℕ` here.

`self.now` is already the number of seconds, so write `ensures { result ≡ self.now }`.
