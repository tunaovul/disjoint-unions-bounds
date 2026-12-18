import DisjointUnions

/-! The five results, restated with Mathlib notions only (the towers are written out as iterates),
and the axioms they depend on. `(fun y => 2 ^ y)^[h] 12` is a tower of `h` twos with `12` on top.
`(fun y => r ^ 3 ^ y)^[r * (t - 1)] 1` is Taylor's alternating stack `r^(3^(r^(3^…)))` with
`2 * r * (t - 1)` entries. -/

theorem check_bound (t r n : ℕ) (ht : 1 ≤ t) (hr : 1 ≤ r)
    (hn : (fun y => 2 ^ y)^[2 * (t + r - 2)] 12 ≤ n) (χ : Finset (Fin n) → Fin r) :
    ∃ D : Fin t → Finset (Fin n), (∀ i, (D i).Nonempty) ∧
      (∀ i j, i ≠ j → Disjoint (D i) (D j)) ∧
      ∃ c, ∀ T : Finset (Fin t), T.Nonempty → χ (T.biUnion D) = c :=
  DisjointUnions.disjoint_unions t r n ht hr hn χ

theorem check_compare (t r : ℕ) (ht : 3 ≤ t) (hr : 2 ≤ r) :
    (fun y => 2 ^ y)^[2 * (t + r - 2)] 12 < (fun y => r ^ 3 ^ y)^[r * (t - 1)] 1 :=
  DisjointUnions.new_lt_taylor t r ht hr

/-- The star bound: the height does not depend on the number of colours. -/
theorem check_star (t r n : ℕ) (ht : 2 ≤ t) (hr : 2 ≤ r)
    (hn : (fun y => 2 ^ y)^[2 * (t - 2)] (6 * r * r.factorial) ≤ n)
    (χ : Finset (Fin n) → Fin r) :
    ∃ D : Fin t → Finset (Fin n), (∀ i, (D i).Nonempty) ∧
      (∀ i j, i ≠ j → Disjoint (D i) (D j)) ∧
      ∃ c, ∀ T : Finset (Fin t), T.Nonempty → χ (T.biUnion D) = c :=
  DUStar.disjoint_unions_stars t r n ht hr hn χ

theorem check_star_compare (t r : ℕ) (ht : 2 ≤ t) (hr : 2 ≤ r) :
    (fun y => 2 ^ y)^[2 * (t - 2)] (6 * r * r.factorial) <
      (fun y => r ^ 3 ^ y)^[r * (t - 1)] 1 :=
  DUStar.star_lt_taylor t r ht hr

/-- Monochromatic subspaces of `𝔽₂ⁿ`. -/
theorem check_subspace (t k n : ℕ) (ht : 2 ≤ t) (hk : 2 ≤ k)
    (hn : (fun y => 2 ^ y)^[2 * (t - 2)] (6 * k * k.factorial) ≤ n)
    (χ : (Fin n → ZMod 2) → Fin k) :
    ∃ W : Submodule (ZMod 2) (Fin n → ZMod 2), Module.finrank (ZMod 2) W = t ∧
      ∃ c, ∀ w ∈ W, w ≠ 0 → χ w = c :=
  DUStar.subspace t k n ht hk hn χ

#print axioms check_bound
#print axioms check_compare
#print axioms check_star
#print axioms check_star_compare
#print axioms check_subspace
#print axioms DisjointUnions.disjoint_unions
#print axioms DisjointUnions.disjoint_unions_tw
#print axioms DisjointUnions.new_lt_taylor
#print axioms DUStar.stars
