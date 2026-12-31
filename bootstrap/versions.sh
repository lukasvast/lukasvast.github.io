#!/usr/bin/env bash
# Prints the installed version of every package in the given Brewfiles.
set -euo pipefail

for file in "$@"; do
    brew bundle list --formula --file "$file" | while read -r name; do
        brew list --versions "$name" || echo "$name: not installed"
    done
    brew bundle list --cask --file "$file" | while read -r name; do
        brew list --cask --versions "$name" || echo "$name: not installed"
    done
done
