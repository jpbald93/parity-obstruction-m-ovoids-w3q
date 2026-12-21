#!/bin/bash
# Reproduce the Paper A supplement scripts; log everything with exit codes.
set -u
SUP=/home/work/.genteam/agents/agent_r7dvtqfv8ctz/work/grouping/incoming/movoids/unpacked/m-ovoids-W3q-supplement
R=/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperMOvoidA/records/repro
cd "$SUP" || exit 1
run() {
  local name="$1"; shift
  echo "### $name :: $* :: $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  "$@" > "$R/$name.log" 2>&1
  local rc=$?
  echo "### $name exit=$rc :: $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  tail -n 3 "$R/$name.log"
}
run rankbig_all python3 q7b/rankbig.py 3 5 7 11 13 17 19 23 29 31
run rankpp python3 q7b/rankpp.py 3^2 5^2 3^3
run d0check python3 q7b/d0check.py 3 5 7 11
run proof7 python3 q7b/proof7.py 3 5 7 11
run rank2 python3 q7b/rank2.py 3 5 7 11 13
run exh3 python3 q7b/exh3.py
run wt4 python3 q7b/wt4.py 3 5 7 11
run mod4_q3 python3 q7b/mod4.py 3
run mod4_q5 python3 q7b/mod4.py 5
run mod4_q7 python3 q7b/mod4.py 7
run rank_gf49 python3 q7b/rank_gf49.py
run gq python3 ext/gq.py W:3 W:5 W:7 W:11 Q:3 Q:5 Q:7
run h4 python3 ext/h4.py
run w5 python3 ext/w5.py 3
run inter python3 ext/inter.py
run verify_q9 python3 ext2/verify_q9.py ovoid_q9_m3.json
run check_table_q9 python3 ext2/check_table_q9.py ../paper/paperA.tex
run polar_small python3 ext2/polar.py W:2:3 W:2:5 W:2:7 W:2:11 Q:2:3 Q:2:5 Q:2:7 Q:2:11 Q-:2:3 Q-:2:5 Q-:2:7
run polar_evenrank python3 ext2/polar.py W:3:3 W:3:5 Q-:3:3 Q-:3:5 W:4:3 Q-:4:3 Q+:3:3 Q+:4:3 Q:3:3 Q:4:3
run verify4 python3 ext2/verify4.py W:4:3 Q-:4:3
run gen_rank_small python3 ext2/gen_rank.py W:2:3 W:2:5 W:2:7 Q-:2:3 Q-:2:5 Q-:2:7 W:3:3 W:3:5 Q-:3:3
run gen_rank_big python3 ext2/gen_rank.py W:4:3 Q-:4:3
run fr7 python3 ext2/fr7.py ovoid_q9_m2_a.json ovoid_q9_m3_a.json ovoid_q9_m5_T.json
run mod4pp_q9 python3 ext2/mod4pp.py 3^2
run rankl python3 ext2/rankl.py Q-:2:5:3
echo "DONE $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
