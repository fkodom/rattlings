A `&mut self` method says what it changes with `self.old`, the value before the call, and
`self.new`, the value after it. For a `Stopwatch` both are numbers, since that's its model.

Add this line below the `requires` of `tick`: `ensures { self.new ≡ self.old + 1 }`
