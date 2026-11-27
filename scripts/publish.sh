#!/bin/bash
# usage: scripts/publish.sh content/blog/<slug>/index.md
# stamps today's date and flips draft off
set -e
f="$1"
sed -i.bak -e "s/^date = .*/date = $(date +%Y-%m-%d)/" -e "s/^draft = true/draft = false/" "$f" && rm "$f.bak"
grep -E "^(date|draft)" "$f"
