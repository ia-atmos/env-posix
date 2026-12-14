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

## Open questions

- The scope of the first version (which areas and functions).
- The serial API: names, polled and events.
- How the program names the module under `--env` (a global `posix`?).
- `env.cfg`: none needed for libc only (and it is not read by a plain
  import).

## Pending

- Nothing is implemented yet.
