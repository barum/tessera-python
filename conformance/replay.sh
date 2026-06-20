#!/usr/bin/env bash
# Replay the frozen tessera-vectors against this mirror's Python implementations.
# Expected: python 298 PASS / 0 FAIL / 6 SKIP (id + hash + seal incl. 9 hybrid).
set -u -o pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VEC="$HERE/_vectors/vectors"
[ -d "$VEC/tessera-id" ] || { echo "FATAL: _vectors not checked out"; exit 2; }
R="$HERE/conformance/python_runner.py"
rc() { python3 -c "import json,sys;d=json.load(open(sys.argv[1]));print(len(d) if isinstance(d,list) else len(d.get('records',d.get('vectors',[]))))" "$1"; }
pass=0; fail=0; skip=0; hard=0
for sub in tessera-id tessera-hash tessera-seal; do
  for v in "$VEC/$sub"/*.json; do
    [ -e "$v" ] || continue
    out=$(python3 "$R" "$v" 2>&1); r=$?
    p=$(echo "$out"|grep -c "^PASS"); f=$(echo "$out"|grep -c "^FAIL"); s=$(echo "$out"|grep -c "^SKIP")
    pass=$((pass+p)); fail=$((fail+f)); skip=$((skip+s))
    [ "$f" -gt 0 ] && { echo "FAILS $(basename "$v"):"; echo "$out"|grep "^FAIL"|sed 's/^/  /'; }
    [ "$r" -ne 0 ] && [ "$f" -eq 0 ] && { echo "HARD $(basename "$v") rc=$r"; hard=$((hard+1)); }
    e=$(rc "$v"); [ $((p+f+s)) -ne "$e" ] && { echo "COUNT $(basename "$v") $((p+f+s))!=$e"; hard=$((hard+1)); }
  done
done
echo ""; echo "python  PASS=$pass  FAIL=$fail  SKIP=$skip  (hard=$hard)"
[ "$fail" -eq 0 ] && [ "$hard" -eq 0 ] && [ "$pass" -eq 298 ] && [ "$skip" -eq 6 ] && { echo "BYTE-IDENTITY OK"; exit 0; } || { echo "MISMATCH (expected 298/0/6)"; exit 1; }
