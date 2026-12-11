import Mathlib

def wishpool_target_prop : Prop :=
  ∃ tests : (m : ℕ) →
      List (List (Bool × MvPolynomial (Finset (Fin m) × Fin (m + 2)) ℚ)),
    ∀ (m : ℕ) (a : Finset (Fin m) × Fin (m + 2) → ℝ),
      (∃ clause ∈ tests m, ∀ test ∈ clause,
        let value := MvPolynomial.eval₂ (algebraMap ℚ ℝ) a test.2
        if test.1 = true then 0 < value else 0 ≤ value) ↔
      (let weight : Finset (Fin m) → Polynomial ℝ := fun s =>
          Finset.univ.sum fun k : Fin (m + 2) =>
            Polynomial.monomial k.val (a (s, k))
        (m = 0 → weight ∅ = Polynomial.X) ∧
          ∀ r : Fin (m + 1) → Fin (m + 1) → Bool,
            let image := Finset.univ.sum fun σ : Equiv.Perm (Fin (m + 1)) =>
              weight (Finset.univ.filter fun j : Fin m =>
                r (σ j.castSucc) (σ j.succ) = true)
            image = 0 ∨ ((∀ k : ℕ, 0 ≤ image.coeff k) ∧ image.Splits))
