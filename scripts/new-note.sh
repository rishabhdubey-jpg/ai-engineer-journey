#!/usr/bin/env bash
set -euo pipefail

# Creates today's note from a template, if it doesn't exist yet.
today=$(date +%F)
file="notes/${today}.md"

mkdir -p notes

if [ -f "$file" ]; then
  echo "Note already exists: $file"
  exit 0
fi

cat > "$file" <<EOF
# ${today}

## What I learned

## What confused me

## Tomorrow
EOF

echo "Created $file"
