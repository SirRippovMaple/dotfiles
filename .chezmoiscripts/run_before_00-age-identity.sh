#!/bin/sh
# Ensure the post-quantum age identity used by chezmoi encryption is present.
# The identity is stored in 1Password; it is never committed.
set -eu

key="$HOME/.config/chezmoi/key.txt"

if [ -s "$key" ]; then
  exit 0
fi

if ! command -v op >/dev/null 2>&1; then
  echo "age identity $key is missing and the 1Password CLI (op) is not installed" >&2
  exit 1
fi

mkdir -p "$(dirname "$key")"
umask 077
op read "op://Private/chezmoi-age/notesPlain" > "$key.tmp"
mv "$key.tmp" "$key"
chmod 600 "$key"
