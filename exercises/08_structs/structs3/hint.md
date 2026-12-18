In a clause, `result.width` is a field of the struct that a function gives back, and
`self.now.height` is a field of the value that a method is called on. The build's error names
`main`'s goal `returns`: `turned`'s contract says nothing about the new width.

    ensures { (result.width ≡ self.now.height) × (result.height ≡ self.now.width) }
