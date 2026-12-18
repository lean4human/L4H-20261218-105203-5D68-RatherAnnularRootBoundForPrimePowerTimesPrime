import Mathlib

abbrev RatherAnnulusTarget.Vertex (R : Type*) [CommRing R] :=
  {x : R // x ≠ 0 ∧ ∃ y : R, y ≠ 0 ∧ x * y = 0}

def RatherAnnulusTarget.graph (R : Type*) [CommRing R] :
    SimpleGraph (RatherAnnulusTarget.Vertex R) where
  Adj u v := u ≠ v ∧ u.1 * v.1 = 0
  symm := ⟨by
    rintro u v ⟨hne, hmul⟩
    exact ⟨hne.symm, by simpa [mul_comm] using hmul⟩⟩
  loopless := ⟨by intro u h; exact h.1 rfl⟩

noncomputable def RatherAnnulusTarget.graphPolynomial (n : ℕ) [NeZero n] :
    Polynomial ℤ := by
  classical
  letI : Fintype (RatherAnnulusTarget.Vertex (ZMod n)) := Fintype.ofFinite _
  let subsets : Finset (Finset (RatherAnnulusTarget.Vertex (ZMod n))) := (Finset.univ : Finset (RatherAnnulusTarget.Vertex (ZMod n))).powerset.filter
    (fun (S : Finset (RatherAnnulusTarget.Vertex (ZMod n))) => (RatherAnnulusTarget.graph (ZMod n)).IsIndepSet (S : Set _))
  exact Finset.sum subsets (fun S => (Polynomial.X : Polynomial ℤ) ^ Finset.card S)

def wishpool_target_prop : Prop :=
  ∀ (p q h : ℕ) (hp : p.Prime) (hq : q.Prime),
    p < q → 3 ≤ h →
      letI : NeZero (p ^ h * q) :=
        ⟨Nat.mul_ne_zero (pow_ne_zero _ hp.ne_zero) hq.ne_zero⟩
      ∀ x : ℂ, x ≠ -1 →
        Polynomial.eval₂ (Int.castRingHom ℂ) x
          (RatherAnnulusTarget.graphPolynomial (p ^ h * q)) = 0 →
        (1 / 2 : ℝ) < ‖1 + x‖ ∧ ‖1 + x‖ < 2
