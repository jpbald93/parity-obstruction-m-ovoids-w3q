# PaperMOvoidA deposit

*A parity obstruction for m-ovoids of W(3,q), q odd, and a 3-ovoid of W(3,9), with a Lean 4 core*
(house format of the manuscript of 20 December 2026; pinned Lean commit `fae70f1`, the battery records at the first pin `6fcf637`).

* `PAPER.md`, `paper.pdf`, `paper.tex` — the paper and its LaTeX source.
* `GATE.md`, `SCOUT.md` — the stage-0 prior-art gate on the frozen 40-row claim sheet and its search log.
* `STATEMENT_SHEET.md` — every numbered result and its label (Lean, Lean cond., reproduced computation,
  cited, prose, open) and its Lean declaration.
* `VERIFICATION.md` — the Lean battery (layers 1–9), layers 10–15, reproduced computations and what was not re-run.
* `LAYER14.md`, `LAYER15_CLAIMS.md` — the layer-14 restatement audit and the layer-15 claim-by-claim table from `GATE.md` (added 2026-12-22 on the final text).
* `REPRO.md`, `records/repro/` — reproduction of the shared supplement for Paper A, with logs and SHA-256.
* `LAYER13_BLIND.md`, `layer13/`, `records/PaperMOvoidABlind.lean` — the blind re-formalisation (writer: a
  model that wrote neither the Lean nor the reviews; extract, leak check, prompt, reply, timing).
* `REVIEW_TRIAGE.md`, `reviews/` — the overlapping reviewer reports (two vendors, and the third-vendor
  full review of the final text), prompts and logs, and the disposition of every finding.
* `lean/` — Lean 4 sources at the pinned commit: `MOvoidA/Parity.lean`, `MOvoidA/Model.lean` (`gq11 : GQ 1 1`),
  `MOvoidA/Bridge.lean` (layer-10 bridges), `MOvoidA.lean`, `lakefile.toml`, `lake-manifest.json`,
  `lean-toolchain`, `gate.sh`, `tests/tamper.sh`, `Check.lean`.
* `checks/` — independent re-implementations: `independent_q9.py` (Theorem 3.3 from paperA.tex),
  `independent_ranks.py` (ranks, Example 2.13, random parity checks).
* `records/` — battery report and raw records (`records/battery_6fcf637/`), reproduction logs.
* `supplement/` — the shared supplement zip as shipped (`m-ovoids-W3q-supplement.zip`; the README inside
  maps folders to papers; all but the python-sat script run on stock Python 3 with numpy and OR-Tools).
* `NUMBERS.md` — every number in the paper with the command that produced it.

Verify from a fresh unpack:

```
sha256sum -c SHA256SUMS
cd lean && bash gate.sh && bash tests/tamper.sh     # needs Lean 4.25.0 + Mathlib at the pinned rev
cd ../checks && python3 independent_q9.py ../supplement/.../paper/paperA.tex   # after unzip
```
