#!/usr/bin/env bash
# Runs every Tests/<name>.input through ./mazeRunner -testmode and compares
# the output with Tests/<name>.expout.
# Requires a Minecraft (Spigot + ELCI) server to be running, because the
# program connects to Minecraft on startup.
set -u
cd "$(dirname "$0")"

if [ ! -x ./mazeRunner ]; then
    echo "mazeRunner not built: run 'make' first" >&2
    exit 1
fi

mkdir -p Tests/out
pass=0
fail=0
for input in Tests/*.input; do
    name=$(basename "$input" .input)
    expected="Tests/$name.expout"
    actual="Tests/out/$name.out"
    if [ ! -f "$expected" ]; then
        echo "SKIP  $name (no $expected)"
        continue
    fi
    ./mazeRunner -testmode < "$input" > "$actual" 2>&1
    if diff -q -w "$expected" "$actual" > /dev/null; then
        echo "PASS  $name"
        pass=$((pass + 1))
    else
        echo "FAIL  $name   (diff -w $expected $actual)"
        fail=$((fail + 1))
    fi
done

echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
