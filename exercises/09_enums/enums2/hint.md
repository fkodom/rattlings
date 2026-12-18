A pattern names every value that its variant holds, in order. The build's error says that
this pattern should have 2 parts.

Write the arm as
`Shape::Rectangle(width, height) => if width > height { width } else { height },`.
