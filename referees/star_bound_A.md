> Referee report by a Claude (Anthropic) session that did not write the argument it reviews, 18 December 2026. It reviews the first version of the star bound, Part 3 of [short_bound_B.md](short_bound_B.md), with the weaker constants 4r and 18 r r!. The current text is [PROOF_STARS.md](../PROOF_STARS.md), where the points under "FIXABLE" are settled. Edited for publication: local file paths and references to internal notes were removed or replaced, and the title was adjusted. Nothing else was changed.

# Referee A on the star bound: Theorem A (height independent of the number of colours)

Object refereed: Part 3 of [short_bound_B.md](short_bound_B.md).
Claim: for t >= 3, r >= 2, U(t,r) <= 2^(2^(4 r U(t-1,r))), hence U(t,r) <= a tower of 2(t-2) twos with 18 r r! on top.

## Verdict

ACCEPT. No fatal issue. Every step was re-derived by hand and each analytic ingredient was tested numerically. Two points need a sentence added (a lower bound on m that the size computation uses, and a citation or proof for the base case). Nothing changes in the statement.

Confidence that the theorem is correct as stated: 95%.
Not checked: novelty, and the statement that Taylor's height is 2r(t-1) (I did not read Taylor's paper for this report).

## 1. Definitions and parameters

- F_c contains only nonempty sets; the empty set has no colour and is simply outside every F_c. This is harmless everywhere: "x u e_J in F_c" forces the set to be nonempty, so the star x (the case J empty) is nonempty automatically; in item 6 the e_j are shown nonempty separately; the sum over c of mu_p(F_c) is 1 - (1-p)^n, not 1, and this is never used.
- Law of y u s^v: a point is in s^v with probability |v| eps, in another slice with probability theta - |v| eps (then it is in neither y nor s^v), otherwise in y with probability p/(1-theta). Total p + |v| eps, independent over points. Needs p/(1-theta) <= 1: true since p, theta <= 1/4.
- theta = m L_k eps_k <= Q u_k/n <= Q u_T/n <= 1/4, and p = i eps_l <= Q u_T/n <= 1/4, by n >= 4 Q u_T.
- tau_{k-1} < tau_k strictly, so alpha_k, eta_k increase with k, L_k decreases, Q = m L_1.
- Q <= 1/tau_0: 1/tau_0 = 2^(m+3) r alpha_1^(-2^m) and Q <= m(2m alpha_1^(-2^m) + 1). True.
- Rates increase: u_{k+1} = (4 Q u_k/tau_0)^2 > u_k because u_1 = log2(1/tau_0) >= 1.
- Emptiness: P(e_j empty) <= (1 - eps_k)^n <= e^(-u_k) <= tau_0^(1.44) <= tau_0 <= eta_k/(2^(m+2) r) <= eta_k/(4m). True.
- k = T: S is empty, alpha_T = 1, G = 1, any a_j < b_j works. Consistent.

## 2. Item 1 (mean)

KL(mu_p' || mu_p) = n KL(Bern(p') || Bern(p)) <= n (p'-p)^2/(p(1-p)) (KL is at most chi-square). Pinsker gives total variation <= (p'-p) sqrt(n/(2p(1-p))). With p'-p = |v| eps <= theta <= Q u_k/n, p >= eps_l = u_l/n (this uses i >= 1) and 1-p >= 3/4: bound <= sqrt(2/3) Q u_k/sqrt(u_l) <= Q u_k/sqrt(u_{k+1}) = tau_0/4 <= tau_k/4. Holds for every v and every admissible p. Correct.

## 3. Lemma V and item 2

Lemma V is correct. My proof (shorter than the Fourier one, and better for Lean): induction on n. Since z_1 is binary, f(z) = f_0(z') + phi_1(z_1) f_1(z') exactly, with phi_1 the normalised z_1 and z' = (z_2..z_n). Then E[f|l] = T'f_0 + g_1(l_1) T'f_1 with g_1 = E[phi_1|l_1], E g_1 = 0, E g_1^2 <= rho^2, and T' the conditional expectation for the other coordinates. The two terms are orthogonal and independent of each other in the first coordinate, so Var(E[f|l]) = Var(T'f_0) + E[g_1^2] E[(T'f_1)^2] <= rho^2 Var(f_0) + rho^2 E[f_1^2] = rho^2 Var f (induction for the first term, Jensen for the second).

Application. For fixed v and a fixed pair, z_i = 1[i in y u s^v] and the letter l_i says which slice contains i (or none). Given all letters the z_i are independent and h = E[f(z) | letters] with f the indicator of F_c. So Lemma V applies; conditioning on the full letter rather than on s^v only is fine, because rho is computed for the full letter. E[z|letter] is 1, 0 or p/(1-theta) with probabilities a = |v| eps, theta - a, 1 - theta, so Var(E[z|letter]) = a + p^2/(1-theta) - (p+a)^2 <= theta (1 + 4p^2/3), and Var z = P(1-P) >= p(1-p) >= 3p/4 since p <= P = p+a <= 1/2. So rho^2 <= 1.45 theta/p (the text says 2.5; a grid search gives a maximum of 0.996). Var h <= rho^2/4 <= theta/p <= Q u_k/u_{k+1} = tau_0^2/(16 Q u_k) <= tau_k^2/(32 r^2), the last step because Q u_k >= 2 r^2. Chebyshev with mean >= 3 tau_k/4: P(h < tau_k/2) <= 16 Var h/tau_k^2 <= 1/(2r^2); union over |S| <= r^2 pairs gives 1/2. Correct.

## 4. Items 3 and 4

- Given the letters, the y's of different pairs are independent (each uncovered point decides independently for each pair). So the conditional probability that all pairs are good at v is the product of the h's, at least (tau_k/2)^(r^2) on an event of probability >= 1/2. Hence P(G(v) = 1) >= alpha_k for every v. The y's of different pairs may overlap; that is harmless because only one star is used at the end.
- Cube: for each fixed outcome omega of (slices, y's), the box inequality gives E_{v0,v1} prod_J G(omega, v^J) >= (E_v G(omega, v))^(2^m) (Cauchy-Schwarz once per coordinate; valid for any real function). Jensen over omega gives >= (E_omega E_v G)^(2^m) >= alpha_k^(2^m). The same slices are used for all v, which is what makes the corners nested.
- Coincidences: P(v0_j = v1_j for some j) <= m/(L+1) <= alpha_k^(2^m)/2. So P(all corners good and all coordinates differ) >= eta_k, the average being over (v0, v1) and omega jointly. Hence some fixed pair (v0, v1) with all coordinates different has P_omega(all corners good) >= eta_k. Put a_j = min, b_j = max; the set of corners is the same.
- Order of quantifiers: a, b depend only on the colouring, not on omega. Item 6 is then applied to the e_J built from these fixed a, b under the unconditional law of omega: e_J is a union of i = sum over J of (b_j - a_j) disjoint slices, 1 <= i <= mL_k <= Q, so its law is exactly mu_{i eps_k}. The union bound gives eta_k/4 + eta_k/4, leaving probability >= eta_k/2 > 0 for: all corners good, no rare colour on NU(D_k), all e_j nonempty. Correct.

## 5. Item 5

x u e_J = y u s^v with v_j = b_j for j in J and a_j otherwise, because the slices h <= b_j are those h <= a_j together with a_j < h <= b_j. The e_j are disjoint (different slices), s^a uses slices h <= a_j, and y is outside all slices, so x is disjoint from every e_j. Correct.

## 6. Final pigeonhole

D_k has m = U(t-1,r) sets, so the induced colouring J -> chi(e_J) has a one-coloured (t-1)-family; its colour c_k occurs on NU(D_k), so c_k is in A_k(tau_{k-1}). If c_k is in A_l(tau_k) for some l > k, the star x of that pair with the (t-1)-family is a t-family: unions without x have colour c_k, unions with x are x u e_J. Otherwise, for k < l: c_k is not in A_l(tau_k), while c_l is in A_l(tau_{l-1}) which is contained in A_l(tau_k) because tau_{l-1} >= tau_k (a higher threshold gives a smaller set). So c_k differs from c_l for all k < l, giving r+1 distinct colours. Correct, and the direction of the inclusion is the right one.

## 7. Sizes

- log2(1/alpha_k) = 1 + r^2(lam_k + 1) for k < T, and lam_{k-1} = 2^m log2(1/alpha_k) + m + 3 + log2 r. So lam_{k-1} + 1 <= 2^(m+2) r^2 (lam_k + 1) (also for k = T), and lam_0 + 1 <= (2^(m+2) r^2)^(r+1). Correct.
- With w = 1/tau_0 >= 64: u_k <= w^(c_k), c_1 = 1, c_{k+1} = 2 c_k + 5, so c_T = 6 * 2^r - 5 and n <= 4Q u_T + 1 <= w^(6 * 2^r - 2) <= w^(2^(r+4)). Correct.
- log2 log2 n <= r + 4 + (r+1)(m + 2 + 2 log2 r). This is <= 4rm if and only if (3r-1) m >= 3r + 6 + 2(r+1) log2 r, which holds when m >= 4 for r = 2 and when m >= r+1 for r >= 3. It is FALSE for small m (for the exact parameters: r >= 4, m = 2). So a lower bound on m = U(t-1,r) is really used.
- The quoted bound U(2,r) >= (3^r+1)/2 is true (Schur's sum-free partition of {1..(3^r-1)/2}, colour a set by the class of its size), but it is quoted without proof. Replace it by a two-line fact: U(2,r) >= 2^r. Proof: for n = 2^r - 1 colour S by floor(log2 |S|), which takes r values; if A, B are disjoint with |A| <= |B| in the class [2^j, 2^(j+1)) then |A u B| >= 2^(j+1). Also U(t-1,r) >= U(2,r) because a (t-1)-family contains a pair. With m >= 2^r the inequality holds (m >= 4 for r = 2; m >= r+1 otherwise).
- Iteration: z_t = 4r U(t,r) + 2 <= 4r X + 2 with X = 2^(2^(z_{t-1} - 2)), and 4rX + 2 <= X^4 = 2^(2^(z_{t-1})). Correct. t-2 steps give 2(t-2) twos over z_2.
- Base: U(2,r) <= floor(e r!). Proof: colour the edge {i<j} of the complete graph on {0..n} by the colour of the interval (i,j]; a one-coloured triangle gives two disjoint intervals and their union. So U(2,r) <= R_r(3) - 1 <= floor(e r!) (Greenwood-Gleason). Consistent with U(2,2) = 5 and U(2,3) = 14 <= 16. Then z_2 <= 4 e r r! + 2 <= 18 r r!. Correct. The text gives no proof or citation for the base; add one.

## 8. Numerical tests (programs not included here)

| Test | What | Result |
|---|---|---|
| t1 | Lemma V, exact, n <= 8, general independent pairs (letters with 2 to 4 values, non-identical coordinates), random, indicator, modular and threshold f; 2,400 cases | max ratio Var(E[f\|l])/(rho^2 Var f) = 1.0000 (equality is attained, never exceeded) |
| t1 | rho^2 for the channel of the proof on a grid theta, p <= 1/4 | max rho^2/(theta/p) = 0.996 (claimed 2.5) |
| t2 | Box inequality with a common outcome space, m <= 3, L <= 3, 1,500 cases including adversarial supports; existence of a < b | no failure; min ratio 1.000 |
| t3 | All parameter conditions with 6000-bit arithmetic and the exact recursion, r = 2..6, m = 2..130 (505 sets): Q <= 1/tau_0, theta <= 1/4, emptiness, Pinsker, variance, n <= tau_0^(-2^(r+4)) | all hold; log2 log2 n <= 4rm fails only at (r,m) = (4,2), (5,2), (6,2), which cannot occur. At m = 2^r the ratio is between 0.28 and 0.53 |
| t4 | Item 1 against the exact total variation (size is a sufficient statistic); item 2 exactly for size families (mod, log scale, threshold, random), 648 cases | TV/bound <= 0.60; Var h/(rho^2 Var f) <= 0.70; the law of y u s^v is confirmed |
| t5, t6 | Full multi-scale construction on colourings by size, r = 2, m = 5, t = 3 (and r = 3, m = 14 for B = 2, 3, 10 only; the rest of that run was stopped for time): colour = floor(log_B size) mod r for B from 2 to 10^7, size mod r, floor(size/W) mod r, constant. Artificial thresholds, L = 1 | whenever a system with the two properties was found at every scale, the adversarially chosen c_k gave a 3-family that was verified from the definition (no assertion failed). For log_B 1000 the star came from the scale two levels above, as the proof predicts |
| t7 | One scale, colour = floor(size/1000) mod 2, e_j = union of d slices | success probability is 0 for d = 10..100 and 250, positive for d = 1, 133, 200, 400 |

Reading of t5 to t7. With L = 1 and toy spacing the step fails for some block colourings (success rate 0). This is not a counterexample: those runs violate the hypotheses (u_{k+1} >= (4 Q u_k/tau_0)^2, and the freedom to choose a < b among L large). t7 shows that the choice of the box really matters, so the cube step is doing work and cannot be dropped. The whole argument with the true parameters cannot be simulated; n is far too large.

## 9. Issues

FATAL: none.

FIXABLE:
1. The size inequality needs m >= 4 (r = 2) or m >= r+1 (r >= 3). Add the lemma U(t-1,r) >= U(2,r) >= 2^r with its two-line proof, in place of the unproved (3^r+1)/2.
2. The base U(2,r) <= e r! needs the interval-graph argument and the Greenwood-Gleason bound stated.
3. Say explicitly that the star is nonempty (it is in F_c) and that G(v) is defined on one probability space for all v.

COSMETIC:
4. rho^2 <= 2.5 theta/p can be 1.45 theta/p; nothing depends on it.
5. |S| <= r^2 can be |S| <= r: one witness (l, p) per colour in the union of the A_l(tau_k), l > k, is enough. Then alpha_k = (1/2)(tau_k/2)^r.
6. The constant 4 in the exponent has room (3 would do), not worth changing.
7. The "tower with 18 r r! on top" bounds z_t = 4rU + 2, hence U.

## 10. Corrected clean statement and outline

Theorem A. Let t >= 3, r >= 2 and m = U(t-1,r). Then U(t,r) <= 2^(2^(4rm)). Consequently U(t,r) <= T_{2(t-2)}(18 r r!), where T_h(x) is h twos with x on top.

Outline.
1. Facts: U(t-1,r) >= U(2,r) >= 2^r; U(2,r) <= floor(e r!).
2. Lemma P (mean): for p <= 1/4 and 0 <= d, |mu_{p+d}(F) - mu_p(F)| <= d sqrt(n/(2p(1-p))).
3. Lemma V (noise).
4. Lemma B (box): for G on Omega x {0..L}^m with values in [0,1] and E_omega G(., v) >= alpha for all v, there are a_j < b_j with E_omega prod over corners >= alpha^(2^m) - m/(L+1).
5. Scale lemma: for the parameters of Part 3, for each k there is a system D_k of m nonempty disjoint sets such that (i) every colour on NU(D_k) is in A_k(tau_{k-1}), (ii) every colour in A_l(tau_k), l > k, has a star over D_k. Proof: items 1 to 6 as checked above.
6. Pigeonhole over r+1 scales.
7. Arithmetic: log2 log2 n <= 4rm, then the iteration.

## 11. Simplifications for a Lean proof

I found no purely combinatorial replacement. The reason is structural: the fresh-block method pays one round per colour, which is exactly the growth in r that Theorem A removes; removing it needs stars for all dense colours over the same system at once, and that is where conditional independence and the variance bound are used. A direct comparison of the joint law of all the stars with a product law does not work either (the common part s^v makes the total variation close to 1), so the conditioning step is needed. What can be simplified:

- Replace Pinsker by one Cauchy-Schwarz: |mu_p'(F) - mu_p(F)| = |E_p[(w-1) 1_F]| <= sqrt((1 + d^2/(p(1-p)))^n - 1) <= d sqrt(2n/(p(1-p))) when n d^2 <= p(1-p). Only finite sums; no entropy. The constant is twice as large, so take u_{k+1} = (8 Q u_k/tau_0)^2; the size bound has room (exponent 6 * 2^r - 2 against 2^(r+4)).
- Prove Lemma V by the induction of Section 3 instead of an orthogonal expansion over all subsets.
- Use |S| <= r, and choose every tau, alpha, eta as a power of two and L as a power of two, so no ceilings and no real logarithms appear; Lean then only needs natural-number inequalities.
- Make all probabilities uniform counting: with N a common denominator of the rates, give every point a uniform label in [N] x [N]^S; slices and the y's are preimages of label sets. Every probability is then a ratio of cardinalities of sets of functions, and mu_{i/N} is the law of the preimage of i labels.
- Formalise in this order: the pigeonhole (short, purely combinatorial) from an abstract Scale lemma; Lemma B; Lemma V; Lemma P; the arithmetic last. A first Lean target could be the qualitative form "U(t,r) <= Phi(U(t-1,r), r) for an explicit Phi", which already gives a height independent of r.
- Estimated effort: weeks, not days. The fresh-block theorem (height 2(t+r-4)) is far cheaper to formalise.
