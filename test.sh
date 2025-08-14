#!/bin/bash
assert() {
    expected="$1"
    input="$2"

    ./nao "$input" > tmp.s
    cc -o tmp tmp.s
    ./tmp > tmp.out
    actual="$?"

    if [ "$actual" -ne "$expected" ]; then
        echo "Expected $expected but got $actual"
        exit 1
    else
        echo "Test passed: expected $expected, got $actual"
    fi
}

assert 0 0
assert 42 42

echo OK