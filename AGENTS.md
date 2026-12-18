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

## Course design

The outline is [in the README](README.md#the-course). The maintainer agreed to it and to these on 2026-12-18:

- **Plain Rattle from exercise 1**: No `#![dialect(Rust)]`. Each exercise sets the default tactic in its `proofs/Lib.antt`, so the early chapters need no handwritten proofs.
- **An exercise is a crate**: `exercises/NN_chapter/NAME/` holds `src/`, and `specs/` and `proofs/` once it needs them. `solutions/` mirrors that tree, and each exercise has a hint.
- **Passing**: An exercise passes when its verified build succeeds and its `#[test]` functions pass. As handed to the learner, it has to fail.
- **The runner**: A Bash script, `./rattlings`, with `next`, `check NAME`, `hint NAME`, `list` and `reset NAME`. Watch mode comes later.
- **Size**: Three or four exercises in each chapter, about 75 in all, and a few quizzes.
- **Chapter 00** includes a `main` with a one-line claim about its exit status, which Part 3 returns to.
- **Chapter 19** gives the learner a program's IO contract and has them complete the program.
- **Chapter 21** has a kind of exercise of its own: strengthen a contract until a planted bug no longer proves.
- **Models for Part 3**, under `$RATTLE_HOME/rattle`: `tests/programs/set` for 18, `tests/programs/inputs/echo` and `tests/programs/cat` for 19, `examples/exprc` for 20, and `docs/THREAT_MODEL_DETAILS.md` with the "must not prove" variants of `tests/programs/README.md` for 21.
- **Git**: One commit for each chapter, pushed to `main`.

## Bazel and the toolchain

These come from reading Rattle's files at commit `3237c14`. None has been run yet.

- **One module**: Rattlings is to be one Bazel module at its root, with each exercise a package. `MODULE.bazel` can't read `RATTLE_HOME`, so the runner passes `--override_module=rattle=$RATTLE_HOME/rattle`. `tests/outside` there is the example of another module.
- **The Rust toolchain**: Bazel builds AnTT's checker with rules_rust, which reads only the root module's settings. So our `MODULE.bazel` has to repeat the `rust.toolchain(..)` of Rattle's, and our `.bazelrc` its options.
- **The compiler is one file**: The rules run `$RATTLE_HOME/rattle/build/rattle`, which is statically linked. Copying that file into a checkout of the same commit stands in for `./bootstrap.sh`.
- **Prechecked proofs**: `--define checked=record` packs the proof results of the logic and the library into `build/checked/*.tar`, and `--define checked=take` copies them from there in place of checking again. They are trusted, and their keys hash the compiler and every input. See `bazel/checked.bzl`.
- **Memory**: `bazel/proofs.bzl` measures about 4.4 GB for the theorem of a 3,000-line crate. What a small exercise takes isn't known yet.

## Status on 2026-12-18

No exercise is written, and the compiler hasn't been built anywhere that we can use. The next steps are:

1. Build the compiler once on a machine with 32 GiB of memory, then run a build with `--define checked=record`.
2. Publish `build/rattle` and `build/checked` as a release of this repository, named for Rattle's commit and marked unofficial, with Rattle's license and notices. Add a setup script that fetches them into `$RATTLE_HOME`.
3. Write `./rattlings` and chapters 00 and 01, check them with the compiler, and only then write the rest.
