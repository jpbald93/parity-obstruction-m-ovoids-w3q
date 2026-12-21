#!/bin/bash
set -u
SUP=/home/work/.genteam/agents/agent_r7dvtqfv8ctz/work/grouping/incoming/movoids/unpacked/m-ovoids-W3q-supplement
R=/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperMOvoidA/records/repro
run() {
  local dir="$1" name="$2"; shift 2
  echo "### $name :: (cd $dir) $* :: $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  ( cd "$SUP/$dir" && "$@" ) > "$R/$name.log" 2>&1
  local rc=$?
  echo "### $name exit=$rc :: $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  tail -n 2 "$R/$name.log"
}
run q7b rank2 python3 rank2.py 3 5 7 11 13
run q7b exh3 python3 exh3.py
run q7b wt4 python3 wt4.py 3 5 7 11
run q7b mod4_q3 python3 mod4.py 3
run q7b mod4_q5 python3 mod4.py 5
run q7b mod4_q7 python3 mod4.py 7
run ext w5 python3 w5.py 3
run ext inter python3 inter.py
run ext2 verify_q9 python3 verify_q9.py ovoid_q9_m3.json
run ext2 check_table_q9 python3 check_table_q9.py ../paper/paperA.tex
run ext2 fr7 python3 fr7.py ovoid_q9_m2_a.json ovoid_q9_m3_a.json ovoid_q9_m5_T.json
run ext2 mod4pp_q9 python3 mod4pp.py 3^2
echo "DONE2 $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
