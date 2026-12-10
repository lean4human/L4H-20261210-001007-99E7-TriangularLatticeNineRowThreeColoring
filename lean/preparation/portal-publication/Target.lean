import Mathlib

/-- Lattice coordinates for the nine-row triangular patch. -/
abbrev TriangularLatticeNineRow.Point := {p : ℕ × ℕ // p.1 + p.2 ≤ 8}

/-- Place the patch in the Euclidean plane using a unit basis at sixty degrees. -/
noncomputable def TriangularLatticeNineRow.embed (p : TriangularLatticeNineRow.Point) :
    EuclideanSpace ℝ (Fin 2) :=
  WithLp.toLp 2 ![(p.val.1 : ℝ) + (p.val.2 : ℝ) / 2,
    Real.sqrt 3 * (p.val.2 : ℝ) / 2]

/-- Every assignment of three available colors yields a monochromatic equilateral triangle. -/
def wishpool_target_prop : Prop :=
  ∀ color : TriangularLatticeNineRow.Point → Fin 3,
    ∃ p q r : TriangularLatticeNineRow.Point,
      p ≠ q ∧ p ≠ r ∧ q ≠ r ∧
      color p = color q ∧ color p = color r ∧
      dist (TriangularLatticeNineRow.embed p) (TriangularLatticeNineRow.embed q) =
        dist (TriangularLatticeNineRow.embed p) (TriangularLatticeNineRow.embed r) ∧
      dist (TriangularLatticeNineRow.embed p) (TriangularLatticeNineRow.embed q) =
        dist (TriangularLatticeNineRow.embed q) (TriangularLatticeNineRow.embed r)
