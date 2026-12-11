import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (G : SimpleGraph (Fin n)) (p : Polynomial ℤ),
    G.Connected ∧
    (∀ q : ℕ, 0 < q →
      p.eval (q : ℤ) =
        (Nat.card {color : Fin n → Fin q //
          ∀ u v : Fin n, G.Adj u v → color u ≠ color v} : ℤ)) ∧
    Nonempty (Polynomial.Gal (p.map (algebraMap ℤ ℚ)) ≃* QuaternionGroup 2)
