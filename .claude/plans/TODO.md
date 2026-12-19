# env-posix: TODO and decisions

A POSIX binding for Atmos, so that the ports stop embedding C for it
(serial line, mkdir, directory listing, ...). `os.*` in lang is only
standard C (atmos-libs #40, #41a), so the POSIX functions live here.

## Decisions

Each decision is the author's, recorded with his words.

- **#1 Layout and names (2026-12-14).** Two files: `posix.atm`, a module
  with all the C (in a `:prelude.c`) and the API, ending in its exported
  table, with one sub-table per area (`posix.serial.*`, `posix.fs.*`);
  and `env.atm`, which imports `posix.atm` and ends with the driver table
  (`fd`, `step`, `finalize`). A client that needs no events imports
  `posix.atm` alone, with no `--env`.
  The author: "sim, posix.atm + env.atm com sub-tabelas por área".
- **#2 Order (2026-12-14).** The `fs` functions come first (asked the
  scope of the first version, `serial` + `fs` + `clock`, the author:
  "1o os de fs"). The rest of the scope is not decided.
- **#3 The `fs` functions (2026-12-14).** `posix.fs.mkdir(path, [perm])`
  (one level, `perm` defaults to `0777`, under the umask);
  `posix.fs.dir(path)` (a vector of the names, with no `.` and `..`,
  sorted); `posix.fs.exists(path)` (a boolean, `access(path, F_OK)`).
  All synchronous. Compared with luaposix, LuaFileSystem, Python and
  Node at his request; sorting is our addition.
  The author: "sim, mkdir, dir ordenado e exists".
- **#4 Errors of `fs` (2026-12-14).** By return, as `io.open` and
  `os.remove`: `mkdir` gives `true`, or `nil, msg, name`; `dir` gives the
  vector, or `nil, msg, name`; `name` is that of the errno (`"EEXIST"`,
  `"ENOENT"`). `exists` never fails. An invalid argument (a path that is
  not a string) is an error of the program.
  The author: "Retorno".

## Open questions

- The scope after `fs` (`serial`, `clock`, processes). Proposed to the
  author (2026-12-14): drop `clock` (no approved client needs it),
  `serial` next. Undecided; kept open in the review (`doc/doubts.md` D1).
- The name of an error: a string or a tag (`doc/doubts.md` D2).
- The serial API: names, polled and events.
- How the program names the module under `--env` (a global `posix`?).
- `env.cfg`: none needed for libc only (and it is not read by a plain
  import).

## Pending

- `posix.fs` (#3, #4) is implemented: `posix.atm`, `tst/fs-01`,
  `doc/api.md`. No `env.atm` yet: it comes with the serial line, the
  first area with a driver (`fd`, `step`).
- The message of an invalid path is the one of `$x:text`
  (`invalid text : expected bytes : got nil`), not one of its own.
