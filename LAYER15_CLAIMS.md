# Layer 15 — claim by claim against the literature (from the gate)

The gate is `GATE.md` (decision `REFRAME`; claim sheet of 40 rows C1–C40, frozen 2026-12-21, searches
20:27–20:36Z; evidence log `SCOUT.md`). This layer carries the gate's verdicts into every claim of the
final text, in printed order. Verdict table of the gate: four rows `EXISTS-FULL` (C26, C33, C35, C36 —
the decision paragraph says "five" and names those four; the table marks exactly four), thirteen
`EXISTS-PARTIAL`, the rest `NONE-FOUND`. (Bookkeeping note on the gate record only; the paper quotes no
counts.)

| statement / claim of the paper | gate id and verdict | what the paper may say, and says |
|---|---|---|
| Theorem 1.1(a) (sum of t sets X_P: ε ≡ t mod 2, weight ≡ t(q+1) mod 4) | C1 `NONE-FOUND` (arXiv `all:"m-ovoids"` 18, `m-ovoids AND symplectic`; OpenAlex `m-ovoid` 40; full texts 1909.07954, 2305.06285, 2208.13023; elementary) | claimed as the paper's elementary step; formalised in Lean (`sumXP_size_mod4`, `Nf_sumXP`); no first-ness beyond not-found. |
| Theorem 1.1(b) (every S ∈ 𝒮 is such a sum; rule for all S) | C2 `EXISTS-PARTIAL`: [16, Tables 1,3] gives rank₂(A) for all odd q; [1] Bagchi–Brouwer–Wilbrink may contain rank₂(N) (metadata only, not read) | §1.1/§6 says the equality is condition (R); priority undetermined; keeps the hedges "our proof is independent of both", "[1] may contain rank₂(N)", "no priority is claimed for the rank formulas". |
| Theorem 1.1(c) (no odd m-ovoid for q ≡ 3 mod 4; W(3,7) no 3-ovoid) | C3 `NONE-FOUND` (arXiv/OpenAlex; full texts of [11], [9], [5], [12] contain no parity restriction; [4] only poses the question) | claimed as new subject to the gate's C40 gap (the proof of Lemma 2.6 not read elsewhere); Lean conditional on (R) plus the prose proof; no first-ness language outside "not found". |
| Theorem 1.2 / Theorem 3.3 (3-ovoid of W(3,9); m in {0,2,…,10}) | C4 `NONE-FOUND`, C37 `NONE-FOUND` (arXiv `all:"3-ovoids"`, `all:"W(3,9)"`, OpenAlex; no 3-ovoid of W(3,9) found) | reproduced computation; "we did not find a 3-ovoid of W(3,9) in the literature (§6)"; computer-assisted, labelled. |
| Theorem 1.3(a),(b) / Theorem 2.22 (even rank symplectic) | C5, C6 `NONE-FOUND`: [16] gives the rank, no m-ovoid non-existence; [5] lower bounds only; [12] elliptic only | prose, explicitly "depends on [16]"; the paper says "we found no statement of this kind for symplectic spaces in [3, 11, 9, 5, 12]... may be known to specialists". |
| Lemma 2.1(a)–(c) | C7 `EXISTS-PARTIAL`: standard GQ counting [17]; (c) elementary GF(2) linear algebra | cited/formalised; no priority claim; geometric counts are structure fields. |
| Lemma 2.2 | C8 `NONE-FOUND` (not found in [4], [11], [5], [12], [13]) | formalised; no first-ness beyond not-found. |
| Proposition 2.3 (condition (R)) | C9 `NONE-FOUND`: proof not found; [1] metadata only (may contain the ranks); [16] implies rank₂(A) only | formalised only conditional on (R); the paper discloses the [1] gap and states the Heisenberg proof is an independent proof, not a priority claim. |
| Lemma 2.4 | C10 `NONE-FOUND` (plane-geometry reduction not found) | prose in the paper. |
| Lemma 2.5(a)–(c) | C11 `EXISTS-PARTIAL`: standard Heisenberg-group representation theory over char 2 (textbook) | cited as standard; the paper's proof; no first-ness. |
| Lemma 2.6 | C12 `NONE-FOUND`: D₀ span/dimension not found; cf. [1] for binary code dimensions (unread) | prose; the [1] gap disclosed. |
| Theorem 2.7 | C13 `NONE-FOUND` (as C3) | formalised conditional on (R) + prose via Proposition 2.3; in the new list. |
| Corollary 2.8 | C14 `EXISTS-PARTIAL`: non-existence part new; existence of 2-, 4-, 6-ovoids of W(3,7) is [4] | §Cor. 2.8 cites [4] for existence; non-existence formalised (conditional). |
| Corollary 2.9 | C15 `EXISTS-PARTIAL`: dual statement of C13 under W(3,q) ≅ Q(4,q)^d ([17, 3.2.1]) | prose consequence; duality cited. |
| Corollary 2.10 | C16 `NONE-FOUND` (not found; [12] elliptic modular equality is different) | formalised (conditional); doubly-even clause prose. |
| Corollary 2.11 | C17 `EXISTS-PARTIAL`: rank₂(A) = g+1 = (q³+q+2)/2 follows from [16, Table 1] for m=2, q odd; rank₂(N) formula may be in [1] | cites [16]; the paper says rank₂(A) is also in [16], both may be in [1] or [22], no priority claimed; Leo relation only conditional. |
| Proposition 2.12 | C18 `NONE-FOUND` (author's own computation) | reproduced computation. |
| Example 2.13 | C19 `NONE-FOUND` (author's own; cf. [3] report for 2-ovoids at q=3) | reproduced computation; cites [3] for the 2-ovoid remark. |
| Lemma 2.14 | C20 `EXISTS-PARTIAL`: modulo-4 method classical in spirit (cf. [12]); the explicit (s,t) statement not found | formalised (given-sum unconditional, weight clause conditional on (R)); no first-ness beyond not-found. |
| Proposition 2.15 | C21 `NONE-FOUND` (author's own; consistent with [1], [16]) | reproduced computation. |
| Remark 2.16 | C22 `EXISTS-PARTIAL`: q=3 facts [3]; (q+1)/2 odd iff q ≡ 1 mod 4 classical; rest remarks | no new claim. |
| Lemma 2.17(a)–(c) | C23 `EXISTS-PARTIAL`: weighted m-ovoids / weighted intriguing sets in Bamberg–Kelly–Law–Penttila and the 2011 weighted intriguing sets paper; the paper cites [5] | cited; prose; no first-ness. |
| Lemma 2.18 | C24 `NONE-FOUND`: lattice saturation argument not found | prose. |
| Theorem 2.19 | C25 `NONE-FOUND`: symplectic congruence not found; elliptic 2-part is [12, Thm 1.1] | prose; cites [12] for the elliptic specialisation. |
| Theorem 2.20 | C26 `EXISTS-FULL`: [16] arXiv:1706.08175v3 Tables 1 and 3 (read directly) | cited and must stay cited; the paper quotes [16, Tables 1, 3] and says it did not read the proofs. |
| Proposition 2.21 | C27 `NONE-FOUND` (author's own; agrees with [16] tables as far as read) | reproduced computation. |
| Theorem 2.22 | C28 `NONE-FOUND` (as C5; depends on [16]) | prose, "depends on [16]". |
| Proposition 2.23 | C29 `NONE-FOUND` (author's own) | reproduced computation. |
| Conjecture (Section 2.6) | C30 `NONE-FOUND` (open; no source) | stated open, no claim. |
| Corollary 2.24 | C31 `NONE-FOUND` (not found) | formalised conditional on (R) with a spread; no first-ness beyond not-found. |
| Remark 2.25 | C32 `EXISTS-PARTIAL`: field reduction construction is Kelly [14]; the W(7,3) computations are the author's | cites [14]; reproduced computation. |
| Remark 2.26 | C33 `EXISTS-FULL`: [12] arXiv:2111.07350v1 Theorem 1.1 (modular equality for elliptic quadrics) contains the 2-part; the rank-mod-3 and 4000-pair checks are the author's | the paper says "This is not new. It is the 2-part of the modular equality ... [12, Theorem 1.1]" and cites [12]; computations labelled reproduced. |
| Remark 2.27 | C34 `NONE-FOUND` (remarks; q=5,9 mod-4 tests own) | prose + computation. |
| Lemma 3.1(a),(b) | C35 `EXISTS-FULL`: (a) m-ovoid is an intriguing set [4]/[3]; (b) [4, Theorem 4.3] tight-set intersection | both cited ([4, Theorem 4.3] and the intriguing-set property); the paper includes short proofs and claims no priority. |
| Lemma 3.2 | C36 `EXISTS-FULL`: Payne–Thas [17, 3.4.1] | cited; no priority. |
| Theorem 3.3, Table 1 | C37 `NONE-FOUND` (no 3-ovoid of W(3,9) found; direct check `ext2/verify_q9.py`, `check_table_q9.py`, independent_q9) | reproduced computation; "found by computer and verified"; no literature claim beyond not-found. |
| §5 record (ranks, mod-4 test, other quadrangles, 5700 intersections, field reduction, q=9 test, orbit model) | C38 `NONE-FOUND`: author's own computations; no prior art | reproduced computation; recorded in §5 with the fresh logs and SHA-256. |
| §4 open problems 1–4 | C39 `NONE-FOUND` (open; no source) | stated as open. |
| §6 prior-art paragraph ("what the literature contains", "what is new", coverage limits) | C40 `EXISTS-PARTIAL`: the paper's hedged positions agree with what was found — [16] verified (C26), [12] verified (C33), [1] unread (gap), no 3-ovoid of W(3,9) found; keep the hedged wording; no first-ness claims for C2/C11/C17/C23/C26/C33/C35/C36 | §6 says exactly: an independent proof of the mod-4 rule and its rank-2 consequences, and the 3-ovoid of W(3,9); "Priority for the rule and for the rank formulas remains undetermined"; "[1] or [22] may give rank₂(N)"; "We claim no priority over the mathematics where the overlap table shows earlier work"; the overlap table names [16], [22], [12], [1], [3], [4], [11], [9], [5], [13], [8], [14], [19], [7] with quotes and gaps. |

What the paper may claim (gate decision `REFRAME`): the new core C1/C2/C3/C7/C8/C13/C14/C16/C20/C31
(Lean, C35 is cited), the 3-ovoid of W(3,9) and the computations (C4/C18/C19/C21/C27/C29/C32/C33/C37/C38),
with the hedges for [1]/[22] and no priority for the rank formulas; C26, C33, C35, C36 cited. The paper's
§6 keeps exactly these hedges.

Searches actually run (recorded in `GATE.md`/`SCOUT.md`): arXiv API `all:"m-ovoids"` (18),
`all:"m-ovoids" AND all:"symplectic"`, `all:"3-ovoids"`, `all:"W(3,q)" AND all:"ovoid"`,
`all:"modular equality" AND all:"ovoids"`, `all:"Smith and critical groups"`; OpenAlex `"m-ovoid"` (40);
full texts 1909.07954, 2305.06285, 2208.13023; [16] arXiv:1706.08175v3 Tables 1,3; [12]
arXiv:2111.07350v1 Theorem 1.1; [17], [3], [4], [5], [9], [11], [13], [14], [21] as listed in `SCOUT.md`.

Coverage limits (repeated from the gate): Bagchi–Brouwer–Wilbrink [1] could not be read (publisher
metadata only; may contain the rank₂(N) formula and (R)); Sin–Xiang [22] was found by an OpenAlex title
search and not read; Bamberg–Law–Penttila [4] and Cossidente–Culbert–Ebert–Marino [8] full texts were
not opened; no zbMATH/Scopus citation-index query and no theses/conference proceedings search; Mathlib
searched textually (no relevant hits) and no LeanPool/atlas-lean search beyond local grep. The web search
for 3-ovoids of W(3,9) was short.
