#!/bin/sh
# Runs the tests: each tst/<name>.atm against its stored output
# tst/<name>.out, plain and with the address sanitizer.
#
#   tst/run.sh              all tests
#   tst/run.sh fs-01        some tests only
#   tst/run.sh -u fs-01     stores the output of the tests
#   ASAN=0 tst/run.sh       plain only; ASAN=1, with the sanitizer only
#
# Uses the Atmos compiler in ../lang (or LANG=<dir>). A test imports
# ../posix.atm, and runs in tst/ with build/tmp empty, for its files.

cd "$(dirname "$0")/.."
ATMOS="${LANG:-../lang}/atmos"
OUT=build/tst
mkdir -p "$OUT"
FAIL=0
UPDATE=
[ "$1" = "-u" ] && { UPDATE=1; shift; }
case "${ASAN:-}" in
    0) MODES="plain" ;;
    1) MODES="asan" ;;
    *) MODES="plain asan" ;;
esac

TESTS=${*:-$(ls tst/*.atm | xargs -n1 basename | sed 's/\.atm$//')}
for t in $TESTS; do
    for m in $MODES; do
        DEBUG=
        [ "$m" = "asan" ] && DEBUG=--debug=asan
        if ! "$ATMOS" $DEBUG --emit=exe:"$OUT/$t" "tst/$t.atm" 2> "$OUT/$t.err"; then
            echo "FAIL $t ($m, build)"; cat "$OUT/$t.err"; FAIL=1; continue
        fi
        rm -rf build/tmp && mkdir -p build/tmp
        (cd tst && timeout 20 "../$OUT/$t"; echo "exit $?") > "$OUT/$t.out" 2>&1
        if [ -n "$UPDATE" ]; then
            cp "$OUT/$t.out" "tst/$t.out"; echo "new  $t ($m)"
        elif diff -u "tst/$t.out" "$OUT/$t.out"; then
            echo "ok   $t ($m)"
        else
            echo "FAIL $t ($m)"; FAIL=1
        fi
    done
done
exit $FAIL
