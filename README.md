# rattle-todo

A command-line todo list written in [Rattle](https://github.com/anthropics/rattle), Anthropic's research-preview language for programs that can be checked down to the executable.

This repository is a small, complete Rattle application: modules, a persistent store, unit tests, and a Bazel build that sits outside the Rattle tree.

## Demo

A 26-second session on the `rattle-build` VM: start from an empty list, add two tasks, list them, finish one, remove the other, then clear the finished task.

<p align="center">
  <img src="assets/demo.gif" alt="Terminal demo of the todo CLI: add, list, finish, remove, and clear" width="420">
</p>

[Watch the MP4](assets/demo.mp4)

## What Rattle is

Rattle is a Rust-like, dependently typed language. Its syntax, ownership model, and standard library follow Rust. Functions can carry `requires` and `ensures` contracts written in AnTT, a proof assistant bundled with the compiler. Those contracts become proof obligations over MIR, Rattle's intermediate representation. Verified backends then lower MIR to an x86-64 Linux executable and prove that the lowering preserves the program's meaning.

The project has three stated goals:

- **Correctness.** Memory safety is the default. The same machinery can scale up to functional correctness proofs, and a verified program states the assumptions it makes about its environment.
- **Fast compilation.** The authors aim for debug builds about 10 times faster than Rust, and for incremental rebuilds under 100 ms from an edit to a binary.
- **Fast binaries.** Rattle is meant for systems work, from kernels and drivers to language runtimes. It includes a verified, self-hosted O3 backend intended to compete with LLVM O3.

The GitHub repository ships three artifacts:

| Folder | Contents |
| --- | --- |
| [`rattle/`](https://github.com/anthropics/rattle/tree/main/rattle) | The language: compiler, program logic, standard library, and examples |
| [`antt/`](https://github.com/anthropics/rattle/tree/main/antt) | AnTT, the dependent type theory and proof assistant used for contracts and proofs |
| [`x86-model/`](https://github.com/anthropics/rattle/tree/main/x86-model) | A formal model of x86 processors and Linux processes, in Lean and AnTT |

Rattle also has a Rust dialect. A crate that starts with `#![dialect(Rust)]` can look like ordinary Rust: overflows and bad indexes panic, and the compiler still proves memory safety. That proof does not show that the program computes the right answer.

Rattle is a research preview. Anthropic describes it as not maintained, not accepting contributions, and not security audited. It currently targets x86-64 Linux with AVX2 only. There are no official prebuilt binaries. Using the compiler needs about 16 GiB of RAM. Bootstrapping it from source needs about 32 GiB and takes four to six hours.

## Who released it, and when

Anthropic published Rattle on GitHub on **December 17, 2026**, as [`anthropics/rattle`](https://github.com/anthropics/rattle). The first commit is [`3237c14`](https://github.com/anthropics/rattle/commit/3237c1496bb7566637d2bacf51c67d8c984d4e56), titled "Initial release", authored by Sujay Jayakar (`antsujay`). The code is licensed under Apache 2.0. Copyright is held by Anthropic PBC.

The language was created by **Sujay Jayakar**, **Ben Driscoll**, and **Rohan Yadav**. Jayakar announced the release on X and answered questions on [Hacker News](https://news.ycombinator.com/item?id=50953345) on December 18, 2026. He described the drop as an early research artifact: the team wanted to share the ideas and collect feedback for later iterations.

This todo app is an independent sample. It is not part of Anthropic's Rattle repository. The next section lists the official and creator sources behind that summary, then explains why Rattle was built and what a developer should take from the research preview.

## Sources and dates

The dates below are the publication or last-update times of each source, in UTC. Repository files are dated to the single "Initial release" commit, because that is the only commit on `main` as of December 19, 2026. Pages were read on December 19, 2026.

Anthropic's newsroom, research index, and official X account did not publish a Rattle announcement. The GitHub repository, the three creators, and their own posts are the official record.

### Anthropic GitHub repository

| Source | Date | What it establishes |
| --- | --- | --- |
| [Repository metadata](https://api.github.com/repos/anthropics/rattle) for [`anthropics/rattle`](https://github.com/anthropics/rattle) | Created December 17, 2026, 15:10:54 UTC; last push December 17, 2026, 18:59:46 UTC | Public Apache-2.0 repository under the Anthropic organization. No homepage, description, topics, releases, or tags. |
| [Initial release commit `3237c14`](https://github.com/anthropics/rattle/commit/3237c1496bb7566637d2bacf51c67d8c984d4e56) | December 17, 2026, 18:59:25 UTC | Sole commit, authored by Sujay Jayakar (`antsujay`). |
| [Root README](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/README.md) | December 17, 2026 | Goals, motivation, artifacts, demos, security limits, open questions, and related work. |
| [`rattle/README.md`](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/README.md) | December 17, 2026 | How contracts, the Rust dialect, the verified backend, and bootstrapping work. Hardware, RAM, and time requirements. |
| [Guide](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/GUIDE.md) | December 17, 2026 | How to write a crate, start in the Rust dialect, write contracts, and what the language still lacks. |
| [Threat model](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/THREAT_MODEL.md) and [details](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/THREAT_MODEL_DETAILS.md) | December 17, 2026 | Trusted base, machine assumptions, known holes, and what a proved build actually guarantees. |
| [`antt/README.md`](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/antt/README.md) | December 17, 2026 | AnTT is designed for agent-authored verification. Trusted base, slow kernel, and unpublished Lean soundness proof. |
| [`x86-model/README.md`](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/x86-model/README.md) | December 17, 2026 | Formal x86 and Linux model. Match with real systems is tested, not proved. |
| [Verified zlib example](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/examples/zlib/README.md) and [verified ray tracer](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/examples/ray_tracer/README.md) | December 17, 2026 | Official demos of a small specification, a fast implementation, and a proof down to x86. |
| [Rattle agent skill](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/skills/rattle/SKILL.md) | December 17, 2026 | Intended workflow for writing and proving programs, including the warning that a weak contract can still prove. |
| [`NOTICE`](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/NOTICE) and [`LICENSE`](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/LICENSE) | December 17, 2026 | Copyright 2026 Anthropic PBC. Apache License 2.0, with third-party notices. |
| [Related work](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/RELATED_WORK.md) | December 17, 2026 | Academic and compiler work the project builds on. |
| [GitHub releases](https://github.com/anthropics/rattle/releases) and [tags](https://github.com/anthropics/rattle/tags) | Checked December 19, 2026 | Empty. There are no official prebuilt binaries. |

### Creator posts on X

Jayakar's account is the public announcement channel. Driscoll's X account had no posts when checked. No Rattle announcement was found on a Yadav X account. The official Anthropic account [`@AnthropicAI`](https://x.com/AnthropicAI) posted other December 17-18 items and did not post Rattle.

| Source | Date | What it establishes |
| --- | --- | --- |
| [Announcement](https://x.com/sujayakar314/status/2133978343532011879) | December 18, 2026, 17:30:59 UTC | Jayakar, Driscoll, and Yadav created Rattle. They released it early to share the ideas and seek community feedback. |
| [Team credit](https://x.com/sujayakar314/status/2133978579503657340) | December 18, 2026, 17:31 UTC | The work was a team effort. Driscoll, Yadav, and other colleagues contributed. |
| [Shout-out](https://x.com/sujayakar314/status/2133987295451893947) | December 18, 2026, 18:06 UTC | Jayakar credits Driscoll and Yadav by name. |
| [Designed to be formalized](https://x.com/sujayakar314/status/2133990100644290694) | December 18, 2026, 18:17 UTC | Rattle was designed from the start for formalization, with a verified compiler. The x86 model is meant to help other languages too. |
| [RustBelt foundations](https://x.com/sujayakar314/status/2133990742184063107) | December 18, 2026, 18:20 UTC | The design builds on academic work on Rust's foundations, especially RustBelt. |
| [Not ready for production](https://x.com/sujayakar314/status/2133994492193865730) | December 18, 2026, 18:35 UTC | The release is for early feedback. The team wants to address open issues before recommending production use. |
| [x86 only, no binaries](https://x.com/sujayakar314/status/2133998738754712043) | December 18, 2026, 18:52 UTC | The research preview targets x86 only. Users must bootstrap the compiler themselves. |
| [Origin at Anthropic](https://x.com/sujayakar314/status/2134001040043507950) | December 18, 2026, 19:01 UTC | The project originated at Anthropic. Driscoll and Yadav did their PhDs in the same Stanford lab. The team took a lot from Driscoll's Morphic research. |
| [User-space x86 Linux](https://x.com/sujayakar314/status/2134108584980172891) | December 19, 2026, 02:08 UTC | Current targets are x86 Linux user programs only. |
| [No kernel target yet](https://x.com/sujayakar314/status/2134176462186152179) | December 19, 2026, 06:38 UTC | There is no freestanding target, so Rattle is not suitable for writing kernels yet. |

The announcement quote-tweets [Deedy Das](https://x.com/deedydas/status/2133975876870234409) from December 18, 2026, 17:21:11 UTC. Das is not a creator. That post is context for the public discussion, not an official source.

### Creator comments on Hacker News

| Source | Date | What it establishes |
| --- | --- | --- |
| [Story: Anthropic's Rattle Language](https://news.ycombinator.com/item?id=50953345) | December 18, 2026, 16:15:01 UTC | Community thread pointing at the GitHub repository. The submitter is not a creator. |
| [AMA opening](https://news.ycombinator.com/item?id=50954454) by Jayakar | December 18, 2026, 17:24:10 UTC | Same three creators. Shared early as a research artifact to collect feedback. |
| [Purpose of the preview](https://news.ycombinator.com/item?id=50955111) by Jayakar | December 18, 2026, 18:13:34 UTC | Show that systems software can be fully verified down to an O3 binary, and gather feedback for later iterations. |
| [Why x86](https://news.ycombinator.com/item?id=50955126) by Jayakar | December 18, 2026, 18:14:21 UTC | The team picked one target for the preview. The x86 model is meant to be useful to other formalization projects. |
| [Two languages](https://news.ycombinator.com/item?id=50955457) by Jayakar | December 18, 2026, 18:36:09 UTC | AnTT is the dependently typed proof language. Rattle stays close to Rust. Contracts and ghost fields join them. One reading: Rattle is a surface language for embedding MIR in AnTT. |
| [Guarantee list](https://news.ycombinator.com/item?id=50955535) by Jayakar | December 18, 2026, 18:41:31 UTC | User programs on Linux always carry subtle assumptions. The goal is a complete list that can later be driven down. |
| [Hoare triples](https://news.ycombinator.com/item?id=50955638) by Jayakar | December 18, 2026, 18:48:49 UTC | Verus and RefinedRust were strong influences. The core idea is still Hoare-style contracts. |
| [Memory safety as the default theorem](https://news.ycombinator.com/item?id=50955803) by Jayakar | December 18, 2026, 18:59:43 UTC | Memory safety is useful even before a programmer writes a functional specification. |
| [Weak fairness](https://news.ycombinator.com/item?id=50956033) by Yadav | December 18, 2026, 19:15:45 UTC | The model assumes weak fairness at both the x86 and MIR levels. |
| [FFI and governance](https://news.ycombinator.com/item?id=50956103) by Jayakar | December 18, 2026, 19:20:15 UTC | Foreign calls are C-only. Governance is still a research preview. |
| [Trusted frontend](https://news.ycombinator.com/item?id=50956206) by Yadav | December 18, 2026, 19:28:35 UTC | Surface-to-MIR lowering is trusted because the surface language has no formal semantics. MIR-to-x86 lowering is verified. |
| [Proofs are about MIR](https://news.ycombinator.com/item?id=50956637) by Jayakar | December 18, 2026, 20:05:38 UTC | A frontend bug can produce a true theorem about the wrong program. |
| [`no_std` not finished](https://news.ycombinator.com/item?id=50956656) by Jayakar | December 18, 2026, 20:07:14 UTC | The language and library were designed for a no-std subset, but that path is not set up end to end. |
| [Why not Lean](https://news.ycombinator.com/item?id=50957144) by Jayakar | December 18, 2026, 20:52:02 UTC | The project needed Rust-level memory control, inline assembly, and performance, without a trusted language runtime. |
| [Ray tracer demo](https://news.ycombinator.com/item?id=50957335) by Yadav | December 18, 2026, 21:10:45 UTC | The ray tracer is the compelling demo: a physics specification connected mechanically to a high-performance implementation. |
| [AnTT kernel](https://news.ycombinator.com/item?id=50958337) by Driscoll | December 18, 2026, 22:33:20 UTC | Kernel correctness is paramount. AnTT has a small kernel, agent red-teaming, and a second slow kernel proved with Aeneas. That proof is unreleased. |
| [Agent as compiler](https://news.ycombinator.com/item?id=50958749) by Driscoll | December 18, 2026, 23:11:13 UTC | One design lens: Rattle is a target language for AnTT, and the agent is a compiler. Rust-like code keeps the AnTT-to-Rattle link manageable. |
| [Contracts matter more than proofs](https://news.ycombinator.com/item?id=50959112) by Driscoll | December 18, 2026, 23:40:05 UTC | A binary that meets its contract meets the contract, even if lowering was imperfect. A memory-safety-only spec can still accept the wrong program, such as `return 0`. |
| [Parser-spec follow-up](https://news.ycombinator.com/item?id=50962427) by Jayakar | December 19, 2026, 07:06:08 UTC | Capturing developer intent, including surprises, in a formal spec is still an open design problem. |

### Creator sites and related official pages

| Source | Date | What it establishes |
| --- | --- | --- |
| [Sujay Jayakar on X](https://x.com/sujayakar314) | Profile read December 19, 2026 | Bio: applied formal methods at Anthropic. |
| [Benjamin Driscoll](https://benjamindriscoll.com/) | Read December 19, 2026 | Stanford PhD student in programming languages. The page does not mention Rattle. |
| [Morphic](https://morphic-lang.org/) | Read December 19, 2026 | Driscoll's functional language research, cited by Jayakar as an influence. Morphic still has a trusted runtime. |
| [Rohan Yadav](https://rohany.github.io/) | Read December 19, 2026 | Anthropic member of technical staff working on applied formal methods. The homepage does not mention Rattle. |
| [Yadav, LLM verification experience](https://rohany.github.io/blog/llm-verification-experience/) | June 26, 2026 | Background, not a Rattle announcement. LLMs can mechanize proofs quickly, while humans still have to check theorem statements and the formal model. |
| [Anthropic newsroom](https://www.anthropic.com/news) | Checked December 19, 2026 | No Rattle post. Nearby items include Claude Conjectures on December 17, 2026. |
| [Anthropic research](https://www.anthropic.com/research) | Checked December 19, 2026 | No Rattle post. |
| [Anthropic GitHub organization](https://github.com/anthropics) | Checked December 19, 2026 | Hosts `anthropics/rattle`. The organization page does not describe the language. |

## Why Rattle was created

Anthropic's README states the purpose directly. The team built Rattle so developers can write high-performance, general-purpose programs with strong correctness guarantees and a relatively small trusted codebase. The design is meant to scale to large codebases and to smarter models, which can mechanize proofs for more complex implementations. The authors treat formal verification as critical technology for correct and secure software once LLMs write most code.

Jayakar's public posts add the release strategy. The team put the work out early as a research artifact, to share the ideas and collect feedback while they keep working. On Hacker News he said the preview has two jobs: show that fully verifying systems software down to an O3 binary is possible, and gather comments that will shape later versions. He also said the team is committed to the project, and that they would not recommend production use until open issues are addressed.

The technical bet is specific. Existing proof assistants such as Lean, Agda, and AnTT are functional languages. Jayakar said it is not natural to extend Lean into a language that manipulates memory, uses inline assembly, and reaches Rust-level performance. Morphic, Driscoll's earlier work, showed that a functional language can be optimized aggressively, but it still trusts a language runtime. Rattle is aimed at programs that need to be written without that extra trusted layer: browsers, kernels, drivers, language runtimes, and other systems code.

The architecture follows from that bet. AnTT is the dependently typed language for specifications and proofs. Rattle is the systems language, kept close to Rust so ownership, borrows, and the standard library stay familiar. Contracts in the style of Verus and RefinedRust join the two. Jayakar described one useful reading of the project: Rattle is a surface language for writing a deep embedding of MIR in AnTT and proving facts about that embedding. Driscoll offered a second reading aimed at AI-written code: Rattle is a compilation target, and the agent is the compiler that produces the implementation and the proof.

## Problems it solves

Rattle is aimed at a cluster of problems that ordinary systems languages and ordinary proof assistants leave open.

**Correctness that reaches the executable.** Tests and code review can miss bugs. A proof about source code still leaves the compiler, the optimizer, and the machine unchecked. Rattle's stated goal is end-to-end verification of a general-purpose program, down to the bytes that run on the target processor. Functions carry `requires` and `ensures` contracts. Those contracts become proof obligations over MIR. Verified backends then lower MIR to an x86-64 Linux executable and prove that the lowering preserves meaning.

**Memory safety without a handwritten specification.** Jayakar called memory safety a useful theorem "out of the box." A proved Rattle program is meant to be free of undefined behavior even if the author never wrote a functional specification. The Rust dialect is the on-ramp: a crate can look like ordinary Rust, panicking on overflow or a bad index, and still receive a memory-safety proof. That proof does not show that the program computes the right answer.

**Functional correctness for large, fast programs.** Memory safety is the floor. The same machinery is meant to scale to functional proofs of large systems. The official demos are the evidence the authors chose to publish: a verified compiler for a small expression language, a verified zlib whose preliminary benchmark decompresses about 1.5 times as fast as libdeflate, and a verified ray tracer whose specification is tied to the rendering equation and whose fast implementation uses floating point, SIMD, and threads.

**A smaller trusted story than "read every proof."** The threat model says that, given a correct trusted base, a reader can trust a program without reading its proofs, even if the proof author was careless. Proofs cannot contain holes or add their own axioms. Specifications cannot depend on the `proofs/` folder. The remaining human job is to review the contracts, the specifications, and the definitions those contracts import.

**Verification that can keep up with generated code.** The README says the design should scale as models get better at mechanizing proofs. AnTT is explicitly designed for large projects whose proofs are mostly agent-authored. Its solvers favor predictable algorithms, even when a user or agent must add annotations. The repository also ships agent skills for writing and proving Rattle programs. Yadav's June 2026 essay, written before this release, is the nearby idea: once a theorem statement is right, a checker can accept a machine-written proof without a human reading every line.

**Compilation and runtime speed as first-class goals.** Verified languages often pay a large compile-time or run-time cost. Rattle aims for debug builds about 10 times faster than Rust, incremental rebuilds under 100 ms from an edit to a binary, and a verified self-hosted O3 backend competitive with LLVM O3. Those numbers are goals in the research preview. The repository does not publish a timing table for them.

**A machine model that other projects can reuse.** Proofs currently end at Anthropic's model of x86 and Linux. Jayakar said the team picked one target for the preview and hoped the model would help other languages' formalization work. The model is executable: the repository shows Linux booting on it, and user programs such as GCC, Python, Java, nginx, and Doom running on it.

## Insights developers should understand

These points come from the official docs and the creators' own answers. They matter more than the headline claims.

**This is a research preview.** The repository says Rattle is not maintained, is not accepting contributions, and is not security audited. It should not be used to deploy software or to verify untrusted code. AnTT and Rattle both have known holes, and the authors say there may be more. Jayakar said the team wants feedback now and would not recommend production use until open issues are closed.

**A proved build is a claim about MIR, under a listed trusted base.** The surface language has no formal semantics yet. Lowering Rattle source to MIR is trusted. If that frontend emits the wrong MIR, the checker can prove a true theorem about the wrong program. The official audit notes dozens of frontend, foreign-code, and contract bugs, some still open. Yadav and Jayakar both said this plainly on Hacker News.

**Review the contracts.** Driscoll's point is the one to remember: a binary that satisfies its contract satisfies that contract. If the contract only asks for memory safety, `return 0` can pass. The agent skill says the same thing in operational form: a contract can be too weak and still prove, so a careful author breaks the body on purpose and checks that the build then fails. Contracts can also say less than they appear to. A pattern such as `Some LIMIT` binds a new name and matches any `Some`.

**Memory safety is not functional correctness, and a verdict is not a successful run.** A verified program can still panic, loop, or print the wrong answer if the contract allows it. It can also abort by running out of stack, heap, or threads. The backend theorem allows a stack overflow at any call, so a program that overflows immediately can still satisfy its contract. Running the proved executable is still required to see that it makes progress.

**Unproved builds have no guarantees.** `rattle build --unproved` and `proved = False` skip proofs so iteration is fast. The docs say even safe-looking code can then corrupt memory. Use that mode to develop. Do not treat its binary as verified.

**The proof stops at a tested machine model.** The match between the x86/Linux model and real hardware and kernels is tested, not proved. Nothing checks the environment assumptions at run time. The main ones include an x86-64-v3 processor, a kernel that behaves as Linux 6.18 intends, no attached debugger, and no writes to the process through `/proc`, including by the program itself. Yadav said the concurrency model assumes weak fairness.

**The shipped compiler is trusted, not verified.** Theorems about the compiler source do not automatically apply to the `rattle` executable, because that executable statically links unverified AnTT and musl and is built without checking its own proofs. The bootstrap rechecks backend proofs with AnTT alone for that reason. AnTT's fast kernel is trusted. A slower kernel has an Aeneas proof of its rules, and the authors have not published that proof.

**The current platform is narrow.** The research preview targets x86-64 Linux user programs with AVX2. There are no official binaries, so every user bootstraps from source. Bootstrapping needs about 32 GiB of RAM and four to six hours. Using an already built compiler needs about 16 GiB. There is no macOS target, no ARM target, no WASM target, and no freestanding kernel target. Jayakar said a `no_std` path was designed but is not set up end to end. There is no package registry. Builds assume a Bazel monorepo-style layout.

**Foreign code is an axiom.** Calls into C take the declared contract as an axiom. One false axiom voids the guarantees, including memory safety. A program that foreign code calls into currently needs an unproved build. Incremental adoption inside an existing Rust crate graph is an open question, not a finished feature.

**AI is part of the intended workflow, and it does not replace specification review.** The repository ships skills so a model can write and prove Rattle. The threat model still requires a human to review contracts and specifications. Jayakar said on December 19 that capturing what a developer meant, including what would surprise them, remains an open design problem. A passing proof shows that the checked statement holds of the checked MIR. It does not show that the statement was the right one.

**This todo app is a sample of the dialect, not a verified specification of a todo list.** A proved build of `todo` shows memory safety of the executable. The unit tests and `scripts/smoke.sh` check the command-line behavior. The app does not carry functional contracts for add, finish, rename, or remove.

## What this app does

`todo` keeps a personal task list in a plain text file. A new install starts empty. Each task has a title, a priority (`low`, `normal`, or `urgent`), and a done flag. The list prints unfinished and finished tasks together, urgent first, then by title.

```text
$ todo
no tasks

$ todo add urgent renew passport
0. [ ] renew passport (urgent)
1 of 1 still open

$ todo add buy flour
0. [ ] renew passport (urgent)
1. [ ] buy flour (normal)
2 of 2 still open

$ todo finish 1
0. [ ] renew passport (urgent)
1. [x] buy flour (normal)
1 of 2 still open
```

Indexes are the numbers printed by `todo list`. They change after a sort, a rename, or a removal, so read the list again before you act on an index.

### Commands

| Command | What it does |
| --- | --- |
| `todo` or `todo list` | Print the list |
| `todo add TITLE...` | Add a normal-priority task |
| `todo add urgent TITLE...` | Add a task with `low`, `normal`, or `urgent` |
| `todo finish INDEX` | Mark a task done (`done` is an alias) |
| `todo rename INDEX TITLE...` | Change a title |
| `todo rm INDEX` | Delete a task (`remove` and `delete` are aliases) |
| `todo clear` | Drop finished tasks |
| `todo help` | Print usage |

Successful commands print the updated list. Usage errors exit with status 2. Other failures, such as a missing index or a duplicate title, exit with status 1.

### Where tasks are stored

By default the list lives in `$HOME/.rattle-todo`. Set `TODO_FILE` to use another path:

```sh
TODO_FILE=/tmp/work.todo todo add review the proof
```

Each line is `done|priority|title`, where `done` is `0` or `1`:

```text
0|urgent|renew passport
1|normal|buy flour
```

Titles cannot contain `|` or a line break. Saves write a temporary file and then rename it over the store, so a crash during write does not leave a half-written list. A missing store is treated as an empty list. A corrupt line is an error.

## Requirements

- x86-64 Linux with AVX2
- About 16 GiB of RAM to compile a program with the already-built Rattle compiler
- [Bazelisk](https://bazel.build/install/bazelisk) installed as `bazel` (this project pins Bazel 9.4.0)
- A local checkout of [anthropics/rattle](https://github.com/anthropics/rattle) with a bootstrapped compiler at `rattle/build/rattle`

macOS and ARM machines cannot run the current Rattle toolchain. Build on an x86-64 Linux host or VM.

## Build

Clone Rattle and this repository as siblings, then bootstrap Rattle if you have not already:

```sh
git clone https://github.com/anthropics/rattle.git
git clone https://github.com/jtrefry/rattle-todo.git

cd rattle/rattle
(cd ../antt && rustup target add x86_64-unknown-linux-musl)
./bootstrap.sh
```

The bootstrap writes `rattle/rattle/build/rattle`. Then build the todo app:

```sh
cd ../../rattle-todo
bazel build //:todo
```

The first proved build checks the Rattle standard library, which takes several minutes. Later builds reuse that work.

`MODULE.bazel` points at `../rattle/rattle`. If your Rattle checkout lives somewhere else, change that `local_path_override` path.

To iterate without proofs:

```sh
bazel build //:todo_unproved
```

Rattle makes no guarantees for an unproved build, including for safe-looking code.

Install the proved binary:

```sh
mkdir -p "$HOME/bin"
cp bazel-bin/todo "$HOME/bin/todo"
export PATH="$HOME/bin:$PATH"
```

Add the `PATH` line to your shell startup file if you want `todo` in every new session.

## Test

Unit tests live next to the code they cover. A proved build already checks them. To run them:

```sh
bazel test //:todo_test
```

An end-to-end check against a temporary store:

```sh
./scripts/smoke.sh bazel-bin/todo
```

## Layout

```text
src/main.rt        command-line interface
src/list.rt        in-memory list and mutations
src/task.rt        one task
src/priority.rt    low, normal, urgent
src/store.rt       load, parse, and atomic save
scripts/smoke.sh   CLI smoke test
assets/demo.mp4    screen recording of a todo session
assets/demo.gif    the same recording, for the README
BUILD.bazel        rattle_binary and rattle_test rules
MODULE.bazel       Bazel module that depends on a local Rattle checkout
```

The program is written in Rattle's Rust dialect. A successful proved build shows that the executable is memory safe. It does not prove that every command updates the list correctly. The unit tests and `scripts/smoke.sh` check that behavior.

## Reading the code

Start with `src/main.rt`. The `#![dialect(Rust)]` line opts the crate into Rattle's Rust dialect, which is the usual way to write a first program. The other `.rt` files are modules: `priority`, `task`, `list`, and `store`.

A few Rattle and Rust habits show up throughout:

- A value has one owner. Functions that edit the list take `&mut List`.
- `Result` and `?` carry errors instead of panicking on a missing file or a bad store line.
- `src/main.rt` is the only file that talks to argv and exit codes. The list rules stay in `src/list.rt`, and disk IO stays in `src/store.rt`.
- Comments in those files explain the store format, sort order, and why a proved build is not a proof of functional correctness.

## License

Apache License 2.0. See [LICENSE](LICENSE).
