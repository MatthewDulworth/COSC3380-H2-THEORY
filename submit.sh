#!/bin/bash
# Submit HW2 theory (.tex source + PDF) to the course server.
#
# Usage:
#   ./submit.sh
#
# Wraps ../submit.sh. Credentials (SSH_USER, SSH_HOST, SSHPASS) are read from
# ./.env (this folder) by default. Override with environment variables if needed:
#   ENV_DIR=/path/to/dir-with-.env REMOTE_DIR=HW2theory ./submit.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"

ENV_DIR="${ENV_DIR:-$HERE}"
REMOTE_DIR="${REMOTE_DIR:-HW2}"
SUB_DIR="$HERE/submission"
TEX="hw2-theory.tex"
PDF="hw2-theory.pdf"

# Rebuild the PDF so it matches the current .tex.
if command -v latexmk >/dev/null 2>&1; then
    echo "Rebuilding $PDF..."
    (cd "$SUB_DIR" && latexmk -pdf -interaction=nonstopmode -halt-on-error "$TEX" >/dev/null) || {
        echo "Error: LaTeX build failed; see $SUB_DIR/${TEX%.tex}.log" >&2
        exit 1
    }
else
    echo "Warning: latexmk not found; uploading existing $PDF without rebuilding." >&2
fi

if [ "$SUB_DIR/$PDF" -ot "$SUB_DIR/$TEX" ]; then
    echo "Warning: $PDF is older than $TEX." >&2
fi

exec "$ROOT/submit.sh" "$ENV_DIR" "$SUB_DIR" "$REMOTE_DIR" "$TEX" "$PDF"
