A struct's definition lists its fields, each as `name: type,`. Making a value gives every
field, each as `name: value`. The build's error says that `Rectangle` has no visible field
`height`. It has no such field at all yet.

Add the line `height: u8,` to the struct, and write `Rectangle { width: 3, height: 4 }` in `main`.
