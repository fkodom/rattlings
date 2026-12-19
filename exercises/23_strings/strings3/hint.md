A range in square brackets has to lie within the text, and each of its ends has to be on a
character boundary. The goal `index-requires` asks for a proof of that, and a test when the
program runs gives the build the fact that it needs.

Write `if text.is_char_boundary(at) { &text[..at] } else { text }` as the function's body.
