A rule set lists the laws that the default tactic may use, and `auto` has none about `++`.

In `proofs/Lib.antt`, add the line `from std.List use append-nil, append_assoc`, and make the
last line `pub ruleset default_tactic = (auto, append-nil, append_assoc)`.
