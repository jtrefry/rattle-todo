<p align="center">
  <img src="docs/brand/banner.jpg" width="100%" alt="rattle-todo: A complete first Rattle app. Small enough to read in one sitting. The picture is of Golden Hour, a red rattlesnake among golden trees.">
</p>

<h1 align="center">rattle-todo</h1>

<p align="center">
  <b>A command-line todo list in <a href="https://github.com/anthropics/rattle">Rattle</a>, small enough to read in one sitting.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/memory_safe-proved-12a071" alt="Memory safe: proved">
  <img src="https://img.shields.io/badge/status-research_preview-orange" alt="Status: research preview">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
</p>

<p align="center">
  <a href="#using-todo">Use it</a> · <a href="#read-the-code">Read the code</a> · <a href="#build">Build it</a> · <a href="#rattle-in-brief">What is Rattle?</a>
</p>

If you know a little Rust and want to see what a whole Rattle program looks like, start here. It has modules, a file store that survives a crash, unit tests, and a Bazel build, in about 600 lines and five files. It uses nothing but the standard library.

<p align="center">
  <img src="assets/demo.gif" alt="Terminal demo of the todo app: add two tasks, finish one, remove the other, and clear the finished one" width="420">
</p>

**Building something bigger?** [Rattle Web](https://github.com/jtrefry/rattle-web) is for websites and web apps, and [Rattle Tiny API](https://github.com/jtrefry/rattle-tiny-api) is for JSON APIs. They are frameworks for building with AI, where the compiler checks the work. [rattle-framework](https://github.com/jtrefry/rattle-framework) shows how the whole family fits together.

## Using `todo`

A new install starts empty. Each task has a title, a priority (`low`, `normal`, or `urgent`), and a done flag. The list prints every task, urgent first, then by title.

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

Indexes are the numbers from `todo list`. They change after a sort, a rename, or a removal, so print the list again before you use an index.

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

By default the list lives in `$HOME/.rattle-todo`. Set `TODO_FILE` to use another path:

```sh
TODO_FILE=/tmp/work.todo todo add review the proof
```

Each line is `done|priority|title`, where `done` is `0` or `1`:

```text
0|urgent|renew passport
1|normal|buy flour
```

Keep `|` and line breaks out of titles. Saves write a temporary file and then rename it over the store, so a crash during write leaves the previous list in place. A missing store counts as an empty list. A corrupt line is an error.

## Read the code

Start with `src/main.rt`. The `#![dialect(Rust)]` line turns on Rattle's Rust dialect.

| File | What it holds |
|---|---|
| `src/main.rt` | The command line: arguments and exit codes |
| `src/list.rt` | The list, and what may change it |
| `src/task.rt`, `src/priority.rt` | One task, and `low`, `normal`, or `urgent` |
| `src/store.rt` | Loading, checking, and safe saving |
| `scripts/smoke.sh` | A test of the whole program |

- A value has one owner. Functions that edit the list take `&mut List`.
- `Result` and `?` carry errors for a missing file or a bad line in the store.
- Comments in the files explain the store's format, the sort order, and what a proved build checks.

## Build

You need x86-64 Linux with AVX2, about 16 GiB of RAM to compile with an already-built compiler, and [Bazelisk](https://bazel.build/install/bazelisk) installed as `bazel`. This project pins Bazel 9.4.0.

Clone Rattle and this repository as siblings. Bootstrap Rattle with the steps in the [language README](https://github.com/anthropics/rattle/blob/main/rattle/README.md#building-from-source):

```sh
git clone https://github.com/anthropics/rattle.git
git clone https://github.com/jtrefry/rattle-todo.git

cd rattle/rattle
(cd ../antt && rustup target add x86_64-unknown-linux-musl)
./bootstrap.sh
```

Then build the todo app:

```sh
cd ../../rattle-todo
bazel build //:todo
```

The first proved build checks the Rattle standard library, which takes several minutes. Later builds reuse that work.

`MODULE.bazel` points at `../rattle/rattle`. If your Rattle checkout lives somewhere else, change that `local_path_override` path.

For a quicker rebuild:

```sh
bazel build //:todo_unproved
```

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

To try the commands against a temporary list:

```sh
./scripts/smoke.sh bazel-bin/todo
```

## See Rattle in a live game

[![A hiker on a forest path at a coiled golden rattlesnake, with a red ring that shows how far it can bite.](https://raw.githubusercontent.com/jtrefry/rattle-trail/main/docs/images/trail.jpg)](https://rattletrail.com)

`todo` is a small program. For a large one, **[play Rattle Trail now](https://rattletrail.com)**, free in your browser: a multiplayer 3D game with its servers in Rattle. The [game's code](https://github.com/jtrefry/rattle-trail) is open too.

## Rattle, in brief

Rattle is Anthropic's research-preview language. Sujay Jayakar, Ben Driscoll, and Rohan Yadav built it. Anthropic published the code on GitHub on December 17, 2026, and Jayakar announced it the next day.

The language looks a lot like Rust. You can write ordinary programs, add contracts when you want the compiler to check more, and read the official pages for the rest:

- [Rattle README](https://github.com/anthropics/rattle): goals, demos, and security notes
- [Language README](https://github.com/anthropics/rattle/blob/main/rattle/README.md): bootstrap, RAM, and time
- [Guide](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md): how to write a crate
- [Threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md): what a proof covers

Sources: the Rattle repository (December 17, 2026), and Jayakar's [X posts](https://x.com/sujayakar314/status/2133978343532011879) and [Hacker News answers](https://news.ycombinator.com/item?id=50953345) from December 18-19, 2026.

## Notes

**Treat Rattle as a research preview.** Read the [threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md) before you rely on a proof.

**A proved build of `todo` checks memory safety.** The crate starts with `#![dialect(Rust)]`, so a bad index or overflow panics, as in ordinary Rust. The unit tests and `scripts/smoke.sh` check that add, finish, rename, and remove do the right thing.

**Proofs are about MIR, the compiler's intermediate representation.** The compiler trusts its translation from Rattle source to MIR. If you add contracts later, review those contracts. A weak contract can still prove.

**Use the unproved build while you edit.** `bazel build //:todo_unproved` is quicker. `bazel build //:todo` is the proved binary.

**Build on x86-64 Linux with AVX2.** Bootstrap the compiler from source, using the RAM and time listed in the [language README](https://github.com/anthropics/rattle/blob/main/rattle/README.md). From a Mac, use a Linux VM.

The snake at the top is Golden Hour, one of the rare ones to be found in [Rattle Trail](https://github.com/jtrefry/rattle-trail), a multiplayer 3D game with its servers in Rattle.

## License

MIT License. See [LICENSE](LICENSE). An independent project, not affiliated with Anthropic.
