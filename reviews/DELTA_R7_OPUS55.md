**Verdict: minor revision.** The r7 edits mostly land, but the new Corollary 2.11 attribution understates what the paper itself proves, and the §1.1 conjecture sentence is still unhedged.

1. **Corollary 2.11 attribution understates rank₂(A).** The r7 label, the §5 status row and §1.3 say "rank₂(A) is cited [16], rank₂(N) is proved here". But the proof of Corollary 2.11 also derives rank₂(A), via "rank₂(A) = dim S = dim E + 1 by Proposition 2.3". The paper relies on this elsewhere:
   - §2.6, after Proposition 2.21, says rank₂(A) = g+1 for n = 2 "is also Corollary 2.11, which was proved above independently of [16]".
   - The remark after Theorem 2.22 says the case n = 2 can be taken "from [16] or from Corollary 2.11".
   
   Suggested wording for all three places (label, §5 row, §1.3): "both formulas proved here; rank₂(A) also in [16]; both possibly in [1]". This would also match the §6 overlap table.

2. **The §1.1 conjecture sentence is still stated as fact.** The first paragraph of §1.1 still says Bamberg–Law–Penttila "conjecture that W(3,q) has no 3-ovoid in larger characteristic" with no hedge. The reading caveat appears only later, after Theorem 1.2.

   The phrase "in agreement with the conjecture made there for these q" also needs qualifying. Under the larger-characteristic reading, some q ≡ 3 (mod 4) (e.g. q = 3, 27) are not in the conjecture's range. Under the larger-field-order reading, the q = 9 example contradicts it.

   Suggested fix: add "(as we read it; see below)" at the first mention, and soften "for these q".