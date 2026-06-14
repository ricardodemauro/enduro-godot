#!/usr/bin/env bash
set -e

if [[ -z "$1" ]]; then
  echo "Usage: $0 <feature-name>"
  exit 1
fi

FEATURE=$(echo "$1" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
DOCS_DIR="$(dirname "$0")/../../../docs/features"
mkdir -p "$DOCS_DIR"

# Next sequence number (zero-padded to 3 digits)
LAST=$(ls "$DOCS_DIR"/*.md 2>/dev/null | xargs -I{} basename {} | grep -oP '^\d+' | sort -n | tail -1)
SEQ=$(printf "%03d" $(( ${LAST:-0} + 1 )))

FILE="$DOCS_DIR/${SEQ}-${FEATURE}.md"

cat > "$FILE" <<EOF
---
name: $1
description: 
tags: []
status: TODO
---

# $1

## Overview



## Goals

- 

## Non-Goals

- 

## Design



## Implementation Notes



## Open Questions

- 
EOF

echo "Created: $FILE"
