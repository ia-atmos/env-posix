# Doubts of the general review (2026-12-19)

The review asked by `atmos` for the author (lang main 99c2ba4): migrate
(`MIGRATE.md`), review against `PORTS.md` section 0, review against
`IDIOMS.md`. Doubts are decided on the conservative side; the author
reads this file at the end.

## D1. The next area: drop `clock`, `serial` next

- What: the question open with the author since 2026-12-14 (pico-1oom can
  seed its RNG with `math.random` after `math.randomseed()`; the clock of
  env-iup's test is C by design, so no approved client needs `clock`).
- Options: (a) drop `clock` and do `serial` next; (b) keep both open.
- Choice: (b), no change now. The serial binding is not part of this
  review.
- Why: an API scope decision is the author's; `atmos` asked to decide
  open questions on the conservative side.

## D2. The name of an error is a string, not a tag

- What: `posix.fs.mkdir` and `posix.fs.dir` give `nil, msg, name` with
  `name` a string (`"EEXIST"`, decision #4). A string literal in `==` is
  a compile error (lang MIGRATE 9.2), so a client writes
  `name ?? ("EEXIST")` or `is.deep(name, "EEXIST")` (since lang `sub`,
  2026-12-19, `??` compares texts by content again). IDIOMS `env-decodes`
  (SHOULD, uncertain) asks that what a library encodes be decoded into
  tags, and env-uv names its errors with tags (`:error.EEXIST`).
- Options: (a) keep the string; (b) a tag, `:EEXIST` (`name == :EEXIST`);
  (c) a tag under `:error`, as env-uv (`:error.EEXIST`).
- Choice: (a), no change.
- Why: an API change; decision #4 is the author's. Proposed to him: (b)
  or (c). No client compares the name today (pico-frescogo ignores the
  result of `mkdir`; pico-1oom tests `exists` first).

## D3. Step 2 (PORTS.md section 0) has nothing to rewrite

- What: `posix.atm` has no task, no event, no await and no field that
  selects what runs next: three synchronous functions over libc.
- Choice: no change, and no `doc/<name>-labels.md` (there is no state
  machine). The serial binding, with events, will be the first.

## D4. The error of a native is read back through a variable

- What: `posix.fs.dir` gets the errno from C into `var e` by `a_set`,
  then tests it in Atmos.
- Options: (a) keep; (b) build `nil, msg, name` in C and push them.
- Choice: (a). It is data (an errno), not a state; the three values are
  built in one place (`posix_fail`) for both functions.
