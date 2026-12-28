#!/usr/bin/env bash
# Point [grammars.capl] rev in extension.toml at the current commit of ../tree-sitter-capl.
set -euo pipefail
cd "$(dirname "$0")/.."
sha="$(git -C ../tree-sitter-capl rev-parse HEAD)"
sed -i -E "s/^rev = \"[0-9a-f]+\"$/rev = \"${sha}\"/" extension.toml
grep '^rev = ' extension.toml
