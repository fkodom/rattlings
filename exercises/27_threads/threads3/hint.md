A thread that holds a lock may take only locks of a lower level. `revert` takes `shown`, of
level 1, and then `draft`, of level 2, so the build can't prove the goal `lock-draft-ends`.

In `revert`, put the line `let mut draft = tag.draft.lock();` above the line
`let shown = tag.shown.lock();`, so that it locks `draft` first, as `publish` does.
