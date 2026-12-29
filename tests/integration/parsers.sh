#!/bin/sh
set -eu
root=${OMEGA_NODE_MODULES:-tests/integration/node_modules}
out=$(mktemp -d)
trap 'rm -f "$out/python.so" "$out/javascript.so"; rmdir "$out"' EXIT
for lang in python javascript; do
  src="$root/tree-sitter-$lang/src"
  cc -fPIC -shared -O2 -I"$src" "$src/parser.c" "$src/scanner.c" -o "$out/$lang.so"
done
OMEGA_PARSERS="$out" OMEGA_NODE_MODULES="$root" nvim --headless -u NONE -i NONE -l tests/integration/parsers.lua
