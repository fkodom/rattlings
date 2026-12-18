# Vendored agent skills

`antt/` and `rattle/` are unmodified copies of the [Agent Skills](https://agentskills.io) that ship with [Rattle](https://github.com/anthropics/rattle/tree/main/skills), taken from commit [`3237c14`](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56/skills) (2026-12-17). They are licensed under the Apache License 2.0, unlike the rest of Rattlings: see [LICENSE](LICENSE) and [NOTICE](NOTICE) in this folder.

| Skill | Use it to write |
|---|---|
| [`rattle`](rattle/SKILL.md) | Rattle code, contracts and proofs (`.rt` files, `specs/`, `proofs/`) |
| [`antt`](antt/SKILL.md) | AnTT definitions and proofs (`.antt` files) |

Paths inside the skills point into Rattle's repository, whose root is `$RATTLE_HOME`: the `rattle` skill's start there, and the `antt` skill's start at `$RATTLE_HOME/antt`.

## Updating

Keep the skills unmodified, so that updating stays a copy. Put guidance that is specific to Rattlings in [AGENTS.md](../../AGENTS.md) instead. From the root of Rattlings:

```sh
git -C "$RATTLE_HOME" pull
rm -rf .agents/skills/antt .agents/skills/rattle
cp -r "$RATTLE_HOME/skills/antt" "$RATTLE_HOME/skills/rattle" .agents/skills/
cp "$RATTLE_HOME/LICENSE" "$RATTLE_HOME/NOTICE" .agents/skills/
```

Then update the commit above to `git -C "$RATTLE_HOME" rev-parse HEAD`.
