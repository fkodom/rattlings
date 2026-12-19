A text in double quotes is a `&str`, which is only lent and can't grow. A `String` owns its
text and can.

Make the first line of the body `let mut greeting = String::from("Hello, ");`.
