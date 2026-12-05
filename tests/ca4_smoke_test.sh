#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 /absolute/path/to/debate_tracker" >&2
    exit 2
fi

APP_BIN="$1"
if [[ "$APP_BIN" != /* ]]; then
    APP_BIN="$(cd "$(dirname "$APP_BIN")" && pwd)/$(basename "$APP_BIN")"
fi

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT
mkdir -p "$TEMP_DIR/data"

(
    cd "$TEMP_DIR"
    printf '%s\n' \
        "1" \
        "1" \
        "CA4-T001" \
        "Round 1" \
        "Alpha" \
        "Beta" \
        "This House supports stronger public transport." \
        "65" \
        "60" \
        "8" \
        "CA4-T001" \
        "9" \
        "0" | "$APP_BIN"
) > "$TEMP_DIR/run.log"

grep -q "Match saved successfully." "$TEMP_DIR/run.log"
grep -q "Match found using find_if:" "$TEMP_DIR/run.log"
grep -q "Practice matches counted using count_if: 0" "$TEMP_DIR/run.log"
grep -q "CSV export completed:" "$TEMP_DIR/run.log"
grep -q "match_type,match_id,round" "$TEMP_DIR/data/debate_matches_export.csv"
grep -q '"CA4-T001"' "$TEMP_DIR/data/debate_matches_export.csv"

echo "CA4 smoke test passed."
