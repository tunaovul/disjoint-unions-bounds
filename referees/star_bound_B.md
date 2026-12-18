> Referee report by a Claude (Anthropic) session that did not write the argument it reviews, 18 December 2026. It reviews the first version of the star bound, Part 3 of [short_bound_B.md](short_bound_B.md). This session then rewrote the proof with better constants; the rewrite is [PROOF_STARS.md](../PROOF_STARS.md). Its section on integers, mentioned in Sections 6 and 8 below, is not included in this repository. Edited for publication: local file paths and references to internal notes were removed or replaced, and the title was adjusted. Nothing else was changed.

# Referee B on the star bound: Theorem A, height independent of the number of colours

2026-12-18. Independent: the parallel referee's file was not opened. No network. The test programs are not included here.
Full rewritten proof: [PROOF_STARS.md](../PROOF_STARS.md). T_h(x) = h twos with x on top.

## 1. Verdict

**Theorem A is correct as stated: U(t,r) <= 2^(2^(4r U(t-1,r))), so U(t,r) <= T_{2(t-2)}(18 r r!).** No fatal and no
fixable error in Part 3. Confidence 97%. The rewrite gives better constants (confidence 96%):

- U(t,r) <= 2^(2^(2r U(t-1,r))) for t >= 3, r >= 2, hence U(t,r) <= T_{2(t-2)}(6 r r!) for t >= 2 (top entry 21 for r = 2).
- Statement behind it: if log2 n >= (8r 2^m)^r, every r-colouring has a system D of size m over which **every colour that
  occurs on NU(D) has a star**.

**Say it precisely:** the height does not depend on r, the top entry does. For fixed t the bound is 2t-4 exponentials
above 6 r r!. Not "independent of r" without this addition.

## 2. Findings

FATAL: none. FIXABLE: none.

COSMETIC / improvements (all done in the rewrite)
1. One star per colour is enough, so the lemma needs r families, not r^2 pairs (scale, colour).
2. The top scale needs no system. At the top rate some colour has measure >= 1/(2r). This removes the empty case k = T.
3. Simpler end of proof: let C_k = colours with measure >= tau_k at some rate in [eps_{k+1}, 1/4]. These are r+1 nested
   nonempty subsets of r colours, so C_k = C_{k-1} for some k. One use of the lemma, no "c_1,...,c_{r+1} distinct".
4. The variance condition follows from the mean-shift condition, so there is one smallness condition, not two.
5. Pinsker can be replaced by a three-line derivative computation (self-contained, better constant).
6. U(2,r) >= (3^r+1)/2 is used without proof. It is true, but U(2,r) >= 2^r is enough (colour by floor(log2 |A|)).
7. T means both "number of scales" and "tower"; the empty set (no colour) is not mentioned. Harmless.

## 3. The three places the author asked to check

- *Item 2, conditioning on all labels.* Correct. Given v, the labels act only through three classes (in s^v, in another
  s^{j,h}, none), and the variance inequality is applied to the finer variable.
- *Item 4, order of choices.* Correct. a_j < b_j are fixed by averaging over v^0, v^1 only. The event "all corners good"
  then has probability >= eta_k over the random sets, and the union bound for rare colours comes after. The good event is
  symmetric in v^0_j and v^1_j, so a_j < b_j may be assumed.
- *Order of the thresholds.* Correct. tau_{k-1} depends only on tau_k, m, r, and all tau come before all eps. No loop.

Also checked: all stars at one scale use the same D, but each has its own rate p_c. This is allowed, because the y's are
independent given the labels.

## 4. Tests (no counterexample)

| Test | Size | Result |
|---|---|---|
| Variance inequality, exact, n <= 7 (parity, thresholds, min, runs, dictator, random) | 3,500 | holds, max ratio 1 (dictator) |
| Box inequality, m <= 3 | 1,200 | holds, equality occurs |
| Mean shift, families given by size, n <= 3000, incl. the extremal one | 900 | holds, max ratio 0.98 |
| All parameter conditions, 700 digits, r <= 8, m <= 120 (mine); r <= 5, m <= 122 (original) | 42 + 10 | hold |
| Closed-form inequalities of the write-up, r < 200, m < 200 | all | hold |
| End to end, colour depends on size only, 15 colourings, r = 2, 3, 4, sizes up to 1e18 | 246 (colouring, k) pairs | 237 found, 9 misses, see below |
| End to end on real sets, n up to 4.8 million, 18 colourings (hash, runs, min, max, gaps, halves, mixtures by scale) | 65 pairs, then 3 reruns | 64 found, 1 miss, found in all 3 reruns |
| Direct integer version, 10 colourings, r = 2, 3 | 43 pairs | all found |

End to end means: compute C_k by sampling, choose k with C_k = C_{k-1}, cut at random, and check D and every star from the
definition. The constants are small practical ones, not those of the proof, so this tests the mechanism and not the bound.
**The misses, and what they show:**
- Gap too small (7 misses): windows floor(sqrt(size)) and floor(size^0.3) mod r, and one scale mixture on real sets. In each
  case u_{k+1} was far below (m L u_k)^2. All were found at once when rerun with a quadratic gap. So the mean-shift
  condition (A) is really needed.
- L too small (3 misses): window floor(size^0.8) mod r, where the colours need stars at very different rates over one D.
  With 12 random choices of rates per L, r = 3, the failures within 4,000 cuts were 8, 5, 3, 1, 0, 0 for L = 2, 4, 8, 16,
  32, 64. So a large L is really needed. For r = 4, L = 32, one of six reruns still hit the cap of 20,000 cuts. The
  lemma only promises a tiny positive probability, so this is a search limit and not a contradiction.
- Single-scale arguments do fail: for "colour = index of the scale, capped at r-1" there is no star at scales 1 and 2, and
  the only k with C_k = C_{k-1} is the top one, where the proof finds it.

Not tested: the theorem at its true parameters (n is far too large), and the whole argument in Lean.

## 5. Off-diagonal version: yes

With m = U(t_1-1,...,t_r-1): log2 U(t_1,...,t_r) <= (8r 2^m)^r. One step lowers **all** t_c together. With t the largest
and s the second largest size:
**U(t_1,...,t_r) <= T_{2(s-1)}(r(t-s+4+log2 r)+1)**, so the height depends only on the second largest size.
Two colours, s <= t: U(s,t) <= T_{2(s-1)}(2(t-s)+11).

## 6. Integers (r-coloured Folkman numbers F_r(k))

- Binary encoding: F_r(k) <= 2^U(k,r) < T_{2k-3}(6 r r!).
- Running the proof directly on integers saves one exponential: F_r(k) <= 2^(2^(2r U(k-1,r))) <= T_{2k-4}(6 r r!), k >= 3.
  Proof in Section 7 of the write-up; new here, checked only by me (confidence 94%).
- Two colours: F(k) <= T_{2k-4}(21). Same height as an earlier bound tw_{2k-4}(4k+20), with a constant on top. Elementary.
- **Not a record in r.** Sanders (1904.07581) has a double exponential in r^O(1) for fixed k, much stronger for k >= 3. By
  an unrefereed reading his method also wins in k from k = 5 on. Do not present the integer corollary as progress.

## 7. Against Taylor and the fresh-block bound

- Taylor: a stack with 2r(t-1) entries. Here 2t-3 entries. (3,3): 12 against 3. (5,5): 40 against 7.
- Fresh-block bound T_{2(t+r-4)}(11)/4: better than Theorem A for r = 2 (same height, smaller top), worse for every r >= 3.
- The tools are standard (Hilbert-cube style Cauchy-Schwarz, pigeonhole over scales). An expert would call it a clean
  combination, not a new method. Whether the statement is known was **not** checked.

## 8. Open

1. Novelty search for "height independent of the number of colours" for disjoint (finite) unions. Needed before any headline.
2. A referee for the parts that are new in the write-up: Sections 6 and 7 and the constant 2r.
3. Optional: is U(t,r) double exponential in a power of r for fixed t, as for integers? Open as far as I know (from memory).
