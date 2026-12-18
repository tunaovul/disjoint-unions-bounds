import DisjointUnions

/-! The two results, restated with Mathlib notions only (the towers are written out as iterates),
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

#print axioms check_bound
#print axioms check_compare
#print axioms DisjointUnions.disjoint_unions
#print axioms DisjointUnions.disjoint_unions_tw
#print axioms DisjointUnions.new_lt_taylor
