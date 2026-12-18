> Referee report by a Claude (Anthropic) session that did not write the argument it reviews, 18 December 2026. It reviews the first note on the short bound, called "the note" below. The points it raises are settled in [PROOF_SHORT.md](../PROOF_SHORT.md). Edited for publication: local file paths and references to internal notes were removed or replaced, and the title was adjusted. Nothing else was changed.

# Referee A on the short bound: the fresh-block step for the disjoint unions theorem

Date 2026-12-18. Independent review, no network, own code (tower.py, exact.py, u2.c, step_test.py; not included here).
Notation: t = number of sets, r = number of colours, lg = log base 2, tw_0(x) = x, tw_{h+1}(x) = 2^{tw_h(x)}.

## 1. Verdict

**The step is correct. The consequence is correct in the following clean form, proved in Section 4:**

> **Theorem.** For all t >= 3 and r >= 2:  4 U(t,r) <= tw_{2(t+r-4)}(11).

No fatal issue. The proof of the step in the note is complete up to wording. The tower statement in the note
("constant on top, below 11 numerically, uniformity expected") was not proved there, and the obvious induction for it
does not close; a slightly stronger induction hypothesis (the factor 4) fixes it.

Confidence: step 97%, uniform theorem 95%, comparison with Taylor 97%. Novelty is not judged here beyond memory (Section 7).

## 2. Issues

FATAL: none.

FIXABLE
1. **Uniform constant.** With L, M <= T = tw_{h-2}(C) the step only gives lg lg U(t,r) <= L + M lg 3 + ... , which can be
   2.58 T, not T. So "U(t,r) <= tw_h(C)" does not follow from the same statement for (t,r-1) and (t-1,r). The height is
   right, the bookkeeping is not. Fix: carry a factor 4 (Section 4). C = 11 then works for all t >= 3, r >= 2.
2. **Case 2 wording.** "some X_c from V^c" must read "some X_c in NU(V^c) or X_c empty". The empty X is needed in both
   cases (new unions of V^c + d_1 include d_1 alone). The vector colouring in the note does include the empty X,
   so only the wording is off.
3. **U(2,3) = 14** is used for the numerics in the note. I confirm only 14 <= U(2,3) <= 16 (size colouring from a
   sum-free 3-partition of 1..13, checked on all subsets of [13]; upper bound from intervals and R(3,3,3) = 17). My
   exhaustive search did not finish for n = 13, 14. The theorem below uses only U(2,r) <= e r!, so nothing depends on it.
4. **Height conventions.** Taylor's "height" counts the entries of the stack r^3^r^...^3. A stack with n entries is
   tw_{n-1}(c) with c about 3 lg r + 0.66. The note compares our number of twos with his number of entries
   (12 against 40 for t = r = 5). In one convention it is 12 against 39 (twos), or 14 against 40 (entries). See Section 5.

COSMETIC
5. Lemma 2.1 quantifier: Taylor writes "d_1 ~ d_1 u s for every s in NU(D)", D including d_1. For s containing d_1 this
   says d_1 ~ s, which is the same statement for s minus d_1, so it is equivalent to the form in the note (s in
   NU({d_2..d_m})). In his proof "s' in NU(T)" is loose (s' can be empty when s = d_r); the conclusion still holds.
6. "The step costs two exponentials of max(L, M)": true for the height, but the exponent is L + M lg 3, not the max.
7. The number of coordinates is exactly 1 + sum_c (2^{|V^c|} - 1) <= 1 + r(2^{L-1} - 1) <= r 2^{L-1}. Correct as stated.

## 3. The step, re-derived

**Lemma 2.1 (Taylor), checked.** b(1,k) = 1 and b(m,k) <= (k+1) + b(m-1, (k^2+k^3)/2). Proof re-read line by line:
for t in NU({v_{k+2},..,v_b}) two of the k+1 prefixes P_p = v_1 u..u v_p have P_p u t, P_q u t in the same class i;
colour t by (p,q,i); induction gives t_1,..,t_{m-1} with the triple of t_1 u s' constant; D = {P_p u t_1, t_2,..,t_{m-1},
v_{p+1} u..u v_q}. Unions s with or without the last set give P_q u t_1 u s' or P_p u t_1 u s', all in class i. Correct.
It applies to any disjoint family V, in particular the singletons of a block, and to any colouring of NU(V) with at most
k classes; b is monotone in k and m.

**Lemma 3.2, checked.** b(m,k) < 2^{m-2} k^{3^{m-1}} for m, k >= 2. Uses b(m,k) > k for m >= 2 (size colouring) to absorb
k+1. Verified against recursion (1) with exact integers for m <= 7, k < 40. It is loose: recursion (1) gives about
k^{3^{m-2}} (b(2,k) <= k+2, not k^3).

**Step.** r, t >= 2, L = U(t,r-1), M = U(t-1,r), K = r^{r 2^{L-1}}, B = b(M+1, K), n = (r(L-1)+1) B.
- U(t,r) is monotone in n and transfers to any M (or L) pairwise disjoint nonempty sets in place of singletons.
- Lists V^c (c a colour): pairwise disjoint sets, each from its own earlier block; invariant: no set of NU(V^c) has
  colour c. While running, |V^c| <= L-1.
- In a fresh block, S -> (chi(X u S))_X, X in {empty} u NU(V^1) u .. u NU(V^r). At most r 2^{L-1} coordinates, so at
  most K colours. This is a colouring of NU(V), V = singletons of the block. Lemma 2.1 with m = M+1 gives disjoint
  d_1, d_2..d_{M+1} inside the block and f with chi(X u d_1 u s) = f(X) for all X and all s empty or in NU(D).
- Case 1: some c has f(X) != c for all X in {empty} u NU(V^c). The new unions of V^c + d_1 are exactly X u d_1 for such
  X, so the invariant is kept. d_1 is disjoint from all earlier sets (fresh block). If |V^c| = L: NU(V^c) uses r-1
  colours, so it contains t disjoint sets with all unions in one colour.
- Case 2 is the exact negation: for EVERY c there is X_c in {empty} u NU(V^c) with f(X_c) = c. All X_c are fixed before
  the next step. Apply U(t-1,r) to NU(D) with the original colouring chi: e_1..e_{t-1} in NU(D), all unions of colour
  c_0. Take B = X_{c_0} u d_1 for that c_0. B is disjoint from the e_i; a union containing B is B u s with s empty or in
  NU(D), colour f(X_{c_0}) = c_0; the others are unions of the e_i, colour c_0. So B, e_1..e_{t-1} is the family.
- Count: every non-final Case 1 raises one list by one and all lists stay <= L-1, so at most r(L-1) of them; block
  number r(L-1)+1 ends the process. The block size never has to change because K bounds the worst case.
All quantifiers check. For r = 2, L = U(t,1) = t; for t = 2, M = U(1,r) = 1.

## 4. The uniform theorem, with proof

Base values: U(t,1) = t, U(1,r) = 1, U(2,r) <= R_r(3) - 1 <= e r! (colour the interval [i,j) as the edge ij of
K_{n+1}; a monochromatic triangle gives two adjacent intervals and their union), U(2,2) = 5 (exhaustive search: a
colouring exists for n = 4, none for n = 5).

From the step and Lemma 3.2 (m = M+1 >= 2, K >= 2):
  U(t,r) < r L 2^{M-1} K^{3^M},  so  lg(4 U(t,r)) <= 1 + lg r + lg L + M + (r lg r) 2^{L-1} 3^M.   (*)

**Theorem.** 4 U(t,r) <= tw_h(11), h = 2(t+r-4), for all t >= 3, r >= 2.

Proof, by induction on t + r.
Base (3,2), h = 2: L = 3, M = U(2,2) = 5, K = 2^8. U(3,2) <= 5 b(6,256) < 5 * 2^4 * 256^243 < 2^1951, so
4 U(3,2) < 2^1953 <= 2^2048 = tw_2(11).
Step: h >= 4. Put T = tw_{h-2}(11) >= 2^2048. Claim L <= T/4 and M <= T/4.
- r >= 3: (t, r-1) is in range with height h-2, so 4L <= T. r = 2: L = t, t >= 4, and 4t <= tw_{2t-6}(11) = T.
- t >= 4: (t-1, r) is in range with height h-2, so 4M <= T. t = 3: M <= e r!, r >= 3, and 4 e r! <= tw_{2r-4}(11) = T.
Also r <= h/2 + 1 <= T, so r lg r <= r^2 <= 2^{T/8}. Then the last term of (*) is at most
2^{T/8 + T/4 - 1 + (lg 3) T/4} <= 2^{0.772 T - 1}, and the other terms are at most 1 + 2T + T/4 <= 2^{0.772 T - 1}.
So lg(4U(t,r)) <= 2^{0.772 T} <= 2^T, that is 4 U(t,r) <= 2^{2^T} = tw_h(11). QED

Remarks.
- Longest path of the recursion: from (t,r) down to (3,2) in (t-3) + (r-2) steps, two exponentials each, plus the two of
  (3,2): 2(t+r-4). The boundaries r = 1 (value t) and t = 2 (value <= e r!) are absorbed as shown.
- The constant 11 can be 10: with recursion (1) in exact integers, 5 b(6,256) < 2^611, so 4U(3,2) <= 2^1024 = tw_2(10),
  and the induction step is unchanged (it only needs T large). 9 would need 4U(3,2) <= 2^512; the same computation with
  the exact 7 coordinates gives 2^530, so not without a new idea.
- Two colours: U(t,2) <= tw_{2t-4}(11) for t >= 3.
- Numerics (tower.py, upper-bound arithmetic on pairs (height, top)): for 3 <= t <= 12, 2 <= r <= 12 the bound from
  iterating the step equals tw_{2(t+r-4)}(c) with 10.93 <= c < 10.99, also after multiplying by 4. Agrees with the theorem.

## 5. Comparison with Taylor

Taylor, Theorem 3.1: U(t,r) <= the stack r^3^r^3...^3 with 2r(t-1) entries. Corollary 3.4: U(t,2) <= a stack of 4t-4 threes.
Conversion: a stack with n entries is tw_{n-1}(c), c between 3 lg r + 0.66 and 3 lg r + 0.69 (computed: 3.66 for r = 2,
5.44 for r = 3, 6.68 for r = 4). So Taylor is tw_{2r(t-1)-1}(about 3 lg r + 0.7).

Since tw_1(3.66) = 12.6 > 11, tw_h(11) < tw_{h+1}(3.66). The new bound is smaller as soon as
2(t+r-4) + 1 <= 2r(t-1) - 1, that is (t-2)(r-1) >= 0. So:

**The new bound is strictly smaller than Taylor's for every t >= 3 and r >= 2.** Heights in twos:

| (t,r) | new | Taylor |
|---|---|---|
| (3,2) | 2 | 7 |
| (4,2), (3,3) | 4 | 11 |
| (t,2) | 2t-4 | 4t-5 |
| (5,5) | 12 | 39 |
| (12,12) | 40 | 263 |

In Taylor's convention (entries of a stack of threes): new <= a stack of 2(t+r-3) threes, against 2r(t-1) entries.
Checked by program for all 3 <= t <= 12, 2 <= r <= 12. For t = 2 neither tower matters: U(2,r) <= e r!.

## 6. Brute force and tests

- U(2,2) = 5: exhaustive (u2.c). Colouring exists for n = 4, none for n = 5, 6.
- U(2,3): 14 <= U(2,3) <= 16 confirmed; equality with 14 not confirmed (search hit the node limit).
- Step as an algorithm (step_test.py, written from the statement, not from the note's own test program): lazy colourings on up to 183
  points; Lemma 2.1 replaced by exhaustive search in a small block (a failed search is a skip, not a failure); every
  claim asserted (number of coordinates, Lemma 2.1 conclusion on all unions, invariant, colour of B_c u s, block count,
  final family checked on all unions). Ten colouring families (random, size, size mod m, parities, min, max, weights,
  min-max, mixed, greedy sum-free) times 150 seeds, parameters (t,r,L,M) = (2,2,2,1), (2,3,5,1), (3,2,3,5), (2,4,16,1),
  (4,2,4,9). 3,748 completed runs, 3,752 skips, no assertion failed. Both cases occurred for the first four parameter sets;
  (4,2) only reached Case 1. This tests the logic of the step, not Lemma 2.1 at its true size and not the tower.

## 7. How an expert would see it

- Level: a nice short improvement, worth a short note or a remark in a paper; not a new method. The step is the
  Erdos-Szekeres style double induction (drop a colour or drop a set) put on top of Taylor's Lemma 2.1, where Taylor
  iterates Lemma 2.1 rk-k+1 times and pays two exponentials each time. The gain is real: the height becomes additive
  in t and r instead of multiplicative. An expert would find it within an hour once the question is asked, and would be
  mildly surprised that it is not in the literature.
- From memory only: I do not know this bound or this argument in Graham-Rothschild-Spencer (Section 3.4 proves
  Folkman and finite unions without tracking bounds), in finitisations of Baumgartner's or the ultrafilter proof, or in
  Towsner's work. Colour-dropping recursions of this kind do appear for monochromatic subspaces (Frederickson-Yepremyan),
  which is the nearest relative I know. I cannot exclude folklore. This is memory, not a search.
- Simplifications and strengthenings:
  1. State it off-diagonally: targets t_c per colour, list for colour c of length U for the other colours.
  2. Constant 10 instead of 11 (Section 4). Use the exact count 1 + r(2^{L-1} - 1) and recursion (1) rather than Lemma 3.2.
  3. Lemma 3.2 can be sharpened to about k^{3^{m-2}}; it changes constants only.
  4. The height is forced by the step as it stands: U is doubly exponential in both L and M. Any further gain needs
     either b(m,K) singly exponential in m or a vector colouring that does not use all 2^{L-1} unions.
  5. Via S(t,r) <= 2^{U(t,r)} the same height plus one holds for non-repeating sums (Folkman numbers).

## 8. Recommendation

Accept the step. Replace the consequence in the note by the theorem of Section 4, fix the Case 2 wording, quote
Taylor in one convention, and drop U(2,3) = 14 unless someone confirms it. A Lean proof of the step should be short;
the tower bookkeeping with the factor 4 is the only part that needs care.
