# rattle-todo

A small command-line todo list written in [Rattle](https://github.com/anthropics/rattle). Keep a personal list of tasks, mark them done, and pick up where you left off.

This repo is a complete first Rattle app: modules, a file store, unit tests, and a Bazel build that lives next to a local Rattle checkout. Use it after you have a working compiler.

## Demo

A short session on an x86-64 Linux VM: start empty, add two tasks, finish one, remove the other, then clear the finished task.

<p align="center">
  <img src="assets/demo.gif" alt="Terminal demo of the todo CLI: add, list, finish, remove, and clear" width="420">
</p>

[Watch the MP4](assets/demo.mp4)

## Rattle, in brief

Rattle is Anthropic's research-preview language. Sujay Jayakar, Ben Driscoll, and Rohan Yadav built it. Anthropic published the code on GitHub on December 17, 2026, and Jayakar announced it the next day.

The language looks a lot like Rust. You can write ordinary-looking programs, add contracts when you want stronger claims, and ask the compiler to check those claims. The official pages are the place for the full story:

- [Rattle README](https://github.com/anthropics/rattle): goals, demos, and security notes
- [Language README](https://github.com/anthropics/rattle/blob/main/rattle/README.md): bootstrap, RAM, and time
- [Guide](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md): how to write a crate
- [Threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md): what a proof covers

This summary draws on that repository (December 17, 2026) and on Jayakar's [X posts](https://x.com/sujayakar314/status/2133978343532011879) and [Hacker News answers](https://news.ycombinator.com/item?id=50953345) from December 18-19, 2026.

## Insights worth keeping in mind

For the language itself, start with the links above. These notes are the ones that change how you use this sample.

**Treat Rattle as a research preview.** Read the [threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md) before you rely on a proof. The preview is for learning and feedback.

**A proved build of `todo` checks memory safety.** The crate starts with `#![dialect(Rust)]`, so a bad index or overflow panics, as in ordinary Rust. The unit tests and `scripts/smoke.sh` check that add, finish, rename, and remove do the right thing.

**Proofs are about MIR, the compiler's intermediate representation.** The step from Rattle source to MIR is trusted. If you add contracts later, review those contracts. A weak contract can still prove.

**Use the unproved target while you edit.** `bazel build //:todo_unproved` is the fast loop. `bazel build //:todo` is the proved binary.

**Build on x86-64 Linux with AVX2.** Bootstrap the compiler from source, using the RAM and time listed in the [language README](https://github.com/anthropics/rattle/blob/main/rattle/README.md). A Linux VM is the practical path from a Mac.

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

To iterate quickly:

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

Start with `src/main.rt`. The `#![dialect(Rust)]` line opts the crate into Rattle's Rust dialect. The other `.rt` files are modules: `priority`, `task`, `list`, and `store`.

A few habits show up throughout:

- A value has one owner. Functions that edit the list take `&mut List`.
- `Result` and `?` carry errors for a missing file or a bad store line.
- `src/main.rt` talks to argv and exit codes. The list rules stay in `src/list.rt`, and disk IO stays in `src/store.rt`.
- Comments in those files explain the store format, sort order, and what a proved build checks.

## License

MIT License. See [LICENSE](LICENSE).
