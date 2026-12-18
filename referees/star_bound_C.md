# Review C of the final text of the star bound (PROOF_STARS.md)

Date: 2026-12-18. Reviewer: an independent session that did not write the proof and did not read
the earlier referee reports. Reviewed files, all in this repository:
`PROOF_STARS.md` (every line), `PROOF_SHORT.md` and `README.md` (consistency with
`DisjointUnions/Main.lean`, `Check.lean` and with Taylor 1981). No network was used.

## Verdict

**ACCEPT. No fatal issue and no mathematical error found.** Theorems 1, 2 and 3 of PROOF_STARS.md
follow from the text as written, with the constants as written. One passage (the proof of
Theorem 3) is correct but too short for a reader to check without filling in steps; replacement
text is given below. The rest are cosmetic.

Confidence that Theorem 1 and Theorem 2 are correct as stated: **93%**.
Confidence that Theorem 3 (with its size claim) is correct as stated: **90%**.
Confidence that PROOF_SHORT.md part (a) matches the Lean statement: **98%**; part (b) arithmetic: **95%**.
The remaining doubt is the usual one for a 5-page probabilistic argument read by one AI session;
it is not tied to a specific line.

## What was checked, line by line

### Section 0
- Monotonicity of the property in `n`, and the passage to a system `V` of size `>= U(t,r)`: correct.
- "Theorem 1 implies the recursion": `E` is nonempty (`t-1 >= 1`), so its colour occurs on `NU(D)`;
  the unions of `E ∪ {x}` are listed completely. Correct.

### Lemma 1
Derivative formula checked by hand; Cauchy-Schwarz with sd(1_F) <= 1/2 and sd(|S|) = sqrt(ns(1-s));
`s(1-s) >= p(1-p)` on `[p, 1/2]`. Correct. Brute force: 3000 random families, `n <= 9`, the ratio
lhs/rhs never exceeded 1 (max 0.99999, attained by threshold families, so the constant 1/2 is sharp).

### Lemma 2
The `phi_A` are an orthonormal basis because each `z_i` is not constant; `E[phi_A | l] = prod g_i`
uses independence of the pairs; orthogonality for `A != B` uses `E g_i = 0`; the bound uses
`rho <= 1` and `|A| >= 1`. Correct. Exact enumeration in the setting of Step 3 (300 random
instances, `n <= 5`, arbitrary real `f`): `Var(E[f|l]) <= rho^2 Var f` always, with equality
attained (ratio 1.0000), so nothing can be gained here.

### Lemma 3
Induction and both uses of convexity are correct; the random case needs `G` independent of
`v^0, v^1`, which is in the statement. Exact enumeration on 400 random `G` (`m <= 3`, `|X| <= 3`):
always holds.

### Lemma 4
- Step 0. `beta <= 4^{-(1+q)}` (needs `m >= 1`, `tau <= 1`): true. `theta n >= (2m^2/beta) ln 8 >= 4/beta >= 8q`:
  true (checked for `m <= 7`, `q <= 29`, several `tau`). Inequality (1) follows from (A) exactly as
  written. `theta <= p/64 <= 1/256`, so all rates used are `<= 1/2`. `s(1-s) >= 3p/4`: true since `p <= 1/4`.
- Step 1. The label probabilities sum to 1 because `theta <= 1`. `p_i/(1-theta) <= 1/3`: true.
  `y_i ∪ s^v` has law `mu_{p_i+a}`: true.
- Step 2. `theta sqrt(n/(3p)) <= tau/sqrt(24)` is (A) rearranged; `1/sqrt(24) = 0.204 <= 1/4`. So `>= 3 tau/4`: correct.
- Step 3. The three-point law of `E[z | label]` and the formula
  `a + p_i^2/(1-theta) - (p_i+a)^2` are correct (checked numerically against the direct
  computation, 50000 random parameter sets). The bound `<= theta + theta p_i^2/(1-theta) <= 2 theta`
  holds (in fact `<= 13 theta/12`). `Var(z) >= 3p/4`: true. `rho^2 = 8 theta/(3p) <= 1/24 < 1`.
  `Var(h_i) <= rho^2/4 = 2 theta/(3p) <= theta/p <= tau^2/(64q)`: true. Chebyshev with deviation
  `tau/4`: `16/tau^2 * tau^2/(64q) = 1/(4q)`: true. Union over `q` families gives failure
  probability `<= 1/4`, so the stated `1/2` holds (with room: it is `3/4`).
- Step 4. Conditional independence of the `y_i` given the labelling, and `s^v` being a function of
  the labelling, give `E[G(v) | l] = prod h_i`. Correct, also when pairs `(G_i, p_i)` are repeated.
- Step 5. Lemma 3 with `X = {0,...,L}`; `m/(L+1) <= beta/2`; the averaging argument that fixes
  `v^0, v^1`; the swap of coordinates; `x_i ∪ e_J = y_i ∪ s^{v^sigma}`. Correct.
- Step 6. `e_J` has law `mu_{b eps}` with `1 <= b <= mL`; union bound `2^m * 2^{-m-3} beta = beta/8`;
  emptiness `m e^{-eps n} <= beta/8` by (B). `beta/2 - beta/8 - beta/8 > 0`. Correct.

### Section 3
- Thresholds decrease, scales increase, `eps_{r+1} <= 1/4`: correct.
- Nesting `C_r ⊆ ... ⊆ C_0`: both the threshold and the interval move the right way. Correct.
- `C_r` nonempty: `1 - e^{-u_{r+1}} >= 1/2`. Correct.
- Pigeonhole: `r+1` nested nonempty subsets of an `r`-set have two equal consecutive members. Correct.
- (A) holds with equality by the definition of `u_{k+1}`; (B) by `beta_1 <= beta_k`. Correct.
- Choice of `H`: a colour outside `C_{k-1}` is below `tau_{k-1}` on the whole interval
  `[eps_k, 1/4]`, and `b eps_k` lies in it for `1 <= b <= mL_k` by Step 0. This is exactly the
  interval in the definition of `C_{k-1}`. Correct. (The bound could be `(r-1) tau_{k-1}`.)
- The star is nonempty because the empty set is in no `F_c`. Correct.

### Section 4 (program `check1.py`, 50 digits, under 1 second)
- `Lambda_r = 2 + log r`, `log(1/beta_k) = 2^m(1 + r Lambda_k)`, the recursion for `Lambda_{k-1}`
  with `kappa = m + 4 + 2^m + log r`: recomputed from the definitions, they agree.
- `3 kappa <= 8(2^m r - 1)`: true for `1 <= m <= 60`, `2 <= r < 300` and `r = 2^9, ..., 2^59`;
  the minimum of the difference is exactly 0, at `m = 1, r = 2` only.
- (2): true for `m <= 20`, `r <= 15`.
- `lambda_{k-1} >= 2^m r lambda_k`, `lambda_k <= 4^{-k} lambda_0`, `lambda_0 >= 87` with equality
  at `m = 1, r = 2` (`Lambda`: 3, 20, 88): true.
- `mL_k <= 3m^2/beta_k`; `m^2 <= (9/8) 2^m` (equality at `m = 3`, checked to `m = 60`);
  `mL_k <= 27/(128 tau_{k-1}) <= 1/(4 tau_{k-1})`: true, also with the ceiling in `L_k`.
- `log u_{k+1} <= 10 * 4^{-k} lambda_0 + 2 log u_k`: true (the exact slack is `-1`).
- Sum: `sum_{k>=1} 8^{-k} = 1/7`. `u_1 < lambda_0 ln 2`. `log lambda_0 <= lambda_0/13` for
  `lambda_0 >= 87` (6.44 <= 6.69, and the difference increases). `1/13 + 10/7 = 1.5055 <= 1.51`.
- `3 + 1.51 * 2^r lambda_0 <= 2^{r+1} lambda_0`, `2(5 + log r) <= 4^r` for `2 <= r < 600`: true
  (`r = 2`: 12 <= 16).
- End to end: for all `m <= 20`, `r <= 15` the program computed `log ceil(4 u_{r+1})` from the
  definitions of Section 3 (ceilings included) and compared it with `(8r 2^m)^r`. The largest
  ratio is 0.465, at `m = 1, r = 2`.

### Section 5
- `2^r <= U(2,r)`: the colouring was checked by brute force for `r <= 4`. `U(2,r) <= floor(e r!)`:
  Greenwood-Gleason for `n + 1` vertices; correct. `U(2,2) = 5`: the colouring of `{1,2,3,4}` was
  checked by brute force.
- `m >= U(2,r) >= 2^r >= 3 + log r`: true for all `r >= 2`, with equality at `r = 2` (4 = 4).
  **For `r = 2`:** `8r = 16 <= 2^m` needs `m >= 4`, and in fact `m >= U(2,2) = 5`, so there is
  room. `(8r 2^m)^r <= 2^{2rm}`: true.
- `Z_t <= 2rY + 1 <= Y^2 = 2^{2^{Z_{t-1}}}`: true. `Z_2 <= 2e r r! + 1 <= 6 r r!`: true for `r >= 2`.
  `Z_2 = 21` for `r = 2`: true.

### Section 6
`(8r 2^m)^r = 2^{Z(m)-1}` with `Z(m) = r(m + 3 + log r) + 1`: exact. `Z(Y) <= Y^2`: true (checked
`r < 40`, `m < 30`). `Z(t-s+1) = r(t-s+4+log r) + 1`: true. Two colours: `2(t-s) + 11`: true. The
comparison with Theorem 2 in the diagonal case (two exponentials): true. The argument is correct
but compressed; see F1.

### Section 7 and counting conventions (against Taylor's paper)
Taylor's Theorem 3.1 in his notation is `U(r,k) <= k^{3^{k^{...}}}` with stack height `2k(r-1)`,
`r` sets and `k` colours, for `r, k >= 2`. His height counts all entries, the top one included
(Lemma 3.3: `c(2,k) < k^3` is height 2). In the notation of the release this is `2r(t-1)` entries.
`T_h(x)` has `h+1` entries. So: Taylor 8, 12, 40; Lean short bound `2(t+r)-3` = 7, 9, 17; by-hand
short bound `2(t+r)-7` = 3, 5, 13; star bound `2t-3` = 3, 3, 7. All table rows in README.md,
PROOF_STARS.md Section 7 and PROOF_SHORT.md Remark 3 agree with this. Taylor's lower bound
`U(t,2) > 2^{ct}` is quoted correctly. "stabilises `r(t-1)+1` sets, two exponentials for each
after the first" matches his (7) and Lemma 3.3.

### PROOF_SHORT.md against Lean
- Part (a) `4 U(t,r) <= T_{2(t+r-2)}(12)` is `DU_tower_four` (`tw ... <= 4n -> DU t r n`); the two
  forms are equivalent because the tower is divisible by 4. Inequality (1) of Section 3.1 is
  `G_bound` with `t = i+1`, `r = j+1`. `x = 2r + L + 2M` and `x + 2 <= Z` is the hypothesis of
  `step_arith`. `bT M kappa` corresponds to `b(M+1, K)`; the difference (ordered pairs, `4^M`) is
  stated in Section 5 of the text. The README code block equals `Main.lean` and `Compare.lean`.
  `Check.lean` restates both with iterates only. No `sorry`, `axiom` or `native_decide` in the
  Lean files (text search; I did not rebuild).
- Part (b): `r^2 <= (4/3)^N` for `N >= max(5, 2^r)` (tight at `r = 3`: 9 <= 9.99), the chain
  `log(3U) <= 3N + 8^N/2 <= 8^N`, `Y(2,2) = 15`, `Y(2,3) <= 48`, and the boundary cases: true.
- Remark 1 (`r(t-1) = (t+r-3) + (e+1)`, `2^{2^{12}} < 2^{3^8}`): true.

## Issues

### FATAL
None.

### FIXABLE

**F1. PROOF_STARS.md, Section 6, proof of Theorem 3, second paragraph.** The text
"After `s-1` steps at most one colour is left, with size `t-s+1`. ... (Fewer colours only make the
bound smaller.)" does not say what happens to a colour whose size reaches 1 in the middle, nor why
the recursion can always be applied. The argument is right; it needs three more sentences.
Replace the second paragraph of the proof by:

> For `j >= 0` let `m_j` be the value of `U` for the sizes `t_c - (s-1) + j`, where the colours with
> size at most 1 are dropped (this does not increase `U`, as remarked above). For `j = 0` at most
> one colour is left, with size `t-s+1`, so `m_0 <= t-s+1` (if `t = s` no colour is left and
> `m_0 = 1`). For `j >= 1` at least two colours have size at least 2, namely the two largest, so
> the recursion applies, with `r' <= r` colours: `log m_j <= (8r' 2^{m_{j-1}})^{r'} <= (8r 2^{m_{j-1}})^r`.
> Let `Z(m) = r(m+3+log r)+1`, so that `(8r 2^m)^r = 2^{Z(m)-1}`. With `Y = 2^{2^{Z(m_{j-1})-1}}`
> we get `m_j <= Y` and `Z(m_j) <= Z(Y) = rY + r(3+log r) + 1 <= Y^2 = T_2(Z(m_{j-1}))`. Hence
> `U(t_1,...,t_r) = m_{s-1} <= Z(m_{s-1}) <= T_{2(s-1)}(Z(m_0)) <= T_{2(s-1)}(Z(t-s+1))`. ∎

**F2. PROOF_STARS.md, Section 7, paragraph "Taylor [1]" and the table.** The table compares
numbers of entries, but Taylor's entries are `r` and `3` and the top entry here is `6r * r!`. The
text nowhere says that the star bound is actually smaller than Taylor's bound (for the short bound
this is a Lean theorem). It is true and takes one sentence. Add after the table:

> The comparison is not only one of heights. Write Taylor's bound as `phi` applied `r(t-1)` times
> to 1, with `phi(y) = r^{3^y}`. For `t >= 3`, `r >= 2` we have `r(t-1) >= (t-2) + 2`, and
> `6r * r! < r^{3^{r^3}} = phi(phi(1))`. Since `u < v` implies `2^{2^u} < phi(v)`, the bound of
> Theorem 2 is smaller than Taylor's.

(Check: `6r * r! <= r^{r+4}` and `r + 4 <= 3^{r^3}`.)

### COSMETIC

**C1. Lemma 4, Step 3, last sentence.** "So with probability at least 1/2 all of ..." The
computation gives 3/4. Either leave it or write: "So with probability at least `3/4`, and in
particular at least `1/2`, all of `h_1,...,h_q` are at least `tau/2`."

**C2. Section 4, "Iterating, ... = 2^r(log u_1 + (10/7) lambda_0)".** The first sum is finite, so
the first relation is `<=` and the second `=` is between the infinite sum and `10/7`. Suggested:
"Iterating, `log u_{r+1} <= 2^r(log u_1 + 10 lambda_0 sum_{k=1}^{r} 8^{-k}) <= 2^r(log u_1 + (10/7) lambda_0)`."

**C3. Section 4, "so `u_1 <= lambda_0`".** Add the reason in three words:
"so `u_1 < ln(1/tau_0) = lambda_0 ln 2 <= lambda_0`".

**C4. Section 4, line with `log ceil(4u_{r+1}) <= 3 + ...`.** Add: "(`ceil(4u) <= 8u` since `u > 1`)".

**C5. Lemma 1 uses the letter `q` for a density and Lemma 4 uses `q` for the number of families.**
Harmless; rename the density in Lemma 1 to `p'` if the file is edited anyway.

**C6. Section 5, "By the classical bound for triangles [8]".** State it: "every `r`-colouring of
the edges of the complete graph on `floor(e r!) + 1` vertices has a triangle in one colour".

**C7. Header, "How far this has been checked".** If this report is added to `referees/`, the
header and `referees/README.md` ("It was read line by line by one more session, which left no
separate report") should mention it.

**C8. Theorem 3 allows a top entry `r(t-s+4+log r)+1` that is not an integer.** Fine with real
towers; say "`T_h` is used for real arguments" or replace `log r` by `ceil(log r)`.

## Not verifiable here

- The literature statements (Sanders, Chapman-Prendiville, Bishnoi-Kucheriya, Conlon-Fox-Pham-
  Yepremyan, Bergelson, Bergelson-Hindman) and the novelty statement were not checked: no network.
  Taylor's paper was read in full and is quoted correctly.
- The Lean build was not rerun in this review; only the statements were compared.

## Programs (not included)

`check1.py` (constants of Sections 2, 4, 5, 6 and of PROOF_SHORT 3.2; under 1 s) and
`check2.py` (brute force for Lemmas 1, 2, 3 and the two base colourings; 23 s). Both
print ALL OK.
