**Verdict: minor revision.** The r10 changes are consistent, but the new provenance statement about how [22] was found is not supported by the recorded search log.

1. **The search that found [22] is not in the §6 log.** §6 "Coverage limits" says Sin–Xiang [22] "was found by an OpenAlex title search on 2026-12-21." The overlap table says the same ("found by a title search"). The opening search list of §6 gives five OpenAlex queries, and none of them would plausibly match the title "On the dimensions of certain LDPC codes based on q-regular bipartite graphs":
   - `"m-ovoid"`
   - `m-ovoids W(3,q)`
   - `hemisystems tight sets generalised quadrangles`
   - `Smith critical groups polar graphs`
   - the [1] title

   Either add the actual query (and its record count) to the search list, or reword how [22] was located. `GATE.md`/`SCOUT.md` (stated as 40 rows) should be updated to match.

2. **Minor: status table omits one Lean name.** The row "Lemma 2.1(a),(b)" lists `chi_XP_Nf` and `XP_inter_even` but not `chi_XP_mem_Ssub` (`Parity.lean:216`). §1.2 and §5 both cite `chi_XP_mem_Ssub` for Lemma 2.1(a); add it to the row for consistency.

3. **Minor: reference order.** [22] (Sin–Xiang) follows [20]–[21] (Thas), out of alphabetical order. Either renumber, or note that the entry was appended in revision.