# SCOUT — prior-art search for PaperMOvoidA (m-ovoids of W(3,q): parity obstruction and 3-ovoid of W(3,9))

Search date 2026-12-21, 20:27–20:35Z. Draft audited: `m-ovoids-paper-A-parity-obstruction.pdf`
(Draft 20 December 2026, 18 pp; text `A.txt`).

## Sources actually searched

1. **arXiv API** (`export.arxiv.org/api/query`): `all:"m-ovoids"` (18 records, full title listing);
   `all:"m-ovoids" AND all:"symplectic"`; `all:"m-ovoids" AND all:"odd"`; `all:"3-ovoids"`;
   `all:"m-ovoids" AND all:"generalized quadrangle"`; `all:"W(3,q)" AND all:"ovoid"`;
   `all:"tight sets" AND all:"generalised quadrangles"`; `all:"collinearity matrix" AND all:"polar" AND all:"rank"`;
   `all:"Pantangi" AND all:"Sin"`; `all:"Smith and critical groups of polar graphs"`;
   `all:"binary codes" AND all:"generalized quadrangle"`; `all:"modular equality" AND all:"ovoids"`;
   `all:"W(3,9)"`; `all:"triply even" AND all:"elliptic orthogonal"`.
2. **Full text read (pdftotext)** of: 1909.07954 (Feng–Wang–Xiang, *On m-ovoids of symplectic polar spaces*);
   2305.06285 (De Beule–Mannaert–Smaldore); 2208.13023 (Feng–Li–Tao); 2111.07350 (Gavrilyuk–Metsch–Pavese);
   1706.08175 (Pantangi–Sin, Tables 1 and 3 read directly); 2611.13586 (Kasai–Nogata); 2310.14739; 2406.03043.
3. **OpenAlex API** (`api.openalex.org/works`): title/abstract searches for `"m-ovoid"` (40 records),
   `m-ovoids W(3,q)`, `hemisystems tight sets generalised quadrangles`, `Smith critical groups polar graphs`,
   `binary codes quadrangle odd q`, `Notes on binary codes related to the O(5,q) generalized quadrangle for odd q`,
   `On m-ovoids of W3(q) Cossidente Culbert Ebert Marino`, `Tight sets and m-ovoids of generalised quadrangles`,
   `Tight sets and m-ovoids of finite polar spaces`, `Some 2-ranks Brouwer van Eijl`. Publisher metadata only for
   the 1991/2006/2009 journal papers (no open abstract).
4. **Mathlib v4.25.0 source** (pinned toolchain on the compute host): `grep -rli` over `Mathlib/` for
   `ovoid|polar space|generalized quadrangle|generalised quadrangle|symplectic space` → 1 file,
   `PolarCoord.lean` (polar coordinates in a number field), unrelated. No formalisation of ovoids, tight sets,
   symplectic polar spaces or their codes.
5. **OpenAlex title search** for `On the dimensions of certain LDPC codes based on q-regular bipartite graphs` (3 records; Sin–Xiang 2006, DOI 10.1109/TIT.2006.878231, metadata only; not read) — added in review round 9 as a possible source of rank₂(N).
6. **Local companion papers** [PaperACLcoll, PaperCLPG3Q, PaperAG39B] and the supplement itself
   (`README.md`, `paper/NUMBERING.md`) — the paper's own literature section (§5) was read and every claim it makes
   about [4,3,11,9,5,12,1,16] was checked against the texts in (2) where they were reachable.

## What the paper itself says about the literature (read, not copied blind)

- [4] Bamberg–Law–Penttila (Combinatorica 2009) contains the question/conjecture quoted in the Introduction
  (3-ovoids of W(3,5) as duals of hemisystems of Q(4,5); ask whether a 3-ovoid of W(3,q) exists for q > 5);
  we could not open the published text, only the paper's quotation and the abstract via OpenAlex.
- [16] Pantangi–Sin arXiv:1706.08175v3: Tables 1 and 3 read directly today. Table 1 (Γˢ(q,m), q odd):
  m even ⇒ e₀ = g+1; m odd ⇒ e₀ = g. Table 3 (Γᵒ⁻(q,m), q odd): m even ⇒ e₀ = g; m odd ⇒ e₀ = g+1.
  With Γˢ(q,m) = collinearity graph of W(2m−1,q) and Γᵒ⁻(q,m) that of Q⁻(2m−1,q), this is exactly
  Theorem 2.20 (W(2n−1,q): g+1 for n even, g for n odd; Q⁻(2n+1,q): g+1 for n even, g for n odd). **Verdict
  EXISTS-FULL, verified against the tables.**
- [12] arXiv:2111.07350 Theorem 1.1 (modular equality for elliptic quadrics): the 2-part is the content of
  Remark 2.26; **EXISTS-FULL for the elliptic-quadric statement** (no symplectic statement there:
  grep found no W(2n−1,q), no parity of m).
- [11] arXiv:1909.07954: constructions of m-ovoids of W(2r−1,pᵉ) from Cayley graphs, no non-existence,
  no parity statement (full text searched for "parity", "mod 4", "odd m").
- [9] arXiv:2208.13023: classification of transitive-irreducible m-ovoids; no parity obstruction.
- [5] arXiv:2305.06285: lower bounds on m for r ≥ 3 (rank > 2); no rank-2 parity result; no W(3,q) statement.
- [13] arXiv:2611.13586: triply even codes E⁻_{2n+2}(q), n = 2 and q ≡ 3 mod 4; elliptic orthogonal graphs, not
  the symplectic incidence/collinearity code; related in method, no m-ovoid statement.
- 2406.03043 (partial m-ovoids, bounds/constructions), 2310.14739 (regular ovoids and CL sets of generators):
  no parity obstruction for W(3,q), no 3-ovoid of W(3,9).
- [1] Bagchi–Brouwer–Wilbrink, Geom. Dedicata 39 (1991) 339–355: publisher metadata only (abstract unavailable);
  the paper itself says it could not be read and that the rank formulas "may be contained in it".
  **Gap recorded**: possibly EXISTS-FULL for Cor 2.11's rank₂(N) formula and Proposition 2.3.
- [8] Cossidente–Culbert–Ebert–Marino, Finite Fields Appl. 14 (2008): metadata only, cited by the paper for
  existence of q+1/2-ovoids and for m-ovoids for every even m (via [4]); not read.

## What was NOT found

- No paper states that W(3,q) has no m-ovoid with m odd for q ≡ 3 (mod 4), nor the modulo-4 size rule
  |S| ≡ ε(S)(q+1) (mod 4) for sets meeting all t.i. lines with one parity.
- No paper states that two m-ovoids of W(3,q) meet evenly (Cor 2.10), nor Cor 2.24 (no set with all line
  intersection numbers ≡ odd c mod 4).
- No paper states the symplectic even-rank non-existence (Theorem 1.3 / 2.22) or the weighted-ovoid
  congruence of Theorem 2.19 for symplectic spaces.
- No 3-ovoid of W(3,9) or search for one in the sources searched; no W(3,9) m-ovoid data for m = 3.
- No statement of the condition (R) proof via the Heisenberg group (Prop 2.3, Lemmas 2.4–2.6).

## Gaps

Bagchi–Brouwer–Wilbrink 1991 full text not accessible; Bamberg–Law–Penttila 2009 full text not read
(question quoted from the draft); Cossidente et al. 2008 not read; journals behind paywalls were reached only
through OpenAlex metadata; no citation index (Scopus/zbMATH) was queried; theses and conference talks not
searched. These gaps matter most for Cor 2.11 / Prop 2.3 (possibly in [1]) and for the priority claims; they do
not affect the novelty of Theorem 2.7 as stated (the paper already avoids a first-ness claim for the ranks).
