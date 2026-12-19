Reading the text that `to_string` wrote gives the same number back. The default tactic can't
find that out by itself, but the library has proved it, as the lemma `natural_round_trip`.

In `proofs/Lib.antt`, add the line
`from Rattle.core.specs.Lemmas.Numbers.Decimal use natural_round_trip`, and make the last line
`pub ruleset default_tactic = (auto, natural_round_trip)`.
