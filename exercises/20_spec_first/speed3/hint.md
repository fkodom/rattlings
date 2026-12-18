A caller's proof rests on the text of its callees' contracts. So a fast version can stand in
for a plain one only if it has the same contract, and then no caller's proof has to change.

Give `all_below_fast` the clause `ensures { result ≡ specs.all_below limit items.now }`.
