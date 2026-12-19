The model turns the fields into the number that contracts speak of. With the free places
stored, the cars are the rest of the 10: `ghost Garage = { λ free. 10 - free };`. That alone
settles `new` and `cars`.

A car that enters takes one free place, so the body of `enter` is `self.free -= 1;`. Its
`requires` says that fewer than 10 cars are inside, so a place is free and the subtraction is
safe.
