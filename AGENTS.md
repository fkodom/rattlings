# Working on Rattlings

Rattlings is a community set of small exercises for learning Rattle, modeled on Rustlings. Rattle is a Rust-like language whose contracts and proofs are written in AnTT, a proof assistant. Neither is Rust, Lean or Agda, so read the matching skill before you write any.

| To write | Read |
|---|---|
| Rattle code, contracts or proofs (`.rt` files, `specs/`, `proofs/`) | [.agents/skills/rattle/SKILL.md](.agents/skills/rattle/SKILL.md), then the one below |
| AnTT definitions or proofs (`.antt` files) | [.agents/skills/antt/SKILL.md](.agents/skills/antt/SKILL.md) |

The skills refer to files in a checkout of [anthropics/rattle](https://github.com/anthropics/rattle) whose root is `$RATTLE_HOME`. The `rattle` skill's paths start there, and the `antt` skill's `ANTT` is `$RATTLE_HOME/antt`. If `RATTLE_HOME` isn't set, ask the user where their checkout is, or clone one and set it. Its docs need no build, but checking or running code needs the compiler at `$RATTLE_HOME/rattle/build/rattle`, which takes hours to [build from source](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source). Check for it before you start that.

## Rules

- Find Rattle only through `RATTLE_HOME`. Don't write a path to it, absolute or relative, into this repository.
- Write for learners who are new to Rattle. Mention Rust where it helps, but don't assume they know it.
- An exercise or solution counts as correct only once that compiler has checked it. Say so when it hasn't.
- Don't edit `.agents/skills/`: it is copied from Rattle, and [its README](.agents/skills/README.md) says how to update it. `.claude/skills/` only holds links to it, for Claude Code.
