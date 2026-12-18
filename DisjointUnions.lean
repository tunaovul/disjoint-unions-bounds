import DisjointUnions.Main
import DisjointUnions.Compare

/-!
# A bound for the disjoint unions theorem

`tw h x` is a tower of `h` twos with `x` on top.

* `DisjointUnions.disjoint_unions`: for `t, r ≥ 1` and `n ≥ tw (2 * (t + r - 2)) 12`, every
  colouring `Finset (Fin n) → Fin r` has `t` pairwise disjoint nonempty sets all of whose nonempty
  unions have one colour.
* `DisjointUnions.new_lt_taylor`: for `t ≥ 3` and `r ≥ 2` the number `tw (2 * (t + r - 2)) 12` is
  smaller than the bound of A. D. Taylor, J. Combin. Theory Ser. A 30 (1981), Theorem 3.1.

The proof in words is in `PROOF_SHORT.md`.
-/
