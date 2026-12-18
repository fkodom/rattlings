# Rattlings

Small exercises to get you used to reading, writing and proving [Rattle](https://github.com/anthropics/rattle) code. _Recommended in parallel to reading [the Rattle guide](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md) 📚️_

Rattlings is a community project, and not an official part of Rattle.

> [!WARNING]
> **Rattle is a research preview** from Anthropic. It isn't maintained or security audited, Rattle and AnTT both have known soundness holes, and it shouldn't be used in production or to verify untrusted code. See Rattle's [security considerations](https://github.com/anthropics/rattle#security-considerations).
>
> **Rattlings is under active development.** The exercises are still being written and reviewed, so expect gaps, mistakes and breaking changes, from both Rattlings and Rattle itself. If something looks wrong, please [open an issue](https://github.com/fkodom/rattlings/issues).

## What is Rattlings?

[Rattle](https://github.com/anthropics/rattle) is a systems programming language in which programs come with machine-checked proofs. Functions state what they assume and what they guarantee in `requires` and `ensures` contracts. Wherever code could go wrong, such as a `+` that overflows or an `xs[i]` out of bounds, the compiler asks for a proof that it doesn't, and a build fails unless every proof checks. Contracts and proofs are written in AnTT, a proof assistant that comes with Rattle.

Rattlings teaches Rattle through small exercises, the way [Rustlings](https://github.com/rust-lang/rustlings) teaches Rust. Each exercise is a short program with something missing or wrong, and you fix it until it builds, which in Rattle means until it's proved. The exercises start from the basics and work up to contracts, loop invariants and proofs, introducing AnTT as you need it.

You don't need to know Rust. Rattle's syntax is close to Rust's, so the exercises point out where the two are alike for those who do.

## Setup

Rattle has no prebuilt releases, so you'll build its compiler from source before you start. You only do this once, but it takes a while.

### Requirements

Rattle only supports **x86-64 Linux**. On macOS or Windows, use an x86-64 Linux machine or VM that meets these requirements:

- A CPU with AVX2. `grep -m1 -o avx2 /proc/cpuinfo` should print `avx2`.
- 32 GiB of memory to build the compiler (16 GiB to use it), and about 10 GB of disk.
- Four to six hours on 12 cores for the build, with network access.
- `gcc`, [rustup](https://rustup.rs), [Bazelisk](https://bazel.build/install/bazelisk) installed as `bazel`, Bash 4.4 or later, and GNU coreutils 8.31 or later.

### 1. Clone Rattle and Rattlings, and set `RATTLE_HOME`

Clone both repositories wherever you like. Rattlings finds Rattle's compiler, library and docs through the `RATTLE_HOME` environment variable, which points at your Rattle checkout.

```sh
git clone https://github.com/anthropics/rattle.git
git clone https://github.com/fkodom/rattlings.git
export RATTLE_HOME="$PWD/rattle"
echo "export RATTLE_HOME=\"$RATTLE_HOME\"" >> ~/.bashrc   # so that new terminals have it too
```

If you use another shell, add the `export` line to its startup file instead.

### 2. Build the Rattle compiler

```sh
cd "$RATTLE_HOME/rattle"
(cd ../antt && rustup target add x86_64-unknown-linux-musl)
./bootstrap.sh
```

This builds AnTT, uses it to build a first Rattle compiler, and then has the compiler rebuild itself until two builds match byte for byte. A healthy run can be silent for an hour, and it prints a harmless note that some functions aren't compiled. The result is `$RATTLE_HOME/rattle/build/rattle`. If something goes wrong, see Rattle's [build instructions](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source).

### 3. Check that it works

```sh
cd "$RATTLE_HOME/rattle"
echo hello | bazel run //tests/programs/cat
```

This proves a small program that copies its input to its output, and then runs it, so it should print `hello`. The first build also checks Rattle's logic and standard library, which takes about 5 minutes on 12 cores.

## The course

🚧 This is the planned outline. No chapter is written yet, and the outline may change as they are.

The course has three parts and about 75 exercises. Every exercise is plain Rattle and passes only once its build has proved it, so verification is part of the course from the first program on.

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

Not planned yet: strings, hash maps, modules, iterators and closures, threads, writing IO contracts from scratch, async, unsafe code, SIMD and assembly.

## Doing the exercises

🚧 The first chapter is still being written. Instructions for working through the exercises will be added here along with it.

## Further reading

- [A guide to Rattle](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md): the language, contracts and proofs. Read it alongside the exercises.
- [The Rattle reference](https://github.com/anthropics/rattle/blob/main/rattle/docs/REFERENCE.md): the detailed rules and edge cases.
- [The AnTT primer](https://github.com/anthropics/rattle/blob/main/antt/docs/primer.md): the language of contracts and proofs.
- [The threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md): what a verified program does and doesn't guarantee.

Your Rattle checkout has all of these offline, in `$RATTLE_HOME/rattle/docs/` and `$RATTLE_HOME/antt/docs/`.

## Developing Rattlings

Rattle ships two [Agent Skills](https://agentskills.io), `rattle` and `antt`, that teach AI models its syntax and proof workflow. We keep copies in [`.agents/skills/`](.agents/skills/) for writing the course material, with links to them in `.claude/skills/` for Claude Code. They refer to files in Rattle's repository, so set `RATTLE_HOME` first, and see [AGENTS.md](AGENTS.md) for the rest.

## License

Rattlings is released under the [MIT License](LICENSE). The skills in `.agents/skills/` are copied from Rattle and stay under the Apache License 2.0; see the [LICENSE](.agents/skills/LICENSE) and [NOTICE](.agents/skills/NOTICE) files in that folder.

Rattlings is inspired by [Rustlings](https://github.com/rust-lang/rustlings).
