#!/bin/bash
# Lists the statements and built-in functions the native runtime compiles (docs/native_runtime.md, "Checklist")
# and those it still hands to the old runtime. A kind listed as native can still be native only in part: see the
# compile functions in NativeRuntime.kt, and the checklist, for the cases each one leaves to the old runtime.
# Usage: scripts/native-coverage.sh (from the repository root)
set -euo pipefail
src=rpgJavaInterpreter-core/src/main/kotlin/com/smeup/rpgparser
native=$src/runtime/NativeRuntime.kt
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# The statements are the classes named ...Stmt, and ExecuteSubroutine (EXSR); OtherStmt, the OTHER of a SELECT, is
# compiled with its SELECT
{
    grep -oE "^(data )?class [A-Za-z]+Stmt\(" $src/parsing/ast/statements.kt | sed -E 's/(data )?class //; s/\(//' | grep -v '^OtherStmt$'
    echo ExecuteSubroutine
} | sort -u > "$tmp/stmts"
grep -oE "^data class [A-Za-z]+Expr\(" $src/parsing/ast/builtin_functions.kt | sed -E 's/data class //; s/\(//' | sort -u > "$tmp/bifs"
grep -oE "is ([A-Z][A-Za-z]*(Stmt|Expr)|ExecuteSubroutine)\b" "$native" | sed 's/is //' | sort -u > "$tmp/native"

show() {
    echo "$1 ($(wc -l < "$2" | tr -d ' ')):"
    tr '\n' ' ' < "$2" | fold -s -w 110 | sed 's/^/  /'
    echo
}
comm -12 "$tmp/stmts" "$tmp/native" > "$tmp/a"; show "Statements compiled natively" "$tmp/a"
comm -23 "$tmp/stmts" "$tmp/native" > "$tmp/b"; show "Statements handed to the old runtime" "$tmp/b"
comm -12 "$tmp/bifs" "$tmp/native" > "$tmp/c"; show "Built-in functions compiled natively" "$tmp/c"
comm -23 "$tmp/bifs" "$tmp/native" > "$tmp/d"; show "Built-in functions handed to the old runtime" "$tmp/d"
