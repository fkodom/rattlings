# Working on Rattlings

Rattlings is a community set of small exercises for learning Rattle, modeled on Rustlings. Rattle is a Rust-like language whose contracts and proofs are written in AnTT, a proof assistant. Neither is Rust, Lean or Agda, so read the matching skill before you write any.

| To write | Read |
|---|---|
| Rattle code, contracts or proofs (`.rt` files, `specs/`, `proofs/`) | [.agents/skills/rattle/SKILL.md](.agents/skills/rattle/SKILL.md), then the one below |
| AnTT definitions or proofs (`.antt` files) | [.agents/skills/antt/SKILL.md](.agents/skills/antt/SKILL.md) |

The skills refer to files in a checkout of [anthropics/rattle](https://github.com/anthropics/rattle) whose root is `$RATTLE_HOME`. The `rattle` skill's paths start there, and the `antt` skill's `ANTT` is `$RATTLE_HOME/antt`. If `RATTLE_HOME` isn't set, ask the user where their checkout is, or clone one and set it. Its docs need no build, but checking or running code needs the compiler at `$RATTLE_HOME/rattle/build/rattle`. If it isn't there, `tools/setup.sh` fetches a prebuilt one in a minute, and clones Rattle too if `RATTLE_HOME` names an empty place. Don't [build it from source](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source) unless you are asked to: that takes hours. The builds also need `gcc` and Bazelisk installed as `bazel`, and the README's Setup has the three lines that install the second.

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
- **The runner**: A Bash script, `./rattlings`, with `next`, `check NAME`, `hint NAME`, `list` and `reset NAME`. Watch mode comes later. `skip NAME..` was added afterwards, for those who know Rust.
- **Size**: Three to five exercises in each chapter, 87 in all. The quizzes aren't written yet.
- **Chapter 00** includes a `main` with a one-line claim about its exit status, which Part 3 returns to.
- **Chapter 18**'s exercises are two crates each, a library and the program that uses it, as Rattle's `set` is.
- **Chapter 19** gives the learner a program's IO contract and has them complete the program. Its claim, specs and proofs are Rattle's own `echo` and `cat`.
- **Chapter 21** has a kind of exercise of its own: strengthen a contract until a planted bug no longer proves.
- **Models for Part 3**, under `$RATTLE_HOME/rattle`: `tests/programs/set` for 18, `tests/programs/inputs/echo` and `tests/programs/cat` for 19, `examples/exprc` for 20, and `docs/THREAT_MODEL_DETAILS.md` with the "must not prove" variants of `tests/programs/README.md` for 21.
- **Git**: One commit for each chapter, pushed to `main`.

## Writing an exercise

- **Folders**: `exercises/NN_chapter/NAME/` and `solutions/NN_chapter/NAME/` hold the same files, and the exercise also has `hint.md`. `NAME` is the chapter's name and a number, as in `structs2`. It is the Bazel target and the crate too, so its specs are `Rattle.NAME.specs`. `exercises/order.txt` lists the exercises in order.
- **A program or a library**: A program has `src/main.rt` and a `rattle_binary`. A library has `src/lib.rt`, a `rattle_library`, and a `rattle_test` named `NAME_test` if it has `#[test]` functions. Don't give a program a `rattle_test`, since Rattle's repository has no example of one. Copy `BUILD.bazel` from `intro2` or `functions4`.
- **`proofs/Lib.antt`** is in every exercise, with at least the default tactic's line, as in `intro2`.
- **It fails as handed out**, by a compile error, an open goal or a failing test, and its solution passes. The solution is the exercise with its TODOs resolved, and differs from it as little as it can.
- **TODOs**: Each place to edit has a comment that starts with `// TODO:`, or `-- TODO:` in AnTT, and says what to do. The solution has none.
- **The header comment** teaches the exercise's one new idea in a few sentences, for someone new to Rattle. It shows any symbol that the learner has to type, such as `≡`, so that they can copy it.
- **`hint.md`** has two to five lines. It names the idea first, and then says what to write.
- **Before chapter 06**, no function has a contract but `main`. A caller never sees a callee's body, and an operator on unknown numbers is an open goal. So those exercises check behavior with `#[test]`s or print it, and keep arithmetic to values that the function itself sets.
- **Specs** import from `RattleGenerated.Prelude`, `Prim.Native.Nat`, `native` and `std`, so that `tools/check-specs.sh` can check them without the compiler. So can a file of `proofs/` that cites no goal.
- **For those who know Rust**: The README's "Already know Rust?" lists each exercise that teaches nothing beyond Rust, in a table and again in a `./rattlings skip` command. Keep both current when you add, rename or change an exercise. An exercise is on it only if neither its fix nor its header needs anything that Rust lacks.
- **Several crates**: An exercise of more than one crate gives each a subfolder with its own `BUILD.bazel`, `src/` and `proofs/`, and keeps `hint.md` and a `BUILD.bazel` that holds only a comment at its top. See `modules1`.
- **Running a program**: `./rattlings` runs an exercise's program with the arguments of its `arguments.txt`, one to a line, and with its `input.txt` as input, if it has those files.
- **Never** use `#![dialect(Rust)]`, `proved = False`, `unproved` or `axioms`.
- **Check it, and read what the learner will read**: Run `tools/check-all.sh NAME`, and then `./rattlings check NAME` on the exercise as it is handed out. Make the header, the TODOs and the hint agree with that output: name a goal as the build prints it, and say so where the build's own advice differs from the exercise's fix. If the text describes a step on the way, such as an error that shows once the first one is fixed, make that step and run it too.
- **How the build names goals**: `returns` for an `ensures`, and `returns-clause-NAME` for a named one. `CALLEE-requires` for a call's `requires`. An operator's goal starts with `overflow_add`, `overflow_sub`, `nonzero_div`, `cast` or `in_bounds`, and ends with a name from the code, as in `overflow_sub-room` for `let room = a - b`, or with `result`. `loop-VARIABLE-preserved` and `loop-VARIABLE-smaller` for a loop's invariant and measure. `CALLEE-ends` and `CALLEE-allowed` where a total function calls one that isn't. Only a build says for sure, so read each name there.
- **A false goal's error** ends with a proof to paste into `proofs/`, which is the wrong fix for it. The header of `intro2` tells learners so, and later exercises rely on that.
- **Copied text**: A file that takes more than a few lines from Rattle's repository keeps Rattle's two header lines, says `Modified for Rattlings` below them, and is listed in `NOTICE`.

## Bazel and the toolchain

- **One module**: Rattlings is one Bazel module at its root, with each exercise a package. `MODULE.bazel` can't read `RATTLE_HOME`, so the runner passes `--override_module=rattle=$RATTLE_HOME/rattle`. `tests/outside` there is the example of another module.
- **The Rust toolchain**: Bazel builds AnTT's checker with rules_rust, which reads only the root module's settings. So our `MODULE.bazel` repeats the `rust.toolchain(..)` of Rattle's, and our `.bazelrc` its options.
- **The compiler is one file**: The rules run `$RATTLE_HOME/rattle/build/rattle`, which is statically linked. `tools/setup.sh` puts the released one there, in a checkout of the commit that it was built from.
- **Prechecked proofs**: `--define checked=take` copies the proof results of Rattle's logic and library from `build/checked/*.tar`, in place of checking them. They are trusted, and their keys hash the compiler and every input. `./rattlings` and `tools/check-all.sh` pass that option when the folder has them. It covers Rattle's own crates only, so an exercise's proofs are always checked. See `bazel/checked.bzl`.
- **What a build costs**, on 4 cores: checking one exercise takes 4 to 13 seconds and under 1 GB of memory, beside about 2 GB for Bazel. `tools/check-all.sh` takes 25 minutes for all 87 there, and 12 on GitHub's runner. Without the prechecked proofs, the first build takes 8 minutes more, and 16 GiB.
- **Trying one change**: `./rattlings check NAME` is the fastest full check. `./rattlings reset NAME` puts the exercise back.

## Releasing a compiler

`tools/setup.sh` fetches the release `rattle-3237c14` of this repository, and has its files' SHA-256 sums. For another commit of Rattle:

1. Build the compiler from source there, with `./bootstrap.sh`. On 4 cores and 32 GiB that took 6 hours 40 minutes. The script deletes its finished stages when it starts again, so don't let the machine sleep.
2. Run `bootstrap/pack-checked.sh` for `build/checked.tar.gz`, and `bootstrap/notices.sh` for `build/notices`. At `3237c14` the second failed, since crates.io has yanked `serde_core 1.0.229`. A copy of the script that took that crate from Cargo's own unpacked copy did the job.
3. Run `tools/pack-release.sh FOLDER`, and push `FOLDER`, named `release`, as the only content of a new branch. From the maintainer's sandbox a push of more than about 30 MB failed, which is why the script cuts large files into parts. Push those one commit at a time.
4. Run the workflow `release-toolchain.yml` from `main` with that branch and the new tag, and delete the branch once the release is there.
5. Put the commit and the sums that `tools/pack-release.sh` printed into `tools/setup.sh`, and the commit and the tag into the README's Setup. Then run `tools/check-all.sh`, since a new Rattle can break any exercise.

The release is unofficial, and has to say so wherever it is named: Rattle's authors had no part in it.

## Status on 2026-12-19

All 23 chapters are written, and **Rattle has checked all 87 exercises**. The compiler was built in the maintainer's sandbox from Rattle's commit `3237c14`, and the release `rattle-3237c14` holds it.

What has been checked, all with that compiler:

- **Every solution is proved and passes its tests, and every exercise fails as it is handed out**, by `tools/check-all.sh`. A workflow runs that on each push, from an empty machine and `tools/setup.sh`. On the first run no solution failed, and no exercise passed as it was handed out. The changes since then are to comments and hints, and to the six structs below.
- **Each exercise fails for the reason that it teaches**: each was run through `./rattlings` as handed out, and what it printed was compared with its header, TODOs and hint. About thirty of those texts were then corrected.
- **The steps on the way that the texts describe**: the second error of `contracts1` and of `enums1`, the test of `primitive_types3` that fails once it builds, the goal `loop-left-smaller` of `loops3`, the two other ways out of `proofs1`, `modules3` with only its model mended, `capstone1` after each of its four pieces, and the middle step of `claims1` to `claims4`, where the contract is mended and the build then refuses the planted bug.
- **`./rattlings`**: `next`, `check`, `hint`, `list`, `skip` and `reset` on real builds, for programs, libraries with tests, exercises of two crates, and programs with arguments and input.
- **`tools/setup.sh`**: from an empty folder against the published release. The files that it put in place were the same, byte for byte, as those that were built. The workflow then passed on GitHub's runner, which had nothing but what that script fetched.
- **A first walk through the course**: four agents, each told to play a learner who knows no Rattle and to keep away from `solutions/`, solved all 87 exercises from the header, the TODOs and the build's output alone. None needed a hint or Rattle's guide. Their notes led to some forty more changes of the texts, and to dropping a `#[total]` from six structs, where a comment gave it a purpose that it doesn't have.

What hasn't:

- **No person has worked through the course.** The agents above know Rust and write Rattle easily, so they say little about whether each step is small enough for a newcomer.
- **The hints**: none was needed in that walk, so they were only compared with the solutions and the build's output, and never used to get unstuck.
- **Other ways to pass an exercise**: an exercise can often be passed by an edit that skips its lesson, such as deleting a claim or a `#[total]`. Where one was found, the TODO now says what to leave alone: `intro2`, `variables4`, `contracts3`, `ownership1`, `loops3`, `errors2`, `invariants2`, `tests4`, `programs1` and `claims1` to `claims4`. Nothing has looked for the rest, and the runner doesn't stop any.
- **`tools/check-specs.sh` with the release**: it needs AnTT's own executable, `build/cargo/release/antt`, which only a build from source has.

The next steps are:

1. Have someone who is new to Rattle work through the course, and fix what stops them.
2. Write the quizzes.
3. Add a watch mode to `./rattlings`.
4. Write the chapters that the README lists as not written yet.
