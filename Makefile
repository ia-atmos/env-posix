# The binding needs no build: a program imports posix.atm.
#
#   make test               # needs the compiler in ../lang (or LANG=<dir>)

test:
	tst/run.sh

clean:
	rm -rf build

.PHONY: test clean
