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
        "This House, \"supports\" stronger public transport." \
        "65" \
        "60" \
        "1" \
        "2" \
        "CA4-T002" \
        "Round 2" \
        "Gamma" \
        "Delta" \
        "Practice motion" \
        "70" \
        "75" \
        "1" \
        "1" \
        "CA4-T001" \
        "Round 3" \
        "Epsilon" \
        "Zeta" \
        "Duplicate should be rejected" \
        "30" \
        "20" \
        "1" \
        "1" \
        "CA4-T003" \
        "Round 1" \
        "Alpha" \
        "Echo" \
        "Same-round conflict should be rejected" \
        "40" \
        "41" \
        "8" \
        "CA4-T001" \
        "9" \
        "0" | "$APP_BIN"
) > "$TEMP_DIR/run.log"

grep -q "Match saved successfully." "$TEMP_DIR/run.log"
grep -q "Application error: Duplicate match ID. Record rejected." "$TEMP_DIR/run.log"
grep -q "Application error: A team is already assigned to another match in this round." "$TEMP_DIR/run.log"
grep -q "Match found using find_if:" "$TEMP_DIR/run.log"
grep -q "Practice matches counted using count_if: 1" "$TEMP_DIR/run.log"
grep -q "CSV export completed:" "$TEMP_DIR/run.log"
grep -q "match_type,match_id,round" "$TEMP_DIR/data/debate_matches_export.csv"
grep -Fq '"CA4-T001"' "$TEMP_DIR/data/debate_matches_export.csv"
grep -Fq '"This House, ""supports"" stronger public transport."' "$TEMP_DIR/data/debate_matches_export.csv"
grep -Fq '"PRACTICE","CA4-T002"' "$TEMP_DIR/data/debate_matches_export.csv"

CSV_LINES="$(wc -l < "$TEMP_DIR/data/debate_matches_export.csv" | tr -d ' ')"
if [[ "$CSV_LINES" != "3" ]]; then
    echo "Expected a CSV header and two saved records; found $CSV_LINES lines." >&2
    exit 1
fi

echo "CA4 smoke test passed (CRUD create, exceptions, templates, STL algorithms and CSV export)."
