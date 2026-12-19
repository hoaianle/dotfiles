#!/usr/bin/env bash

set -euo pipefail

id="${1:-}"

if [[ -z "$id" ]]; then
    read -r -p "Enter Claude session ID: " id
fi

if [[ ! "$id" =~ ^[a-fA-F0-9-]{36}$ ]]; then
    echo "Invalid session ID."
    exit 1
fi

mapfile -d '' files < <(
    find "$HOME/.claude/projects" \
        -type f \
        -name "$id.jsonl" \
        -print0
)

if [[ ${#files[@]} -eq 0 ]]; then
    echo "No conversation found: $id"
    exit 1
fi

if [[ ${#files[@]} -gt 1 ]]; then
    echo "Multiple matching conversations found. Aborting."
    exit 1
fi

file="${files[0]}"

echo "Found conversation: $file"
read -r -p "Permanently delete this conversation? [y/N] " answer

if [[ "$answer" =~ ^[yY]$ ]]; then
    rm -- "$file"
    echo "Conversation deleted: $id"
else
    echo "Cancelled."
fi
