A clause such as `result ≡ Ok each → ..` speaks of one case only, so a contract needs one for
each case. The open goal is `returns` in `share_among`, whose `Err` arm nothing yet rules out.

Below the first clause of `share`, add `ensures fails { result ≡ Err types.NoPeople → people ≡ 0 }`.
`share_among` requires `0 < people`, so the build can then prove that the arm never runs.
