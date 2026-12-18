The build's error names a goal that starts with `nonzero_div`: it asks for a proof that
`children` isn't 0, and a parameter can be any number of its type.

Inside the `else` block of `if children == 0 { 0 } else { .. }`, the build knows that
`children` isn't 0. Divide there.
