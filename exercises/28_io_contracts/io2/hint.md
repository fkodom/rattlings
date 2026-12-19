A claim about a program that reads its arguments rests on a spec: a function from the list of
arguments to the text that the program should print. That list starts with the program's own
path, so the name is its second value.

In `specs/Lib.antt`, above the line `greeting _ = []`, add the line
`greeting (_ ∷ name ∷ _) = hello ++ name ++ [ 10 ]`.
