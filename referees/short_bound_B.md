> Referee report by a Claude (Anthropic) session that did not write the argument it reviews, 18 December 2026. Parts 1 and 2 review the first note on the short bound, called "the note" below. Part 3 is not a review: it is the first version of the proof of the star bound, found by this session. It was then refereed in [star_bound_A.md](star_bound_A.md) and [star_bound_B.md](star_bound_B.md), and the current text is [PROOF_STARS.md](../PROOF_STARS.md). Edited for publication: local file paths and references to internal notes were removed or replaced, and the title was adjusted. Nothing else was changed.

# Referee B on the short bound: review of the bound U(t,r) <= tower of height 2(t+r-4)

Status: Part 1 written before opening the note (only Taylor 1981 was read). Nothing here has been checked against the literature.

Notation. U(t,r): least n such that every r-colouring of the nonempty subsets of [n] has t pairwise disjoint nonempty sets with all nonempty unions in one colour. NU(D): nonempty unions of a disjoint family D. "System of size m" = m pairwise disjoint nonempty sets. F_c = sets of colour c. mu_p = the product measure on subsets of [n] (each point in with probability p).

## Part 1 (blind)

### 1.1 Attempts to refute

- r fixed, t growing: the random colouring gives U(t,2) > 2^(ct) (quoted by Taylor). Single exponential, far below any tower.
- t fixed, r growing: colouring a set by its size turns a Schur-type lower bound into U(t,r) >= U(2,r) >= c^r. Random r-colouring of sums gives only a power of r. Single exponential in r.
- Product-type colourings: colour A by chi_1(A meet X) if A meets X, else by a disjoint palette chi_2(A) on Y. This gives U(t,r1+r2)-1 >= (U(t,r1)-1) + (U(t,r2)-1), additive only.
- Small values: U(t,1) = t, U(1,r) = 1, U(2,2) = 5, U(2,3) = 14. The claim starts at t = 3, r = 2 (height 2, constant on top), so there is no conflict as long as the top constant is not specified too small.
- Conclusion: no known type of lower bound is within sight of contradicting the claim. If the claim is false, it is because of the proof, not because of a counterexample.

### 1.2 What a proof needs

2(t+r-4) = 2((t-2)+(r-2)) is what one gets from a recursion
U(t,r) <= doubleexp( max(U(t-1,r), U(t,r-1)) ) with U(2,2) = 5 at the end.

First idea: if some colour is absent from a subsystem of size U(t,r-1), stop. Otherwise every colour c is needed, and one wants one set D' of size U(t-1,r) and, for EVERY colour c at once, a set x_c disjoint from D' with chi(x_c u s) = c for all s in NU(D') and s = empty ("a star of colour c over D'"). Then D' has a one-coloured (t-1)-family, of colour c say, and adding x_c finishes.

Obstacle: the plain use of Taylor's Lemma 2.1 with a block A in front gives stars a u d with a COMMON part d, and {a u d} is not a system, so "colour c is absent from all a u d" does not give a subsystem without c. Point to check in the submitted proof.

### 1.3 My proof of the recursion (density version)

Step S (stars for many colours at once). Let (p_i, G_i), i = 1..q, with p_i in (0,1) and G_i families with mu_{p_i}(G_i) >= tau. If n is large there are disjoint nonempty e_1..e_m and sets x_1..x_q disjoint from them with x_i u e_J in G_i for all i and all J subset [m] (J empty allowed).
Proof. Let eps be small. Choose disjoint random sets s^{j,l} (j <= m, l <= L): each point lies in each of them with probability eps and in none with probability 1-theta, theta = mLeps. Outside their union W choose y_i independently, with probability p_i/(1-theta). For v in {0..L}^m let s^v be the union of the s^{j,l} with l <= v_j. Then y_i u s^v has law mu_{p_i+|v|eps}.
 (a) By Pinsker, mu_{p+|v|eps}(G_i) >= 3tau/4 when theta*sqrt(n/(2p(1-p))) <= tau/4.
 (b) Let h_i = P(y_i u s^v in G_i | all s^{j,l}). Its mean is >= 3tau/4. Its variance is at most rho^2/4, where rho^2 = Var(E[z|letter])/Var(z) for one coordinate z of y_i u s^v (expand in the product basis: the conditional expectation multiplies the coefficient of A by at most rho^|A|). Here rho^2 = O(theta/p(1-p)). So for theta small all h_i >= tau/2 with probability >= 1/2, and since the y_i are conditionally independent, P(all y_i u s^v in G_i) >= alpha := (1/2)(tau/2)^q for every v.
 (c) Cauchy-Schwarz m times: for independent uniform v^0, v^1 in {0..L}^m the probability that all 2^m corners are good is >= alpha^(2^m). Coincidences v_j^0 = v_j^1 cost m/(L+1) <= alpha^(2^m)/2. So some fixed a_j < b_j work with probability >= eta := alpha^(2^m)/2. Put e_j = union of s^{j,l}, a_j < l <= b_j, and x_i = y_i u s^a. QED (e_j nonempty if m exp(-eps n) < eta.)
 Size: log2 n = O(2^m * q * log(1/tau)) plus lower order terms.

Recursion. Let M = U(t,r-1), m = U(t-1,r). Give each point a uniform label in {0..M}; x_i = points with label i (i = 1..M). Each x_I has law mu_{|I|/(M+1)}. If some colour c has mu_{j/(M+1)}(F_c) < 2^(-M-1) for all j = 1..M, then some system of size M avoids c, and U(t,r-1) finishes. Otherwise every colour c has some p_c = j/(M+1) with mu_{p_c}(F_c) >= 2^(-M-1), and Step S with the r pairs (p_c, F_c) finishes as in 1.2. Hence
  log2 U(t,r) <= C r U(t,r-1) 2^{U(t-1,r)}.
This proves the claim, with a better height: 2 exponentials per unit of t but only 1 per unit of r, so height 2(t-2)+(r-2).

### 1.4 A stronger statement: the height need not grow with r

THEOREM A (own argument, needs an independent referee). For t >= 3, r >= 2:
  U(t,r) <= 2^(2^(6 r U(t-1,r))),
hence, with U(2,r) <= e r!, U(t,r) <= a tower of 2(t-2) twos with 18 r r! on top.

Proof. m = U(t-1,r), T = r+1 scales eps_1 < ... < eps_T, thresholds 1 = tau_T > tau_{T-1} > ... > tau_0, an integer Q. Let A_l(tau) = colours c with mu_{i eps_l}(F_c) >= tau for some 1 <= i <= Q.
For each scale k run Step S with eps = eps_k and all pairs (p,F_c), l > k, c in A_l(tau_k), p = the rate i eps_l that witnesses it (q <= r^2 pairs). Call eta_k the success probability. Each e_J has law mu_{i eps_k} with i <= mL <= Q. So a colour outside A_k(tau_{k-1}) occurs on NU{e_j} with probability at most 2^m r tau_{k-1}; choose tau_{k-1} = eta_k/(2^(m+2) r). Hence there is a system D_k of size m on which only colours of A_k(tau_{k-1}) occur, and which has a star of colour c over it for every c in the union of the A_l(tau_k), l > k.
D_k contains a one-coloured (t-1)-family, colour c_k, so c_k in A_k(tau_{k-1}). If c_k in A_l(tau_k) for some l > k, add the star: done. If not, for k < l: c_k not in A_l(tau_k), but c_l in A_l(tau_{l-1}) subset A_l(tau_k) since l-1 >= k. So c_1..c_{r+1} are distinct, impossible with r colours.
Sizes. With lam_k = log2(1/tau_k): lam_{k-1}+1 <= 2^(m+3) r^2 (lam_k+1), so lam_0+1 <= (2^(m+3) r^2)^(r+1). Q <= tau_0^-2. With u_k = n eps_k: u_1 = lam_0, u_{k+1} = 16 Q^2 u_k^2/tau_0^2 (covers Pinsker, variance, nonemptiness), n = 4 Q u_T <= tau_0^(-2^(r+4)). So log2 log2 n <= r+4+(r+1)(m+3+2 log2 r) <= 6 r m, using m >= U(2,r). QED

Sanity: for t = 2 the same proof gives only 2^(2^(O(r log r))) against the true e r!, so it is lossy but not contradictory. For r = 2 the height is 2(t-2), the same as the claim; for r >= 3 it is smaller than the claim by 2(r-2).

### 1.5 Verdict of Part 1

The claim is consistent with everything I know and I can prove it (1.3), with room to spare (1.4). Confidence in 1.3: high. In 1.4: high, but it was written in one sitting and needs its own referee.

(End of the part written blind. Constants in 1.4 are tightened and re-derived in Part 3.)

## Part 2 (line-by-line check of the note)

### 2.1 Verdict on the step: CORRECT, no gap

- *Coordinates.* Lists are shorter than L while the step runs, so the vector has at most 1 + r(2^(L-1)-1) <= r 2^(L-1) entries. The colour count r^(r 2^(L-1)) is right.
- *Lemma 2.1.* Used with M+1 sets, gives d_1 and |D| = M. X u S is never empty because S is nonempty. Fine.
- *Case 1.* The new unions of V^c are exactly X u d_1 with X empty or a union of the old V^c, and f(X) != c for all of them. V^c stays disjoint because d_1 is in a fresh block. At length L = U(t,r-1) only r-1 colours occur; for r = 2 this is U(t,1) = t. Fine.
- *Case 2.* X_c may be empty. B_c = X_c u d_1 is disjoint from D (fresh block), and B_c u s has colour f(X_c) = c. The (t-1)-family in NU(D) has some colour c, and B_c exists for every c, so it exists for that one. Fine.
- *Count.* At most r(L-1) uses of Case 1 without finishing, so r(L-1)+1 blocks. My runs reach this maximum for several (r,L), so the count is not slack.
- t = 2 is allowed (M = U(1,r) = 1).
- This resolves the obstacle in 1.2: the sets added to V^c come from different blocks, so they have no common part.

### 2.2 Issues, all minor

1. **Uniform constant was missing.** The note says "expected but not written out". It is true: 3U(t,r) <= 2^(2^(3N)) with N = max(U(t,r-1),U(t-1,r)), so 3U(t,r) <= T_{2(t+r-4)}(15) for all t >= 3, r >= 2, where T_h(x) is h twos with x on top. Proof in the write-up; the one numerical inequality was also checked for r <= 8.
2. **Height convention.** T_h(15) has h+1 entries; Taylor's stack has 2r(t-1) entries including the top. So compare 2(t+r-4)+1 with 2r(t-1) (t = 3, r = 2: 3 against 8; t = r = 5: 13 against 40).
3. Taylor's own proof says s' is in NU(T); s' can also be empty (s = d_r). Harmless; the write-up treats it.
4. For m = 2 the prefix chain alone is enough (K+1 sets instead of Taylor's K+2). Not needed.
5. Not checked by me: two side remarks in the note, the Lean statements, and the whole novelty search.

### 2.3 Own implementation (programs not included here)

Colourings are oracles that fix a colour only when asked; "greedy" and "antistar" see the current lists and try to avoid finishing. Every claim of the proof is asserted and every returned family is re-verified from the definition.

| Test | Runs | Result |
|---|---|---|
| Step alone, (r,L,M) = (2,2,1), (2,3,1), (3,2,1), (2,4,1), (3,3,1), (4,2,1) | 9,150 | no failure; block maximum r(L-1)+1 reached |
| Full (t,r) = (2,2), L = 2 | 2,700 | all return a verified pair |
| Full (2,3), L = 5 | 2,100 | 2,093 verified, 7 stopped by a 4 s limit |
| Full (3,2), L = 3, M up to 5 | 861 | 839 verified, 22 stopped by the time limit |
| Full (4,2), L = 4, M capped at 9 | 168 | 121 verified, 23 time limit, 24 hit my cap on M (the proof allows M = U(3,2) >= 41, so this is not a failure) |
| (3,2) with the lemma replaced by exhaustive search in blocks of at most 11 points, including random colourings | 300 | 295 verified, 5 random ones had no solution inside 11 points |

No assertion failed. The unfinished runs are limits of the search, not counterexamples. In the Full rows the random (hash) colourings were used only for (2,2).

Exact values recomputed: U(2,2) = 5 (exhaustive). Colourings by size give U(2,3) >= 14 and **U(3,2) >= 41** (the size problem for t = 3, r = 2, repeats allowed, has exact value 41).

### 2.4 Verdict

The theorem U(t,r) <= T_{2(t+r-4)}(15), t >= 3, r >= 2, is correct. Confidence 98%. It has two independent proofs: the fresh-block step, and 1.3 above. The fresh-block proof is the one to publish: it is shorter and uses only Taylor's lemma.

## Part 3. A stronger bound: height independent of the number of colours

This goes beyond the task. It is my own argument, checked only by me, so treat it as UNREFEREED. It matters because the literature notes (on Bishnoi-Kucheriya and Sanders) say that no analogue of "height independent of r" is known for disjoint unions.

**Theorem A.** For t >= 3, r >= 2: U(t,r) <= 2^(2^(4 r U(t-1,r))). Hence U(t,r) <= T_{2(t-2)}(18 r r!).

For r = 2 the height is the one above. For r >= 3 it is smaller by 2(r-2), and for fixed t it no longer grows with r.

*Idea.* Find a system D of size m = U(t-1,r) such that every colour occurring on NU(D) has a star over D (a set x disjoint from D with chi(x u s) = c for s empty and all s in NU(D)). The one-coloured (t-1)-family in D then extends. Colours that are dense at a scale have stars over much smaller sets; colours that are very rare at the scale of D can be avoided on NU(D). r+1 scales suffice by pigeonhole.

**Notation.** F_c = sets of colour c, as a family of subsets of [n]; mu_p = product measure. m = U(t-1,r), T = r+1. Thresholds 1 = tau_T > ... > tau_0 and rates eps_1 < ... < eps_T. A_l(tau) = set of colours c with mu_{i eps_l}(F_c) >= tau for some integer 1 <= i <= Q.

**Parameters.** For k = T: alpha_T = 1. For k < T: alpha_k = (1/2)(tau_k/2)^(r^2). In both cases eta_k = (1/2) alpha_k^(2^m), tau_{k-1} = eta_k/(2^(m+2) r), L_k = ceil(2m alpha_k^(-2^m)). Q = m max L_k. u_1 = log2(1/tau_0), u_{k+1} = (4 Q u_k/tau_0)^2, eps_k = u_k/n, n = ceil(4 Q u_T). One checks Q <= 1/tau_0.

**Lemma V.** Let the pairs (l_i,z_i), i = 1..n, be independent, z_i in {0,1}, and rho^2 = max_i Var(E[z_i|l_i])/Var(z_i). Then Var(E[f(z)|l]) <= rho^2 Var f(z) for every f.
*Proof.* Expand f in products phi_A of the normalised z_i. E[phi_A|l] is the product over A of E[phi_i|l_i]; these are orthogonal for different A, with squared norm at most rho^(2|A|). QED

**Step for scale k.** Let eps = eps_k, L = L_k, theta = mL eps <= 1/4. Every point independently lies in exactly one of the mL sets s^{j,h} (j <= m, h <= L) with probability eps each, or in none. Let S be the set of pairs (l,c) with l > k and c in A_l(tau_k), so |S| <= r^2, and let p = p_{l,c} = i eps_l <= 1/4 be a rate with mu_p(F_c) >= tau_k. Points in no s^{j,h} go into y_{l,c} with probability p/(1-theta), independently for all pairs in S. For v in {0..L}^m let s^v be the union of the s^{j,h}, h <= v_j. Then y_{l,c} u s^v has law mu_{p+|v|eps}.
1. *Mean.* By Pinsker, |mu_{p+|v|eps}(F_c) - mu_p(F_c)| <= theta sqrt(n/(2p(1-p))) <= Q u_k/sqrt(u_l) <= tau_k/4.
2. *Concentration.* Let h_{l,c} = P(y_{l,c} u s^v in F_c | all s^{j,h}). Lemma V applies with rho^2 <= 2.5 theta/p, so Var h <= theta/p <= tau_k^2/(32 r^2). By Chebyshev and a union bound over S, all h_{l,c} >= tau_k/2 with probability at least 1/2.
3. Given the s^{j,h} the y's are independent, so for every v: P(y_{l,c} u s^v in F_c for all pairs in S) >= alpha_k.
4. *Cube.* Let G(v) be the indicator of the event in 3. For v^0, v^1 independent uniform in {0..L}^m, Cauchy-Schwarz m times and convexity give P(G = 1 at all 2^m mixed corners) >= alpha_k^(2^m). The chance that v^0_j = v^1_j for some j is at most m/(L+1) <= alpha_k^(2^m)/2. So there are fixed a_j < b_j for which all corners are good with probability >= eta_k.
5. Put e_j = union of s^{j,h}, a_j < h <= b_j, and x_{l,c} = y_{l,c} u s^a. Then x_{l,c} u e_J has colour c for all J subset [m], including the empty one.
6. *Rare colours.* For nonempty J, e_J has law mu_{i eps_k} with 1 <= i <= mL <= Q. So the chance that some e_J has a colour outside A_k(tau_{k-1}) is at most 2^m r tau_{k-1} = eta_k/4. The chance that some e_j is empty is at most m e^(-u_k) <= eta_k/4.

Hence for each k = 1..T there is a system D_k of size m such that only colours of A_k(tau_{k-1}) occur on NU(D_k), and every colour in A_l(tau_k) with l > k has a star over D_k.

**End of proof.** D_k contains a one-coloured (t-1)-family, colour c_k, and c_k is in A_k(tau_{k-1}). If c_k is in A_l(tau_k) for some l > k, its star completes a t-family. Suppose this never happens. For k < l we have c_k not in A_l(tau_k), while c_l is in A_l(tau_{l-1}), a subset of A_l(tau_k) because tau_{l-1} >= tau_k. So c_1, ..., c_{r+1} are distinct, which is impossible with r colours.

**Size.** With lam_k = log2(1/tau_k): lam_T = 0 and lam_{k-1}+1 <= 2^(m+2) r^2 (lam_k+1), so lam_0+1 <= (2^(m+2) r^2)^(r+1). Also n <= tau_0^(-2^(r+4)). So log2 log2 n <= r+4+(r+1)(m+2+2 log2 r) <= 4rm, using m >= U(2,r) >= (3^r+1)/2.
**Iteration.** z_t = 4r U(t,r) + 2 satisfies z_t <= 2^(2^(z_{t-1})), and z_2 <= 4 e r r! + 2 <= 18 r r!. QED

**Checks done.** Lemma V exactly for n <= 7 (1,800 random, modular and threshold families; maximal ratio 1). Cube inequality for m <= 3 (600 cases). All parameter conditions, the recursion for lam and the closed form in high precision for r <= 5, m <= 122. A first floating-point version of the last check failed because of rounding; the high-precision version passes. The argument as a whole was not simulated, since n is far too large.

**Where a referee should look:** item 2 (conditioning on which s^{j,h} contains each point, not only on s^v), item 4 (pairs a_j < b_j fixed before the union bound in item 6), and the order of the thresholds in the end of the proof.

**Confidence in Theorem A:** about 90% as a proof. Novelty: not searched at all.

**Suggested next steps.** (1) An independent referee for Part 3. (2) If it survives, a novelty search for "height independent of the number of colours" for disjoint unions; compare Sanders 1904.07581 for integers. (3) Only then choose the headline. Theorem A would replace 2(t+r-4) for r >= 3 and change nothing for r = 2.
