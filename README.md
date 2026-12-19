# Rattlings

[![Check every exercise](https://github.com/fkodom/rattlings/actions/workflows/check.yml/badge.svg)](https://github.com/fkodom/rattlings/actions/workflows/check.yml)

Small exercises to get you used to reading, writing and proving [Rattle](https://github.com/anthropics/rattle) code. _Recommended in parallel to reading [the Rattle guide](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md) 📚️_

Rattlings is a community project, and not an official part of Rattle.

> [!WARNING]
> **Rattle is a research preview** from Anthropic. It isn't maintained or security audited, Rattle and AnTT both have known soundness holes, and it shouldn't be used in production or to verify untrusted code. See Rattle's [security considerations](https://github.com/anthropics/rattle#security-considerations).
>
> **Rattlings is new.** Rattle has proved every solution, and every exercise fails until you fix it, as it should. But no person has worked through the course as a learner yet. Expect rough edges, and breaking changes from both Rattlings and Rattle itself, and please [open an issue](https://github.com/fkodom/rattlings/issues) for anything that looks wrong or that is missing.

## What is Rattlings?

[Rattle](https://github.com/anthropics/rattle) is a systems programming language in which programs come with machine-checked proofs. Functions state what they assume and what they guarantee in `requires` and `ensures` contracts. Wherever code could go wrong, such as a `+` that overflows or an `xs[i]` out of bounds, the compiler asks for a proof that it doesn't, and a build fails unless every proof checks. Contracts and proofs are written in AnTT, a proof assistant that comes with Rattle.

Rattlings teaches Rattle through small exercises, the way [Rustlings](https://github.com/rust-lang/rustlings) teaches Rust. Each exercise is a short program with something missing or wrong, and you fix it until it builds, which in Rattle means until it's proved. The exercises start from the basics and work up to contracts, loop invariants and proofs, introducing AnTT as you need it.

You don't need to know Rust. Rattle's syntax is close to Rust's, so the exercises point out where the two are alike for those who do.

### Already know Rust?

Then 27 of the 87 exercises have nothing new for you, since what they teach works in Rattle as it does in Rust. You can skip these:

| Chapter | Skip |
|---|---|
| 01 Variables, 02 Functions, 03 `if` | Every exercise |
| 04 Primitive types | All but `primitive_types3` |
| 08 Structs | `structs1`, `structs2` |
| 09 Enums | `enums1`, `enums2` |
| 10 Ownership | `ownership3`, `ownership5` |
| 14 Options and errors | `errors1` |
| 16 Generics and traits | `generics2`, `traits1` |
| 17 Tests | `tests1` |

This command marks them all as skipped, so that `./rattlings` passes over them:

```sh
./rattlings skip 01_variables 02_functions 03_if primitive_types1 primitive_types2 primitive_types4 primitive_types5 \
    structs1 structs2 enums1 enums2 ownership3 ownership5 errors1 generics2 traits1 tests1
```

Do all the others, starting with chapter 00, even where a chapter's name looks familiar. In Rattle, arithmetic and indexing never panic and need a proof instead (chapters 05 and 11), and a value of your own type can't just go out of scope unless its type derives `Drop` (chapter 10).

## Setup

Rattle publishes no prebuilt compiler, and building one from source takes hours. So Rattlings has [an unofficial build of it](https://github.com/fkodom/rattlings/releases/tag/rattle-3237c14), which one script fetches. You can also [build the compiler yourself](#building-the-compiler-from-source).

### Requirements

Rattle only supports **x86-64 Linux**. On macOS or Windows, use an x86-64 Linux machine or VM that meets these requirements:

- A CPU with AVX2. `grep -m1 -o avx2 /proc/cpuinfo` should print `avx2`.
- 8 GiB of memory, and about 12 GB of disk.
- `git`, `curl`, `xz`, `gcc`, and [Bazelisk](https://bazel.build/install/bazelisk) installed as `bazel`.

Bazelisk is one file. If you don't have it, this installs it for you alone, as long as `~/.local/bin` is on your `PATH`:

```sh
mkdir -p ~/.local/bin
curl -fL -o ~/.local/bin/bazel https://github.com/bazelbuild/bazelisk/releases/latest/download/bazelisk-linux-amd64
chmod +x ~/.local/bin/bazel
```

### 1. Clone Rattlings, and set `RATTLE_HOME`

Rattlings finds Rattle's compiler, library and docs through the `RATTLE_HOME` environment variable, which says where your checkout of Rattle is. Pick a place for one:

```sh
git clone https://github.com/fkodom/rattlings.git
export RATTLE_HOME="$PWD/rattle"
echo "export RATTLE_HOME=\"$RATTLE_HOME\"" >> ~/.bashrc   # so that new terminals have it too
```

If you use another shell, add the `export` line to its startup file instead.

### 2. Fetch the compiler

```sh
cd rattlings
tools/setup.sh
```

This clones Rattle into `RATTLE_HOME`, at the commit that the compiler was built from. Then it downloads about 350 MB, checks each file's SHA-256 sum, and puts two things into that checkout:

- **The compiler**, as `rattle/build/rattle`.
- **The proofs of Rattle's logic and standard library, already checked**, as `rattle/build/checked`. Your builds take these as they are, where checking them again would need 16 GiB of memory. `tools/setup.sh --no-proofs` leaves them out, and then your first build checks them itself.

> [!NOTE]
> **The prebuilt compiler is unofficial.** Rattle's authors had no part in it. Rattlings' maintainers built it from Rattle's source, by the steps of Rattle's own `bootstrap.sh`. Using it means trusting that build, and the prechecked proofs that come with it. To trust nothing but Rattle's source, [build the compiler yourself](#building-the-compiler-from-source).

### 3. Check that it works

```sh
./rattlings
```

The first run takes a few minutes, since it also sets up Bazel and Rattle's library. It should end by saying that `intro1` doesn't build yet, and that is where the course starts.

### Building the compiler from source

In place of step 2, you can build the compiler yourself. Beside the requirements above, that takes 32 GiB of memory, [rustup](https://rustup.rs), Bash 4.4 or later and GNU coreutils 8.31 or later. Rattle's README gives it four to six hours on 12 cores, and it took under seven on 4 cores.

```sh
git clone https://github.com/anthropics/rattle.git "$RATTLE_HOME"
cd "$RATTLE_HOME"
git checkout 3237c1496bb7566637d2bacf51c67d8c984d4e56   # the commit that Rattlings is checked against
cd rattle
(cd ../antt && rustup target add x86_64-unknown-linux-musl)
./bootstrap.sh
```

This builds AnTT, uses it to build a first Rattle compiler, and then has the compiler rebuild itself until two builds match byte for byte. A healthy run can be silent for an hour, and it prints a harmless note that some functions aren't compiled. The result is `$RATTLE_HOME/rattle/build/rattle`. If something goes wrong, see Rattle's [build instructions](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source).

Your first `./rattlings` then checks Rattle's logic and standard library too, which took 8 minutes and 16 GiB of memory on 4 cores.

## The course

The course has three parts and 87 exercises. Every exercise is plain Rattle and passes only once its build has proved it, so verification is part of the course from the first program on. If you know Rust, [you can skip about a third of them](#already-know-rust).

| # | Chapter | What it covers |
|---|---|---|
| | **Part 1: Basics** | |
| 00 | Intro | Building and running a first program, and what "proved" means |
| 01 | Variables | `let`, `let mut` and types |
| 02 | Functions | Parameters, return values and calls |
| 03 | `if` | Conditions and branches |
| 04 | Primitive types | Integers, booleans, tuples and arrays |
| | **Part 2: Contracts and proofs** | |
| 05 | Arithmetic needs proofs | Overflow, division by zero and casts as proof obligations |
| 06 | Contracts | `requires`, `ensures` and `#[total]` |
| 07 | Specs | The AnTT definitions that contracts use |
| 08 | Structs | Your own types and their methods |
| 09 | Enums | Enums and `match` |
| 10 | Ownership | Moves and borrows, and linear, `Drop` and `Copy` types |
| 11 | Vecs and slices | Indexing as a proof obligation |
| 12 | Loops | Invariants, and measures for termination |
| 13 | Proofs | Reading open goals, rule sets and lemmas |
| 14 | Options and errors | `Option`, `Result` and handling failure |
| 15 | Type invariants and models | Facts that hold for every value of a type, and the mathematical value that stands for it in contracts |
| 16 | Generics and traits | Code over many types, and contracts on traits |
| 17 | Tests | `#[test]` functions, which are proved too |
| | **Part 3: Verifying modules and programs** | |
| 18 | Verified modules | Hiding a data structure behind an invariant and a model, and proving a client from its contracts alone |
| 19 | Verified programs | `main`'s contract as the program's theorem: first its exit status, then what it prints |
| 20 | Spec first, speed later | Proving that a fast implementation meets the contract of an obviously correct one |
| 21 | Is the spec right? | Strengthening a contract until a planted bug no longer proves, and what a verified build does and doesn't claim |
| 22 | Capstone | Verifying a small program end to end |

Not written yet: quizzes, and chapters on strings, hash maps, modules, iterators and closures, threads, writing IO contracts from scratch, async, unsafe code, SIMD and assembly.

## Doing the exercises

Run `./rattlings` from this repository. It checks the first exercise that you haven't finished, and says which folder it is in.

```sh
./rattlings               # check the next exercise
./rattlings hint intro2   # show an exercise's hint
./rattlings list          # list the exercises, and which of them are done
./rattlings check intro2  # check one exercise again
./rattlings skip if1      # skip an exercise, or a whole chapter such as 03_if
./rattlings reset intro2  # put an exercise back as it was
```

- **An exercise** is a folder such as `exercises/00_intro/intro2/`. Its code is in `src/main.rt` or `src/lib.rt`, and later exercises also have `specs/` and `proofs/`. Start with the comment at the top of the source file.
- **What to change** is marked with `TODO`. Edit the file, and run `./rattlings` again.
- **Done** means that the build passes, which in Rattle means that the exercise is proved, and that its tests pass if it has any. `./rattlings` then runs the program, if the exercise is one.
- **Stuck?** Ask for the hint. If that isn't enough, `solutions/` has a solved copy of every exercise.

A check prints what Rattle's compiler says, and each test's result. When a build fails, read its first error, and the comment at the top of the exercise, which says what to look for.

## Contributing

Contributions are welcome, and the most useful one right now is an issue. Please [open one](https://github.com/fkodom/rattlings/issues) if you find:

- **A problem**: an exercise that doesn't build or can't be solved as written, a solution that fails, or a comment or hint that is wrong or confusing.
- **Something missing**: a topic, a chapter or an exercise that Rattlings should have and doesn't.

Say which exercise it is, and paste what `./rattlings` printed if it's a build that fails.

## Further reading

- [A guide to Rattle](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md): the language, contracts and proofs. Read it alongside the exercises.
- [The Rattle reference](https://github.com/anthropics/rattle/blob/main/rattle/docs/REFERENCE.md): the detailed rules and edge cases.
- [The AnTT primer](https://github.com/anthropics/rattle/blob/main/antt/docs/primer.md): the language of contracts and proofs.
- [The threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md): what a verified program does and doesn't guarantee.

Your Rattle checkout has all of these offline, in `$RATTLE_HOME/rattle/docs/` and `$RATTLE_HOME/antt/docs/`.

## Developing Rattlings

[AGENTS.md](AGENTS.md) has the course's design, how to write an exercise, and what has been checked. These scripts are for work on the course itself:

- `tools/check-all.sh` proves every solution and runs its tests, and makes sure that every exercise fails as it is handed out. [A workflow](.github/workflows/check.yml) runs it on each push, on a machine that starts with nothing but `tools/setup.sh`.
- `tools/check-specs.sh` checks an exercise's AnTT specs and lemmas with AnTT alone, which takes seconds and needs no compiler.
- `tools/pack-release.sh` packs a compiler that you built from source, for [a workflow](.github/workflows/release-toolchain.yml) to publish as the release that `tools/setup.sh` fetches.

Rattle ships two [Agent Skills](https://agentskills.io), `rattle` and `antt`, that teach AI models its syntax and proof workflow. We keep copies in [`.agents/skills/`](.agents/skills/) for writing the course material, with links to them in `.claude/skills/` for Claude Code. They refer to files in Rattle's repository, so set `RATTLE_HOME` first.

## License

Rattlings is released under the [MIT License](LICENSE). A few files come from Rattle and stay under the [Apache License 2.0](LICENSE-APACHE): the skills in `.agents/skills/`, and the exercises and build files that [NOTICE](NOTICE) lists.

Rattlings is inspired by [Rustlings](https://github.com/rust-lang/rustlings).
