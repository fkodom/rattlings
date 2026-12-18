An enum's definition lists its variants, and a `match` needs an arm for each of them.

Add the line `Yellow,` to the enum. The build's error then says that the `match` doesn't cover
`Light::Yellow`, so add the arm `Light::Yellow => 5,` to it.
