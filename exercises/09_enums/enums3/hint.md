In a clause, the variant `Light::Green` is written `types.Green`. The build's error names
`main`'s goal `returns`: `next`'s contract tells it that the light is green, but `seconds`
promises nothing about a green light.

Add `ensures { light ≡ types.Green → result ≡ 45 }` between `seconds`'s header and its body.
