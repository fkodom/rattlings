# Rattlings

[![Check every exercise](https://github.com/fkodom/rattlings/actions/workflows/check.yml/badge.svg)](https://github.com/fkodom/rattlings/actions/workflows/check.yml)

Small exercises to get you used to reading, writing and proving [Rattle](https://github.com/anthropics/rattle) code. _Recommended in parallel to reading [the Rattle guide](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md) 📚️_

Rattlings is a community project, and not an official part of Rattle.

> [!WARNING]
> **Rattle is a research preview** from Anthropic. It isn't maintained or security audited, Rattle and AnTT, its proof assistant, both have known soundness holes, through which something false can be proved, and it shouldn't be used in production or to verify untrusted code. See Rattle's [security considerations](https://github.com/anthropics/rattle#security-considerations).
>
> **Rattlings is new.** Rattle has proved every solution, and every exercise fails until you fix it, as it should. But no person has worked through the course as a learner yet. Expect rough edges, and breaking changes from both Rattlings and Rattle itself, and please [open an issue](https://github.com/fkodom/rattlings/issues) for anything that looks wrong or that is missing.

## What is Rattlings?

[Rattle](https://github.com/anthropics/rattle) is a systems programming language in which programs come with machine-checked proofs. Functions state what they assume and what they guarantee in `requires` and `ensures` contracts. Wherever code could go wrong, such as a `+` that overflows or an `xs[i]` out of bounds, the compiler asks for a proof that it doesn't, and a build fails unless every proof checks. Contracts and proofs are written in AnTT, a proof assistant that comes with Rattle.

Rattlings teaches Rattle through small exercises, the way [Rustlings](https://github.com/rust-lang/rustlings) teaches Rust. Each exercise is a short program with something missing or wrong, and you fix it until it builds, which in Rattle means until it's proved. The exercises start from the basics and work up to contracts, loop invariants and proofs, introducing AnTT as you need it.

You don't need to know Rust. Rattle's syntax is close to Rust's, so the exercises point out where the two are alike for those who do.

**To start right away**, follow [Start Rattlings on Agent 37](docs/AGENT37.md): it takes you to your first exercise in about ten minutes, with only a browser.

### Already know Rust?

Then 30 of the 121 exercises have nothing new for you, since what they teach works in Rattle as it does in Rust. You can skip these:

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
| 23 Strings | `strings1` |
| 25 `mod` and `use` | `mods1`, `mods2` |

This command marks them all as skipped, so that `./rattlings` passes over them:

```sh
./rattlings skip 01_variables 02_functions 03_if primitive_types1 primitive_types2 primitive_types4 primitive_types5 \
    structs1 structs2 enums1 enums2 ownership3 ownership5 errors1 generics2 traits1 tests1 \
    strings1 mods1 mods2
```

Do all the others, starting with chapter 00, even where a chapter's name looks familiar. In Rattle, arithmetic and indexing never panic and need a proof instead (chapters 05 and 11), and a value of your own type can't just go out of scope unless its type derives `Drop` (chapter 10). The quizzes are worth doing too: they are the quickest way to find out what you took for granted.

## Setup

**The quickest start, on any computer:** [Start Rattlings on Agent 37](docs/AGENT37.md) takes you from a new account to your first exercise in about ten minutes, on a Linux machine in the cloud that costs about 1.5 cents an hour while you use it. All you need on your own computer is a browser.

Rattle itself only supports **x86-64 Linux**. [docs/SANDBOX.md](docs/SANDBOX.md) has two other sandboxes, Codespaces and Docker. On an x86-64 Linux machine of your own, once you have [the few tools that it needs](#what-you-need), these six lines set everything up:

```sh
git clone https://github.com/fkodom/rattlings.git
cd rattlings
export RATTLE_HOME="$HOME/rattle"                         # where Rattle is to go
echo "export RATTLE_HOME=\"$RATTLE_HOME\"" >> ~/.bashrc   # so that new terminals have it too
tools/setup.sh                                            # fetches Rattle and its compiler
./rattlings                                               # checks the first exercise
```

The last line takes about two minutes the first time, since it also sets up Rattle's library and Bazel, the build tool that Rattle uses. It should end by saying that `intro1` doesn't build yet, and that is where the course starts.

### What you need

- A CPU with AVX2. `grep -m1 -o avx2 /proc/cpuinfo` should print `avx2`.
- 4 GiB of memory, and 15 GB of free disk. The course fills 12 GB of it.
- `git`, `curl`, `xz` and `gcc`. On Debian or Ubuntu, `sudo apt-get install git curl xz-utils build-essential` installs them.

### What the setup does

**`RATTLE_HOME`** says where your checkout of Rattle is. Rattlings finds Rattle's compiler, library and docs through it, so it has to be set in every terminal that you use for the course. If your shell isn't Bash, add the `export` line to its startup file instead of `~/.bashrc`.

**`tools/setup.sh`** clones Rattle into `RATTLE_HOME`. Rattle publishes no compiler that is ready to run, and building one from its source takes hours. So Rattlings has [an unofficial build of it](https://github.com/fkodom/rattlings/releases/tag/rattle-3237c14), made from the commit that the script clones. The script downloads about 350 MB of that release, checks each file's SHA-256 sum, and puts these into that checkout:

- **The compiler**, as `rattle/build/rattle`.
- **The proofs of Rattle's logic and standard library, already checked**, as `rattle/build/checked`. Your builds take these as they are, where checking them again would need 16 GiB of memory. `tools/setup.sh --no-proofs` leaves them out, and then your first build checks them itself.
- **The licenses** of all that the two hold, as `rattle/build/notices`.

If you have no `bazel`, the script also fetches [Bazelisk](https://github.com/bazelbuild/bazelisk) from its own release, as `~/.local/bin/bazel`, and checks its sum too. Bazelisk fetches the version of Bazel that Rattle's builds need.

> [!NOTE]
> **The prebuilt compiler is unofficial.** Rattle's authors had no part in it. Rattlings' maintainers built it from Rattle's source, by the steps of Rattle's own `bootstrap.sh`. Using it means trusting that build, and the prechecked proofs that come with it. To trust nothing but Rattle's source, [build the compiler yourself](#building-the-compiler-from-source).

### Building the compiler from source

In place of `tools/setup.sh`, you can build the compiler yourself. Beside what the setup needs, that takes 32 GiB of memory, [rustup](https://rustup.rs), Bash 4.4 or later, GNU coreutils 8.31 or later, and [Bazelisk](https://github.com/bazelbuild/bazelisk) installed as `bazel`. Rattle's README gives it four to six hours on 12 cores, and it took under seven on 4 cores.

```sh
git clone https://github.com/anthropics/rattle.git "$RATTLE_HOME"
cd "$RATTLE_HOME"
git checkout 3237c1496bb7566637d2bacf51c67d8c984d4e56   # the commit that Rattlings is checked against
cd rattle
(cd ../antt && rustup target add x86_64-unknown-linux-musl)
./bootstrap.sh
```

This builds AnTT, uses it to build a first Rattle compiler, and then has the compiler rebuild itself several times and checks that the last two builds match byte for byte. A healthy run can be silent for an hour, and it prints a harmless note that some functions aren't compiled. The result is `$RATTLE_HOME/rattle/build/rattle`. If something goes wrong, see Rattle's [build instructions](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source).

Your first `./rattlings` then checks Rattle's logic and standard library too, which took 8 minutes and 16 GiB of memory on 4 cores.

## The course

The course has four parts and 121 exercises, three of which are quizzes. Every exercise passes only once its build has proved it, so verification is part of the course from the first program on. If you know Rust, [you can skip about a quarter of them](#already-know-rust).

| # | Chapter | What it covers |
|---|---|---|
| | **Part 1: Basics** | |
| 00 | Intro | Building and running a first program, and what "proved" means |
| 01 | Variables | `let`, `let mut` and types |
| 02 | Functions | Parameters, return values and calls |
| 03 | `if` | Conditions and branches |
| 04 | Primitive types | Integers, booleans, tuples and arrays |
| | Quiz 1 | A ticket booth in three functions, whose bodies you write |
| | **Part 2: Contracts and proofs** | |
| 05 | Arithmetic needs proofs | Overflow, division by zero and casts as proof obligations |
| 06 | Contracts | `requires`, `ensures` and `#[total]` |
| 07 | Specs | The AnTT definitions that contracts use |
| 08 | Structs | Your own types and their methods |
| 09 | Enums | Enums and `match` |
| 10 | Ownership | Moves and borrows, and linear, `Drop` and `Copy` types |
| 11 | Vecs and slices | Indexing as a proof obligation |
| | Quiz 2 | A ticket machine, whose contracts you write as well |
| 12 | Loops | Invariants, and measures for termination |
| 13 | Proofs | Reading open goals, rule sets and lemmas |
| 14 | Options and errors | `Option`, `Result` and handling failure |
| 15 | Type invariants and models | Facts that hold for every value of a type, and the mathematical value that stands for it in contracts |
| 16 | Generics and traits | Code over many types, and contracts on traits |
| 17 | Tests | `#[test]` functions, which are proved too |
| | Quiz 3 | A count of ballots: a loop, its invariant, and a type's invariant |
| | **Part 3: Verifying modules and programs** | |
| 18 | Verified modules | Hiding a data structure behind an invariant and a model, and proving a client from its contracts alone |
| 19 | Verified programs | `main`'s contract as the program's theorem: first its exit status, then what it prints |
| 20 | Spec first, speed later | Proving that a fast implementation meets the contract of an obviously correct one |
| 21 | Is the spec right? | Strengthening a contract until a planted bug no longer proves, and what a verified build does and doesn't claim |
| 22 | Capstone | Verifying a small program end to end |
| | **Part 4: More of Rattle** | |
| 23 | Strings | `String` and `&str`, text as a list of bytes in contracts, slicing on character boundaries, and numbers to text and back |
| 24 | Hash maps | `HashMap` and `BTreeMap`: what a contract can say about a map, and which of the two promises an order |
| 25 | `mod` and `use` | Modules inside one crate: privacy, paths and files, and the names that clauses and proofs give to a module's items |
| 26 | Closures and iterators | What a closure captures, and its contract. Iterator chains, and when a plain loop with an invariant is what can be proved |
| 27 | Threads | A claim that holds across threads, what a proof knows of a value behind a `Mutex`, and lock levels that prove a program free of deadlock |
| 28 | IO contracts | Writing a program's claim about its output yourself, over the log of its system calls |
| 29 | Async | `async fn` and `.await`, running a future to its end, and what a contract says of a future that is canceled |
| 30 | Unsafe code | What unsafe means when every build is proved: unchecked operations, raw pointers and safe wrappers, each as a proof obligation |
| 31 | SIMD | Vectors and their lanes: operators that wrap and need no proof, masks, and proving vector code against a plain spec |
| 32 | Assembly | An `asm fn`, whose machine code the build proves against its contract |

Parts 1 to 3 build on each other, so do them in order. The chapters of Part 4 each need only those three parts, so take them in any order, and leave out what you have no use for. `./rattlings check NAME` checks an exercise out of turn, and `./rattlings skip` with a chapter's folder, such as `27_threads`, leaves that chapter out.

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

- **An exercise** is a folder such as `exercises/00_intro/intro2/`. Its code is in `src/main.rt` or `src/lib.rt`. Beside it is a folder `proofs/`, which you can leave alone until an exercise sends you there, and later exercises also have `specs/`. Start with the comment at the top of the source file.
- **What to change** is marked with `TODO`. Edit the file, and run `./rattlings` again.
- **Done** means that the build passes, which in Rattle means that the exercise is proved, and that its tests pass if it has any. `./rattlings` then runs the program, if the exercise is one.
- **Stuck?** Ask for the hint. If that isn't enough, `solutions/` has a solved copy of every exercise.
- **A quiz** teaches nothing new. It has you write whole functions and contracts, where an exercise has you change a line or two, and its hint only names the exercises to look back at.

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

- `tools/check-all.sh` proves every solution and runs its tests, and makes sure that every exercise fails as it is handed out. [A workflow](.github/workflows/check.yml) runs it on each push to `main` and on each pull request, on a new machine that it sets up with `tools/setup.sh`.
- `tools/check-specs.sh` checks an exercise's AnTT specs and lemmas with AnTT alone, which takes seconds. It needs AnTT's own executable, which only a build from source has.
- `tools/pack-release.sh` packs a compiler that you built from source, for [a workflow](.github/workflows/release-toolchain.yml) to publish as the release that `tools/setup.sh` fetches.
- The [Dockerfile](Dockerfile) and [`.devcontainer/`](.devcontainer/devcontainer.json) are two of the sandboxes of [docs/SANDBOX.md](docs/SANDBOX.md). [A workflow](.github/workflows/sandbox.yml) builds both and checks exercises in them, whenever one of them or the setup changes.

Rattle ships two [Agent Skills](https://agentskills.io), `rattle` and `antt`, that teach AI models its syntax and proof workflow. We keep copies in [`.agents/skills/`](.agents/skills/) for writing the course material, with links to them in `.claude/skills/` for Claude Code. They refer to files in Rattle's repository, so set `RATTLE_HOME` first.

## License

Rattlings is released under the [MIT License](LICENSE). A few files come from Rattle and stay under the [Apache License 2.0](LICENSE-APACHE): the skills in `.agents/skills/`, and the exercises and build files that [NOTICE](NOTICE) lists.

Rattlings is inspired by [Rustlings](https://github.com/rust-lang/rustlings).
