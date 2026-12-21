# REVIEW_TRIAGE — PaperMOvoidA

Frozen revision r1: `records/frozen_revision.txt` (PAPER.md sha256 `051fd15f…`, VERIFICATION.md
`d1a4d52f…`, STATEMENT_SHEET.md `de69eca4…`, GATE.md `2a471b44…`; Lean commit `6fcf637`).
Both reviewers were dispatched at 2026-12-21T21:33:50Z on the identical full-remit prompt
`reviews/prompt_full.txt` (mathematics; Lean <-> paper correspondence; labelling and verification
record; numbers with the two-inventory check; prior art; consistency/presentation; computations;
interpretation gap), with the same instructions; reviews overlap in remit, no axis is divided.

| reviewer | model ref | dispatched (UTC) | finished (UTC) | report | verdict |
|---|---|---|---|---|---|
| R1 | `gpt-6.2-astra` | 2026-12-21T21:33:50Z | 2026-12-21T21:35:26Z | `reviews/REVIEW_ASTRA.md` | major revision |
| R2 | `claude-opus-5-5` | 2026-12-21T21:33:50Z | 2026-12-21T21:35:14Z | `reviews/REVIEW_OPUS55.md` | minor revision |

Both reports arrived on the same r1; the reports agree on the substantive points (two printed
slips in Lemma 2.5(c)/2.6, over-labelling of conditional Lean results, priority wording, house
format); no third family was needed. All findings were applied to r2 and the changed text was
re-reviewed in round 2 (below).

## Round 1 findings and dispositions (r1 → r2)

### Astra (15 findings)

| id | severity | finding | disposition |
|---|---|---|---|
| A1 | major | Lemma 2.5(c): product vs sum of (0,u); rename operator Π | **applied**: statement is now the sum Σ_u (0,u), acting as J with (Jf)(t)=f(−t); Lemma 2.6 uses J |
| A2 | major | Lemma 2.6 last line dim D₀ = (q−1)qq − (q+1)/2 wrong; prime-power character kernel needs justification | **applied**: corrected to (q−1)·q·(q−(q+1)/2)=q(q−1)²/2 with Hom(V_ψ/S_ψ,V_ψ); added the two-hyperplanes-intersect argument |
| A3 | informational | rank-two argument checked, no further issue | no action |
| A4 | informational | higher rank and Section 3 checked; give Table entries and m=n+1 substitution | **applied**: explicit Table 1/3 entries and substitution added in §2.6; Remark 2.26 now says v₂(q+1)=1 |
| A5 | major | priority: [1] unread; distinguish known code result, new proof, new application; verify [4,8] wording | **applied**: §6 "What is new" rewritten, subject to [1]; no categorical first-ness; overlap table; coverage paragraph reconciles [4]/[8] as quoted |
| A6 | minor | "for q ≡ 1 (mod 4) the answer is positive" reads universal; §7 wording | **applied**: abstract says "in the other residue class ... at q = 9"; §7 says no new existence result beyond q = 9 |
| A7 | major | Lean scope labels: Theorem 1.1(b) circular; Cor 2.8/2.10 conditional; distinguish doubly-even clause | **applied**: Theorem 1.1 header, §1.2, §5 and status table relabelled; 1.1(b) prose + computation; Cor 2.10 Lean cond. on (R) and doubly-even clause prose |
| A8 | minor | Lemma 2.1: exact intersection sizes and line-meets-X_P are input fields; XP_inter_even is evenness | **applied**: §1.2 and status table state the fields and the GF(2) consequences separately; no Lean W(3,q) instance |
| A9 | minor | Cor 2.11: rankA_of_rankN assumes (R) and the formula; credit all-q formulas to prose/computation; 2.24 extra hypotheses | **applied**: labels and status rows changed; no_mod4_c_spread's extra hypotheses noted; formulas credited to prose (Lemma 2.6), [16]/possibly [1], computation |
| A10 | minor | §5: ablation not logical necessity; lake build target; PAPER_SHA; pin the manuscript/supplement; source of table check | **applied**: ablation sentence added; row is `lake build MOvoidA`; PAPER_SHA replaced by the real digest in VERIFICATION; deposit SHA256SUMS/PIN.md pin the text; paper.tex source named; no_mod4 wording noted |
| A11 | minor | interpretation gap: bridges do not construct W(3,q); Model comment; blind is statement comparison | **applied**: §1.3 and §5 say this; Model.lean docstring corrected (commit fae70f1); blind exercise described as statement-formulation comparison by inspection; kernel attributed for proofs, layer 8 is satisfiability |
| A12 | minor | computational inventory: random checks only q=5,7,9,11,13; separate python-sat; rerun vs independent | **applied**: §5 lists 20 000/20 000/4000/4000/4000 for q=5,7,9,11,13; hemi.py separated as python-sat; re-runs vs own implementations labelled; deposit ships the supplement zip |
| A13 | informational | numerical tables/Theorem 3.3 checked; don't call sampled intersections exhaustive | **applied**: Remark 2.26 says "in this sample" |
| A14 | minor | Remark 2.16 no label/row; Table 1 name collision in §6; Section 5 should describe the test; Open Problem 1 presupposes | **applied**: Remark 2.16 has (*prose*) and a status row; "overlap table"; mod-4 test paragraph added to §5; Open Problem 1 reworded to determine which satisfy (R) |
| A15 | minor | "without representation theory" wrong; "symbol-free" undefined; house format (draft token, British, powers) | **applied**: "independently of [16]"; "symbol-free" removed; final title block (no version token); running prose "generalised"; math in fenced blocks kept as plain notation except that Unicode superscripts absent from the font are set as HTML superscripts so the house build has no missing glyph |

### Opus 5.5 (13 findings)

| id | severity | finding | disposition |
|---|---|---|---|
| O1 | major | 1.1(b) label circular (ConditionR is (b)) | **applied** (same as A7): Theorem 1.1(b) is prose + computation; `gq_mod4` is a conditional wrapper |
| O2 | major | Lemma 2.1 geometric content is in structure fields; no W(3,q) instance | **applied** (same as A8): fields named, consequences separated, no Lean W(3,q) instance stated in §1.2, §1.3, §5 and §7 |
| O3 | major | Cor 2.8/2.10/2.24 labels omit (R); abstract lists them without conditional flag | **applied** (same as A6/A7/A9): all four labelled conditional on (R) in the abstract, §1.2, the text and the table |
| O4 | minor | Cor 2.11: abstract overstates; formulas prose + computation | **applied** (same as A9) |
| O5 | minor | Model.lean docstring claims ConditionR for gq11 though no proof exists | **applied**: docstring corrected; commit `fae70f1` (comment only); paper notes no Lean proof of ConditionR for gq11 |
| O6 | minor | Lemma 2.6 dim formula | **applied** (same as A2) |
| O7 | minor | Lemma 2.5(c) sum vs product, J rename | **applied** (same as A1) |
| O8 | minor | Theorem 2.19 proof: stray "which is known" | **applied**: sentence deleted |
| O9 | minor | `independent_q9.py` parses LaTeX source, not the Markdown paper | **applied**: §5 names the supplement's LaTeX source `paper/paperA.tex` |
| O10 | minor | build target mismatch; Layer-13 structural difference not disclosed in paper | **applied**: row now `lake build MOvoidA`; structural difference stated in §1.3 and §5 and in LAYER13_BLIND.md |
| O11 | minor | §6 novelty too strong; [4]/[8] "not opened" vs quoting Theorem 4.3 | **applied** (same as A5): hedged novelty subject to [1]; coverage says quoted as the draft quotes them, not re-read |
| O12 | minor | "Table 1" collision in §6 | **applied** (same as A14): "overlap table" |
| O13 | minor | house format: version token; American spelling | **applied**: final title block; "generalised" in running prose (reference titles keep published spelling) |

## Round 2 — re-review of the changed text (r2)

r2 changes: PAPER.md rebuilt from the dispositions above; VERIFICATION.md/STATEMENT_SHEET.md
updated; Lean pin `fae70f1` (comment-only Model.lean docstring). Both reviewers were sent the full
r2 text and the list of applied findings, concurrently, on the same frozen r2 revision (see
`reviews/dispatch_r2_*_time.txt`; reports `reviews/DELTA_R2_ASTRA.md`, `reviews/DELTA_R2_OPUS55.md`).

### Rounds 2–11 — iterative re-review of the changed text

Each round used the identical full-remit prompt minus the r1 paper, with the list of applied
changes; both reviewers were dispatched concurrently on the current frozen text. Reports:
`reviews/DELTA_R<n>_ASTRA.md`, `reviews/DELTA_R<n>_OPUS55.md`, logs `reviews/log_r<n>_*.txt`,
timestamps `reviews/dispatch_r<n>_*_time.txt`; frozen hashes `records/frozen_revision_r<n>.txt`.

**Round 2 (r2; dispatched 21:40:15Z, finished 21:41:00Z Astra / 21:40:46Z Opus).**
- Astra minor 9 + 1 info: F1 false character-kernel argument for non-prime q → **applied**: trace-form argument with ψ₀ on GF(p) and Tr_{GF(q)/GF(p)}; F2 Theorem 1.1(a) header mislabelled → **applied** (a Lean unconditional, c conditional); F3 pin `fae70f1` vs `6fcf637` in §1.2/§5/sheet → **applied** throughout and battery-directory explanation added; F4 abstract/Lemma 2.14 clause distinction → **applied**; F5 attribution [16] vs proof of Cor 2.11, [1] hedged → **applied**; F6 computation ranges (`odd primes`, Q(4,q) list, odd m at q=3,7) → **applied**; F7 history range and Remark 2.25 wording → **applied**; F8 layer summary (kernel vs diagnostics) → **applied**; F9/F10 informational (inventories agree; model/bridges/blind support limits) → no action needed.
- Opus minor 3: F1 pin inconsistency → **applied**; F2 Theorem 1.1(a) label → **applied**; F3 character-kernel argument → **applied** (same trace-form fix). All other categories reported clean.

**Round 3 (r3; 21:42:04Z → 21:42:32Z / 21:42:23Z).**
- Astra minor 5: F1 ψ₀ must be a character of GF(p) with Tr_{q/p} → **applied**; F2 abstract constant-parity sum wording → **applied**; F3 §1.1 history still includes m=(q+1)/2 → **applied**; F4 abstract/§5/§7 clause split → **applied**; F5 mutation timeouts called rejected and VERIFICATION scope/heading → **applied**.
- Opus minor 2: F1 §7 opening unconditional/conditional scope → **applied**; F2 §5 mod-4 paragraph missing m ≡ 0 (mod 4) at q=7 (not tested; no contradiction expected) → **applied**.

**Round 4 (r4; 21:43:51Z → 21:44:32Z / 21:44:08Z).**
- Astra minor 3: abstract/§7 clause-level Cor qualifications → **applied**; §1.1 open-values range restored → **applied**; no retrieval link → **partly applied**: no public URL/DOI exists (publishing is the author's step); deposit SHA256SUMS/PIN.md and interim request address added.
- Opus **accept**; one cosmetic §1.2 Lemma 2.14 clause split → **applied**.

**Round 5 (r5; 21:45:48Z → 21:46:31Z / 21:46:06Z).**
- Astra minor 5: [4] wording attribution → **applied** (later softened to paraphrase); retrieval link → interim address (author's call); "open values" wording → **applied**; §2 opening restricted to §§2.1–2.3 → **applied**; "no proof of counting axioms" too broad → **applied** (no proof that W(3,q) satisfies the fields).
- Opus **accept**; two cosmetic: Cor 2.10 header → **applied**; Cor 2.11 prose proof attribution (not only Lemma 2.6) → **applied**.

**Round 6 (r6; 21:47:45Z → 21:48:25Z / 21:48:00Z).**
- Astra minor 4: Theorem 1.2/3.3 status split (3-ovoid computation, complement, [4]/[8], Lemma 3.2) → **applied**; [16] covers rank₂(A) not rank₂(N) → **applied**; §1.1 odd-rank sentence → **applied**; larger characteristic vs larger field order reading hedged → **applied**.
- Opus **accept**, no remaining problems.

**Round 7 (r7; 21:48:54Z → 21:49:29Z / 21:49:13Z).**
- Astra minor 4: conjecture attribution at first mention and after Thm 1.1 → **applied**; Theorem 3.3 label/duplicate status row → **applied**; §2.5 rank-3 explanation → **applied**; layer 5/8 wording "no contradictions detected" and `no_mod4_c_spread` note → **applied**.
- Opus minor 2: Cor 2.11 attribution understates rank₂(A) → **applied** ("both formulas proved here; rank₂(A) also in [16]"); §1.1 conjecture hedge → **applied**.

**Round 8 (r8; 21:50:01Z → 21:50:38Z / 21:50:19Z).**
- Astra minor 4: no actual quotation of [4] → **applied** (paraphrase wording; existential question only); Sin–Xiang [22] mention → **applied**; Cor 2.24 exception in scope lists → **applied**; archive link → deposit/address (author's call).
- Opus minor 3 + accept: "paraphrase" wording → **applied**; Layer 12 round range → **applied**; `Nf_sumXP` unanchored → **applied** (mention + anchor `Parity.lean:362`).

**Round 9 (r9; 21:51:29Z → 21:52:05Z / 21:51:48Z).**
- Astra minor 4: §6 still "quoted" → **applied**; [22] missing from §6 table/novelty/coverage → **applied**; anchor count 16/16 → **applied** (17/17) and Lemma 2.2 status row → **applied**; layer-12 chronology → **applied** (generic wording).
- Opus minor 4: ambiguous "it" and hedge in §2.3 → **applied**; [22] passages → **applied**; provenance of [22] → **applied** (OpenAlex query + SCOUT note); layer-12 record timing → **applied**.

**Round 10 (r10; 21:52:56Z → 21:53:32Z / 21:53:14Z).**
- Astra minor 4: [4] attribution → **applied** (existential question only; conjecture removed from §1.1/§1.2; characteristics stated directly); rank provenance → **applied** (Heisenberg proof called independent, no priority claim); §3 search timing removed → **applied**; layer-12 chronology → **applied** (generic).
- Opus minor 3: [22] search not in §6 log → **applied** (OpenAlex query added, 3 records; SCOUT updated); `chi_XP_mem_Ssub` missing in status row → **applied**; reference order → note added.

**Round 11 (r11; 21:54:19Z → 21:54:37Z / 21:54:25Z).**
- Astra minor 4: abstract/§1.1/§6 conjecture attribution → **applied** in r12 (abstract names no one; §1.2 conjecture sentence removed; overlap-table row says "the question"; what-is-new consolidated into independent proof + undetermined priority); layer-12 record → **applied**; Theorem 2.19 html markup in fenced block → **applied** (`2^a`, `2^(a+1)`).
- Opus minor 3: remaining conjecture wording in §1.2 and §6 table → **applied**; layer-12 range → **applied**; grammar "and ask" → **applied**.

**Final revision (r12).** The final text applies the round-11 findings (all attribution, recordkeeping and typography; no mathematical change since r7, no Lean change since `fae70f1`). The finalised `PAPER.md` digest is in `records/frozen_revision_final.txt`; the deposit `PAPER.md` is that file. Reviewers' verdict history: Opus accept (r4, r6, r8), Astra minor at each round with all points applied; no unresolved mathematical finding remains.


## Third-vendor full review of the final revision (r12) — Argon

After the two-vendor rounds above, a third-vendor full review of the frozen final revision r12 was
requested by the author (2026-12-21 17:11 EST) and run on the same frozen text
(`records/frozen_revision_final.txt`: PAPER.md sha256 `a9a6f232…`, VERIFICATION.md `85525804…`,
STATEMENT_SHEET.md `060c660c…`; Lean pin `fae70f1`).

| reviewer | model ref | dispatched (UTC) | finished (UTC) | report | verdict |
|---|---|---|---|---|---|
| R3 | `gemini-4-argon` | 2026-12-21T22:12:34Z | 2026-12-21T22:13:00Z | `reviews/REVIEW_FULL_R12_ARGON.md` | accept |

The prompt was the identical full-remit prompt used in round 1 (`reviews/prompt_full_r12.txt`,
126 702 chars, sha256 `50837ce2…`, built from the r12 text of PAPER.md, VERIFICATION.md,
STATEMENT_SHEET.md and the Lean sources at `fae70f1`), the full paper in one pass. Log:
`reviews/log_argon_r12.txt` (26 s, 46 520 prompt tokens / 1 296 output tokens, finish STOP);
report sha256 `f47ebb6a…` (4 252 B).

**Verdict: accept.** No major or minor finding, and no mathematical, labelling, numbering,
prior-art or record claim is questioned; all eight remit sections (A–H) are reported clean.
Two informational findings, both recorded by the reviewer as needing no change:

| id | severity | finding | disposition |
|---|---|---|---|
| R3-F1 | informational | Lemma 2.1(c): `dim_S` uses natural-number subtraction `|Pt| − rankN + 1`; `dim_S` proves `rankN ≤ |Pt|` (via `hsplit`), so it coincides with the integer subtraction of the prose | no change (the point is correct as recorded) |
| R3-F2 | informational | Corollary 2.24: `no_mod4_c_spread` takes `x ∈ Ssub` and line parity 1 as explicit hypotheses; already disclosed in §1.2 and §5 | no change (already disclosed) |

One harmless slip in the report's own check line: it gives the abstract as 247 words; the abstract
of r12 has 302 words by whitespace count (and no citations). It does not bear on any verified
claim, and the abstract was not changed. Two further check-line figures that could be checked were
confirmed: all 22 references are cited in the text, and the build is 3 018 jobs.

No text, Lean or record change follows, so r12 stays the frozen final revision and no delta
re-review is needed.
