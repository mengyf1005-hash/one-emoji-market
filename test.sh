#!/usr/bin/env bash
# Checks for the one-emoji-market make.fun entry.
# Fails (non-zero exit) on the first failed check.
set -euo pipefail
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }
pass() { echo "PASS: $1"; }

# 1. line.txt exists and is a single line with no trailing newline.
[ -f line.txt ] || fail "line.txt missing"
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt must be a single line (no trailing newline)"
[ -s line.txt ] || fail "line.txt is empty"
pass "line.txt is a single line with no trailing newline"

# 2. Exactly one emoji and nothing else (no words, no other characters).
python3 - <<'PY' || fail "entry must be exactly one emoji"
import sys
entry = open('line.txt', encoding='utf-8').read()
assert entry == "\U0001F3A2", f"expected exactly the roller-coaster emoji, found {entry!r}"
assert len(entry) == 1, f"expected 1 character, found {len(entry)}"
PY
pass "exactly one emoji (🎢), no words, no other characters"

# 3. Gate: 1 to 280 characters.
chars=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
[ "$chars" -ge 1 ] && [ "$chars" -le 280 ] || fail "entry must be 1-280 chars (found $chars)"
pass "gate: $chars character (1-280)"

# 4. main.ts runs and produces byte-identical output across runs.
export MAKEFUN_OUTPUT_DIR=/tmp/makefun-one-emoji-market-test
rm -rf "$MAKEFUN_OUTPUT_DIR"
node main.ts >/dev/null
cp "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-one-emoji-market-run1.txt
node main.ts >/dev/null
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-one-emoji-market-run1.txt \
  || fail "runs are not byte-identical"
pass "byte-identical runs"

# 5. entry.txt matches line.txt byte-for-byte.
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" line.txt \
  || fail "entry.txt does not match line.txt byte-for-byte"
pass "entry.txt matches line.txt byte-for-byte"

# 6. No personal info anywhere in the entry or source files.
if grep -rEi '@gmail|@qq\.com|1[0-9]{10}|[1-9A-HJ-NP-Za-km-z]{32,44}|passport|seed phrase|private key' \
    line.txt main.ts BRIEF.md README.md LICENSE >/dev/null 2>&1; then
  fail "personal info found in entry/source files"
fi
pass "no personal info in entry/source files"

echo "ALL CHECKS PASSED"
