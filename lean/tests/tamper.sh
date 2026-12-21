#!/bin/bash
# tests/tamper.sh — six planted statement defects for PaperMOvoidA.
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log()  { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0
mutate() {
  local f="$1" old="$2" new="$3"
  cp "$f" "$f.bak"
  python3 - "$f" "$old" "$new" <<'PY'
import sys
f, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(f).read()
assert s.count(old) >= 1, "pattern not found: " + old[:60]
t = s.replace(old, new, 1)
assert t != s
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}
check() {
  local name="$1" f="$2" old="$3" new="$4"
  mutate "$f" "$old" "$new" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}
P=MOvoidA/Parity.lean
check "odd_q_mod4_conclusion" "$P" "{O : Finset G.Pt} (hO : G.IsMOvoid m O) : q % 4 = 1 := by" "{O : Finset G.Pt} (hO : G.IsMOvoid m O) : q % 4 = 3 := by"
check "gq_mod4_param" "$P" "(G.size x : ZMod 4) = (T.card : ZMod 4) * ((s * (t + 1) : ℕ) : ZMod 4) := by" "(G.size x : ZMod 4) = (T.card : ZMod 4) * ((s * (t + 2) : ℕ) : ZMod 4) := by"
check "dim_S_value" "$P" "lemma dim_S : Module.finrank (ZMod 2) G.Ssub = Fintype.card G.Pt - G.rankN + 1 := by" "lemma dim_S : Module.finrank (ZMod 2) G.Ssub = Fintype.card G.Pt - G.rankN + 2 := by"
check "rankA_value" "$P" "2 * G.rankA = q ^ 3 + q + 2 := by" "2 * G.rankA = q ^ 3 + q + 1 := by"
check "spread_hypothesis" "$P" "(hq : q % 4 = 3)" "(hq : q % 4 = 1)"
check "inter_even_conclusion" "$P" "Even ((G.supp x ∩ G.supp y).card) := by" "Even ((G.supp x ∩ G.supp y).card + 1) := by"
if [ "$FAILED" -eq 0 ]; then
  echo "ALL 6 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
