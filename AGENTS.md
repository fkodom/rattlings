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
- **Copied text**: A file that takes more than a few lines from Rattle's repository keeps Rattle's two header lines, says `Modified for Rattlings` below them, and is listed in `NOTICE`.

## Bazel and the toolchain

These come from reading Rattle's files at commit `3237c14`. None has been run yet.

- **One module**: Rattlings is to be one Bazel module at its root, with each exercise a package. `MODULE.bazel` can't read `RATTLE_HOME`, so the runner passes `--override_module=rattle=$RATTLE_HOME/rattle`. `tests/outside` there is the example of another module.
- **The Rust toolchain**: Bazel builds AnTT's checker with rules_rust, which reads only the root module's settings. So our `MODULE.bazel` has to repeat the `rust.toolchain(..)` of Rattle's, and our `.bazelrc` its options.
- **The compiler is one file**: The rules run `$RATTLE_HOME/rattle/build/rattle`, which is statically linked. Copying that file into a checkout of the same commit stands in for `./bootstrap.sh`.
- **Prechecked proofs**: `--define checked=record` packs the proof results of the logic and the library into `build/checked/*.tar`, and `--define checked=take` copies them from there in place of checking again. They are trusted, and their keys hash the compiler and every input. See `bazel/checked.bzl`.
- **Memory**: `bazel/proofs.bzl` measures about 4.4 GB for the theorem of a 3,000-line crate. What a small exercise takes isn't known yet.

## Status on 2026-12-19

All 23 chapters are written, and **no proof of theirs has been checked**. The compiler is being built in the maintainer's sandbox, by a copy of `bootstrap.sh` that keeps each finished stage. Its stage 2, which is the whole compiler before it has optimized itself, was used for the second and third checks below.

What has been checked:

- **Bazel's analysis** of every target under `exercises/` and `solutions/` (`bazel build --nobuild`), so the build files load.
- **The compiler's front end**, by the steps `interface` and `mir` of the stage-2 compiler, with each library's tests kept: all 90 crates of the solutions parse, type-check and pass the borrow checker. Of the exercises, 30 fail there, each with the error that it is meant to teach (chapters 00 to 04, and `structs1`, `structs2`, `enums1`, `enums2`, `ownership1`, `ownership2`, `ownership3`, `ownership5`, `errors1`, `generics1`, `generics2` and `traits1`). The other 57 pass it, so they can only fail by a proof or a test.
- **Behavior without proofs**, by linking each solution with that compiler's `--unproved` and running it: the 29 programs whose `main` claims an exit status exit with it, the other programs print what they should, and all 42 libraries pass their tests through Rattle's own test harness. The exercises `tests1` and `tests3` fail their tests as they are meant to. An unproved build guarantees nothing, so this says only that the code does what its contracts claim on the inputs that were run.
- **AnTT alone**, by `tools/check-specs.sh`: the specs and lemmas of every solution that has any pass, except `programs2` and `programs3`, which import std's specs and so can't be checked that way. The exercises `specs2`, `specs4` and `proofs3` fail there, as they are meant to.

What hasn't: every contract's clauses, every `proofs/Invariants.antt` and every answer to a goal, and so whether any exercise or solution is proved. Nor have `./rattlings` and `tools/check-all.sh` been run on a build. The names of goals and of a loop's variables in `proofs/` were derived from Rattle's rules for them, and not read from a build. Some authors also restated the goals that they expected as AnTT lemmas and proved those. That is evidence, and no check.

The two checks with the stage-2 compiler were run by scripts outside this repository, since they read the library's interfaces and objects from a folder of the bootstrap. With a finished compiler, `bazel build --output_groups=code @rattle//library/...` should give the same files, and then they could become a tool here.

Where the authors were least sure of the solution: `capstone1` (low), and `contracts4`, `enums3`, `vecs1`, `slices2`, `loops2`, `loops3`, `proofs2`, `proofs3`, `proofs4`, `errors2`, `models2`, `traits2`, `modules1` to `modules3`, `programs1`, `speed1` to `speed3` and `claims2` to `claims4` (medium).

The next steps are:

1. Finish the compiler, then run a build with `--define checked=record`.
2. Run `tools/check-all.sh`, and fix each exercise that it fails. Expect many. Start with chapters 00 and 01, since every other exercise copies their build files.
3. Publish `build/rattle` and `build/checked` as a release of this repository, named for Rattle's commit and marked unofficial, with Rattle's license and notices. Add a setup script that fetches them into `$RATTLE_HOME`.
4. Once `tools/check-all.sh` passes for every exercise, remove the notice at the top of the README, and the line under "The course" that repeats it. Both have a comment that says so. Update this section too.
5. Write the quizzes.
