#!/usr/bin/env bash
# Offers each optional install in optional/*.Brewfile and installs the ones you accept.
# The first line of each file is its description, shown in the prompt.
set -euo pipefail

if [[ ! -t 0 ]]; then
    echo "optional.sh asks questions, so it needs an interactive terminal." >&2
    exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
    [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)" || {
        echo "Homebrew not found. Run bootstrap.sh first." >&2
        exit 1
    }
fi

dir="$(cd "$(dirname "$0")" && pwd)"
shopt -s nullglob

for file in "$dir"/optional/*.Brewfile; do
    name="$(basename "$file" .Brewfile)"
    desc="$(head -n 1 "$file" | sed 's/^# *//')"
    read -r -p "Install $name? ($desc) [y/N] " answer
    if [[ "$answer" =~ ^[Yy]$ ]]; then
        brew bundle --upgrade --file "$file"
        "$dir/versions.sh" "$file"
    else
        echo "Skipped $name."
    fi
done
