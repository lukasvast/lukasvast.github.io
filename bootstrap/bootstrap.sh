#!/usr/bin/env bash
# Sets up a fresh Apple silicon Mac. Safe to run again.
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
    echo "This script is for macOS on Apple silicon." >&2
    exit 1
fi

if ! xcode-select -p >/dev/null 2>&1; then
    echo "Installing Xcode command line tools. Finish the dialog, then run this script again."
    xcode-select --install
    exit 0
fi

if ! command -v brew >/dev/null 2>&1 && [[ ! -x /opt/homebrew/bin/brew ]]; then
    echo "Installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$(/opt/homebrew/bin/brew shellenv)"

if ! grep -qs 'brew shellenv' "$HOME/.zprofile"; then
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
fi

dir="$(cd "$(dirname "$0")" && pwd)"

brew update
# Greedy so apps that update themselves (VS Code, Claude) are also brought to the latest version
HOMEBREW_UPGRADE_GREEDY=1 brew bundle --upgrade --file "$dir/Brewfile"

echo
echo "Installed versions:"
"$dir/versions.sh" "$dir/Brewfile"

echo
echo "Start the container system with: container system start"
echo "Optional extras (e.g. Docker without Docker Desktop): $dir/optional.sh"
