# Two upper bounds for the disjoint unions theorem

[![Lean Action CI](https://github.com/tunaovul/disjoint-unions-bounds/actions/workflows/lean_action_ci.yml/badge.svg)](https://github.com/tunaovul/disjoint-unions-bounds/actions/workflows/lean_action_ci.yml)

December 2026. Not peer reviewed. **No human expert has checked these results.** Both bounds
have complete Lean 4 proofs, and so do the comparison with the earlier bound and the corollary on
subspaces of $\mathbb F_2^n$.

## The theorem

Colour every nonempty subset of $\lbrace 1,2,3,4,5 \rbrace$ red or blue. However you do it, there
are two disjoint nonempty sets $A$ and $B$ such that $A$, $B$ and $A \cup B$ have the same colour.
With $\lbrace 1,2,3,4 \rbrace$ this can fail: colour the sets of size 1 and 4 red and the sets of
size 2 and 3 blue.

The disjoint unions theorem of Graham and Rothschild (1971) says that the same works for any number
of sets and colours. For all $t$ and $r$ there is an $n$ such that for every colouring of the
nonempty subsets of $\lbrace 1,\dots,n \rbrace$ with $r$ colours there are $t$ pairwise disjoint
nonempty sets such that all their nonempty unions have one colour. Let $U(t,r)$ be the least such
$n$. The example says $U(2,2) = 5$.

How large is $U(t,r)$? The known upper bounds are towers of exponentials, and this repository makes
the tower shorter.

## The bounds

Write $T_h(x)$ for a tower of $h$ twos with $x$ on top, so $T_0(x) = x$ and
$T_{h+1}(x) = 2^{T_h(x)}$. To compare the bounds we count the entries of the stack, with the top
entry included: $T_h(x)$ has $h+1$ entries.

| Bound | Valid for | Entries | $t=3$, $r=2$ | $t=r=3$ | $t=r=5$ |
|---|---|---|---|---|---|
| Taylor 1981, Theorem 3.1: the stack $r^{3^{r^{3^{\cdots}}}}$ | $t,r \ge 2$ | $2r(t-1)$ | 8 | 12 | 40 |
| **Short bound**, as checked in Lean: $T_{2(t+r-2)}(12)$ | $t,r \ge 1$ | $2(t+r)-3$ | 7 | 9 | 17 |
| Short bound with better starting values, by hand: $T_{2(t+r-4)}(15)$ | $t \ge 3$, $r \ge 2$ | $2(t+r)-7$ | 3 | 5 | 13 |
| **Star bound**, as checked in Lean: $T_{2(t-2)}(6r \cdot r!)$ | $t,r \ge 2$ | $2t-3$ | 3 | 3 | 7 |

- **The short bound** replaces the product of $t$ and $r$ in the height by their sum. The proof is
  elementary and close to Taylor's: it uses his main lemma, but in separate blocks instead of
  nested. See [PROOF_SHORT.md](PROOF_SHORT.md).
- **The star bound** has a height that does not depend on the number of colours at all. The number
  of colours still enters through the top entry $6r \cdot r!$. The proof uses densities at $r+1$
  different scales. See [PROOF_STARS.md](PROOF_STARS.md).
- For two colours the by-hand form of the short bound is slightly better than the star bound (same
  height, smaller top entry). For three or more colours the star bound is better.
- For $t = 2$ none of this matters, because $U(2,r) \le e \cdot r!$ by a classical argument.
- The known lower bounds are far away. Taylor records $U(t,2) > 2^{ct}$ for every $c < 1$ and large
  $t$.

## A corollary for subspaces

Let $R_2(t;k)$ be the least $n$ such that every colouring of the nonzero vectors of $\mathbb F_2^n$
with $k$ colours has a $t$-dimensional subspace whose nonzero vectors have one colour. Disjoint sets
have independent indicator vectors, so $R_2(t;k)\le U(t,k)$. This reduction is well known. With the
star bound it gives, for $t,k\ge2$,

$$R_2(t;k)\le T_{2(t-2)}(6k\cdot k!),$$

which has $2t-2$ entries when it is written with $2.3k\log k$ on top.

| Bound | Entries | $t=4$ | $t=5$ |
|---|---|---|---|
| Frederickson and Yepremyan 2025 | $(k-1)(t-1)+1$ | $3k-2$ | $4k-3$ |
| Bishnoi and Kucheriya, July 2026 (top entry $c_tk\log k$) | $2^{t-1}-1$ | 7 | 15 |
| This corollary (top entry $2.3k\log k$) | $2t-2$ | 6 | 8 |

For every fixed $t\ge4$ and many colours this is smaller than the other two. For $t=3$ the bound of
Bishnoi and Kucheriya is better, and for two colours the one of Frederickson and Yepremyan is.

The corollary is an improvement among bounds stated for many colours, and not necessarily the best
that known methods give. Conlon, Fox, Pham and Yepremyan 2024 remark, without a proof, that an
adaptation of Sanders' method to $\mathbb F_2^n$ gives, for two colours, a tower whose height is
bounded independently of $t$. For more colours we found no such statement, but the same adaptation
may well be better than all three bounds in the table.

## The Lean theorems

```lean
/-- `tw h x`: a tower of `h` twos topped by `x`. -/
def tw (h x : ℕ) : ℕ := (fun y => 2 ^ y)^[h] x

theorem disjoint_unions (t r n : ℕ) (ht : 1 ≤ t) (hr : 1 ≤ r)
    (hn : tw (2 * (t + r - 2)) 12 ≤ n) (χ : Finset (Fin n) → Fin r) :
    ∃ D : Fin t → Finset (Fin n), (∀ i, (D i).Nonempty) ∧
      (∀ i j, i ≠ j → Disjoint (D i) (D j)) ∧
      ∃ c, ∀ T : Finset (Fin t), T.Nonempty → χ (T.biUnion D) = c

theorem new_lt_taylor (t r : ℕ) (ht : 3 ≤ t) (hr : 2 ≤ r) :
    tw (2 * (t + r - 2)) 12 < taylor r t

theorem disjoint_unions_stars (t r n : ℕ) (ht : 2 ≤ t) (hr : 2 ≤ r)
    (hn : (fun y => 2 ^ y)^[2 * (t - 2)] (6 * r * r.factorial) ≤ n)
    (χ : Finset (Fin n) → Fin r) :
    ∃ D : Fin t → Finset (Fin n), (∀ i, (D i).Nonempty) ∧
      (∀ i j, i ≠ j → Disjoint (D i) (D j)) ∧
      ∃ c, ∀ J : Finset (Fin t), J.Nonempty → χ (J.biUnion D) = c

theorem star_lt_taylor (t r : ℕ) (ht : 2 ≤ t) (hr : 2 ≤ r) :
    (fun y => 2 ^ y)^[2 * (t - 2)] (6 * r * r.factorial) < taylor r t

theorem subspace (t k n : ℕ) (ht : 2 ≤ t) (hk : 2 ≤ k)
    (hn : (fun y => 2 ^ y)^[2 * (t - 2)] (6 * k * k.factorial) ≤ n)
    (χ : (Fin n → ZMod 2) → Fin k) :
    ∃ W : Submodule (ZMod 2) (Fin n → ZMod 2), Module.finrank (ZMod 2) W = t ∧
      ∃ c, ∀ w ∈ W, w ≠ 0 → χ w = c
```

Here `taylor r t` is Taylor's stack with `2 * r * (t - 1)` entries, written as
`(fun y => r ^ (3 ^ y))^[r * (t - 1)] 1`. The colouring `χ` also gives a colour to the empty set,
which plays no role. `disjoint_unions_tw` is the same theorem with `n` equal to the tower.

The proofs are complete: there is no `sorry`, and they use only the standard axioms `propext`,
`Classical.choice` and `Quot.sound`. [Check.lean](Check.lean) states all five theorems again with Mathlib
notions only and prints the axioms. The CI fails if they are not exactly these three, and it
replays the proofs in the kernel with `leanchecker`.

To build it (Lean v4.33.1, Mathlib v4.33.1, no other dependency):

    lake exe cache get
    lake build
    lake env lean Check.lean

## How each bound was checked

- **Short bound, $T_{2(t+r-2)}(12)$:** complete Lean proof.
- **Short bound, $T_{2(t+r-4)}(15)$:** the two main steps are the ones in Lean. The starting values
  and the final computation are by hand. Two independent AI referee sessions checked the step and
  each wrote out an induction for the constant.
- **Star bound, $T_{2(t-2)}(6r \cdot r!)$:** complete Lean proof, with exactly these constants. The
  proof in words was also read by three AI referee sessions. The version with a different size for
  each colour (Theorem 3 in PROOF_STARS.md) is by hand only.
- **Comparison with Taylor, and the corollary for subspaces:** complete Lean proofs.

The five reports are in [referees/](referees/), with a note on what each of them covers. The
referees belong to the same family of AI models that produced the proofs, so a reading by a human
expert would be very welcome. Lean settles that the proofs are correct. What it cannot settle is
whether the bounds are new.

## Literature

Taylor's bound is the best upper bound for this theorem that we could find in the literature. The
search was made on 18 December 2026 (arXiv, OpenAlex, Semantic Scholar, zbMATH, MathOverflow,
Zenodo, GitHub and the papers that cite Taylor). It found no better stated bound, and no theorem
that implies one of the two bounds above. MathSciNet and Google Scholar were not used. A search can
miss things, and earlier references are welcome.

- **Read:** Taylor 1981. Frankl, Graham and Rödl 1990 give a different proof of the theorem, through
  Ramsey's theorem for hypergraphs and Folkman's theorem. They state no bound, and the one that comes
  out of their proof is much larger than Taylor's.
- **Not read:** Prömel and Voigt 1990; Erdős, Nešetřil and Rödl 1990; Nešetřil and Rödl 1983 and
  1986; Graham, Rothschild and Spencer, *Ramsey Theory*, Section 3.4; Setyawan's thesis of 1998.
- **Related ideas.** For sums of integers and for subspaces of $\mathbb F_2^n$, bounds whose height
  does not depend on the number of colours were known before: Sanders 2020, and Chapman and
  Prendiville 2020 for Brauer configurations; Bishnoi and Kucheriya 2026 for subspaces, where Conlon,
  Fox, Pham and Yepremyan 2024 also remark that Sanders' method can be adapted. Older roots are in
  Bergelson 1986 and Bergelson and Hindman 1988. The star argument is an analogue for set unions of
  methods known there, not a new method.

**Relation to Erdős problem #531.** Folkman's theorem on sums of integers, the subject of
[problem #531](https://www.erdosproblems.com/531), follows from the disjoint unions theorem by
reading sets as binary numbers. For integers the method of Sanders is stronger in the number of
colours, and by our own rough estimate also for two colours and many integers. So nothing is claimed
here about that problem.

## Files

| File | Content |
|---|---|
| [PROOF_SHORT.md](PROOF_SHORT.md) | the short bound, with a table that matches the text to the Lean files |
| [PROOF_STARS.md](PROOF_STARS.md) | the star bound, and a version with a different size for each colour |
| `DisjointUnions/Defs.lean` | `tw`, and the passage from subsets of $\mathbb N$ to `Fin n` |
| `DisjointUnions/Taylor.lean` | Taylor's Lemma 2.1 |
| `DisjointUnions/Step.lean` | the recursion step |
| `DisjointUnions/Tower.lean` | the tower computation |
| `DisjointUnions/Main.lean` | the theorem |
| `DisjointUnions/Compare.lean` | the comparison with Taylor's bound |
| `DisjointUnions/Stars/` | the star bound, 14 files; `Main.lean` has the two main theorems |
| `DisjointUnions/Stars/Corollaries.lean` | the star bound for every larger $n$, below Taylor's bound, and the corollary for subspaces |
| [referees/](referees/) | the five referee reports |

## Credits

The theorem is due to R. L. Graham and B. L. Rothschild. The main lemma of the short bound and the
bound it is compared with are due to A. D. Taylor. The Lean proof builds on
[Mathlib](https://github.com/leanprover-community/mathlib4).

The proofs, the Lean code and the referee reports were produced by Claude (Anthropic); I chose the
direction and decided on publication.

## References

- B. Frederickson, L. Yepremyan, *Vector space Ramsey numbers and weakly Sidorenko affine
  configurations*, Q. J. Math. 76 (2025) 77–94. [arXiv:2308.13489](https://arxiv.org/abs/2308.13489).
- V. Bergelson, *A density statement generalizing Schur's theorem*, J. Combin. Theory Ser. A 43
  (1986) 338–343. (Known to us through its review.)
- V. Bergelson, N. Hindman, *Density versions of two generalizations of Schur's theorem*, J. Combin.
  Theory Ser. A 48 (1988) 32–38. (Known to us through its review.)
- A. Bishnoi, G. Kucheriya, *Multicolor vector space Ramsey numbers over the binary field*, 2026.
  [arXiv:2607.17263](https://arxiv.org/abs/2607.17263).
- J. Chapman, S. Prendiville, *On the Ramsey number of the Brauer configuration*, Bull. Lond. Math.
  Soc. 52 (2020) 316–334. [arXiv:1904.07567](https://arxiv.org/abs/1904.07567).
- D. Conlon, J. Fox, H. T. Pham, L. Yepremyan, *On the clique number of random Cayley graphs and
  related topics*, 2024. [arXiv:2412.21194](https://arxiv.org/abs/2412.21194).
- P. Erdős, J. Nešetřil, V. Rödl, *On Pisier type problems and results*, in: Mathematics of Ramsey
  Theory, Springer (1990) 214–231.
- P. Frankl, R. L. Graham, V. Rödl, *Iterated combinatorial density theorems*, J. Combin. Theory
  Ser. A 54 (1990) 95–111.
- R. L. Graham, B. L. Rothschild, *Ramsey's theorem for n-parameter sets*, Trans. Amer. Math. Soc.
  159 (1971) 257–292.
- J. Nešetřil, V. Rödl, *Another proof of the Folkman-Rado-Sanders theorem*, J. Combin. Theory
  Ser. A 34 (1983) 108–109.
- J. Nešetřil, V. Rödl, *Finite union theorem with restrictions*, Graphs Combin. 2 (1986) 357–361.
- H. J. Prömel, B. Voigt, *Graham-Rothschild parameter sets*, in: Mathematics of Ramsey Theory,
  Springer (1990) 113–149.
- T. Sanders, *Bootstrapping partition regularity of linear systems*, Proc. Edinb. Math. Soc. 63
  (2020) 630–653. [arXiv:1904.07581](https://arxiv.org/abs/1904.07581).
- A. D. Taylor, *Bounds for the disjoint unions theorem*, J. Combin. Theory Ser. A 30 (1981)
  339–344.

## License

Code (the Lean files and the CI configuration): Apache-2.0, see [LICENSE](LICENSE). Text (this file,
the two proofs and `referees/`): [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
