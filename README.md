# env-posix

A POSIX binding for [Atmos](https://github.com/ia-atmos/lang), for what
standard C does not have (`os.*` in Atmos is only standard C): directories,
and, to come, the serial line.

```
val posix = import "../env-posix/posix.atm"

posix.fs.mkdir("out")               ;; true, or nil, msg, name
print(posix.fs.dir("."))            ;; the names, sorted
print(posix.fs.exists("out"))       ;; true
```

- `posix.atm`: the module, with the C and the API (`posix.fs.*`).
- `doc/api.md`: the API.
- `tst/`: the tests (`make test`, with the compiler in `../lang`, or
  `LANG=<dir>`), which run plain and with the address sanitizer.
- Lang pin: main 362e041a (2026-12-22), the commit the tests pass on.

The module needs no environment. An `env.atm`, for the events of the
serial line under `--env`, comes with that binding.
