# API: env-posix

A POSIX binding for Atmos. It is a module, `posix.atm`, whose value is a
table with one table per area:

```
import io
val posix = import "../env-posix/posix.atm"

if !posix.fs.exists("out") {
    val ok, msg, name = posix.fs.mkdir("out")
    if !ok {
        io.write(msg, "\n")
    }
}
print(posix.fs.dir("out"))
```

The path of an `import` is relative to the file that imports: a program
points at a clone of env-posix beside its own (`../env-posix/posix.atm`
from a file at the root of the program), as it does for an environment.

The functions below need no environment (no `--env`).

## Errors

Errors are by return, as `io.open` and `os.remove`: a function that fails
evaluates to `nil, msg, name`:

- `msg`: the path and the message of the system, as
  `"out : File exists"`;
- `name`: the name of the errno, as `"EEXIST"`, `"ENOENT"`, `"EACCES"`,
  `"ENOTDIR"` (`"E?"` for one that the binding does not list).

An invalid argument (a path that is not a string) is an error of the
program, with a message as its value:
`invalid text : expected bytes : got nil`.

## Files (`posix.fs`)

| Operation | Result |
|-----------|--------|
| `posix.fs.mkdir(path, [perm])` | creates a directory, and evaluates to `true`. Only the last level is created: a missing parent is the error `"ENOENT"`, and an existing path is `"EEXIST"`. The permissions default to `0777` (`511`), under the umask of the process. |
| `posix.fs.dir(path)` | the names in a directory, as a vector of strings, with no `"."` and `".."`, sorted by their bytes |
| `posix.fs.exists(path)` | `true` if the path exists (a file, a directory, or any other), or `false`. It never fails. |
