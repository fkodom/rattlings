An enum's definition lists its variants, and a `match` needs an arm for each of them.

The build's first error says that this type has no member `Yellow`, so add the line `Yellow,`
to the enum. Its next error says that the `match` doesn't cover `Light::Yellow`, so add the
arm `Light::Yellow => 5,` to it.
