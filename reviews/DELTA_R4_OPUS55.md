**Verdict: accept.** The r4 changes resolve the round-3 findings, and the mathematics, ranks, counts and Lean-scope statements I checked are internally consistent.

1. (Cosmetic, optional.) The second bullet of §1.2 lists "Lemma 2.2 and the general (s,t) form Lemma 2.14: `sumXP_size_mod4`, `gq_mod4`" without splitting the clauses.
   - This could suggest that all of Lemma 2.14 is unconditional.
   - The next bullet and §§5, 7 make clear that `gq_mod4` and the weight clause depend on (R).
   - Suggested fix: add "(given-sum clause; weight clause conditional on (R))" to that bullet.