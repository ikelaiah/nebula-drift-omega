#!/bin/sh
# Download test-only dependencies once. Keep them outside the project.
set -eu
: "${OMEGA_PLUGINS:?Set OMEGA_PLUGINS to a test dependency directory}"
mkdir -p "$OMEGA_PLUGINS"
while read -r repo revision; do
  path="$OMEGA_PLUGINS/${repo##*/}"
  if [ ! -d "$path" ]; then
    git init -q "$path"
    git -C "$path" fetch -q --depth=1 "https://github.com/$repo.git" "$revision"
    git -C "$path" checkout -q --detach FETCH_HEAD
  fi
  test "$(git -C "$path" rev-parse HEAD)" = "$revision"
done < tests/ecosystem.lock
nvim --headless -u NONE -n -i NONE -l tests/ecosystem.lua
