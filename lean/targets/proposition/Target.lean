import Mathlib

open Matrix Complex Finset
open scoped BigOperators Matrix.Norms.Operator

/-- Integral adjacency eigenvalue support at a vertex. -/
def BlowUpMatchingAdjacencyTarget.IntegralSupport {m : ℕ} (g : SimpleGraph (Fin m))
    [DecidableRel g.Adj] (v : Fin m) : Prop :=
  ∀ (l : ℝ) (x : Fin m → ℂ), g.adjMatrix ℂ *ᵥ x = (l : ℂ) • x →
    x v ≠ 0 → ∃ z : ℤ, l = z

/-- The adjacency matrix after inserting the same perfect matching in every clone set. -/
noncomputable def BlowUpMatchingAdjacencyTarget.blowUpMatching {m : ℕ} (g : SimpleGraph (Fin m))
    [DecidableRel g.Adj] (n : ℕ) (ρ : Equiv.Perm (Fin n)) :
    Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ :=
  Matrix.kroneckerMap (· * ·) (g.adjMatrix ℂ) (Matrix.of fun _ _ => 1) +
    Matrix.kroneckerMap (· * ·) 1 (ρ.permMatrix ℂ)

/-- Adjacency perfect state transfer at time π/2 along the matching above v. -/
def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ) (g : SimpleGraph (Fin m)) [DecidableRel g.Adj]
    (v : Fin m) (ρ : Equiv.Perm (Fin n)),
    0 < n → 4 ∣ n →
    (∀ j : Fin n, ρ (ρ j) = j) → (∀ j : Fin n, ρ j ≠ j) →
    BlowUpMatchingAdjacencyTarget.IntegralSupport g v →
    ∀ j : Fin n,
      Complex.normSq ((NormedSpace.exp ((((Real.pi / 2 : ℝ) : ℂ) * I) •
        BlowUpMatchingAdjacencyTarget.blowUpMatching g n ρ)) (v, j) (v, ρ j)) = 1
