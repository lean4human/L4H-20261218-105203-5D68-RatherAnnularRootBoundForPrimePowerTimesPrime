-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Combinatorics.Graph.ZeroDivisor.RatherAnnulus

open D5.S3.Combinatorics.Graph.ZeroDivisor
open D5.S3.StatisticalMechanics.HardCore.IndependentPartitionDeletion

private theorem ratherGraphEval_eq (p q h : ℕ) [NeZero (p ^ h * q)] (x : ℂ) :
    Polynomial.eval₂ (Int.castRingHom ℂ) x
      (RatherAnnulusTarget.graphPolynomial (p ^ h * q)) =
    RatherAnnulus.graphEval p q h x := by
  classical
  have hGraph : RatherAnnulusTarget.graph (ZMod (p ^ h * q)) =
      Support.graph (ZMod (p ^ h * q)) := rfl
  simp only [RatherAnnulusTarget.graphPolynomial, hGraph, RatherAnnulus.graphEval,
    independencePolynomial, partition, configurations, Finset.prod_const]

theorem wishpool_solution : wishpool_target_prop := by
  intro p q h hp hq hpq hh x hx hroot
  letI : NeZero (p ^ h * q) :=
    ⟨Nat.mul_ne_zero (pow_ne_zero _ hp.ne_zero) hq.ne_zero⟩
  exact RatherAnnulus.independence_roots_annulus p q h hp hq hpq hh x hx
    ((ratherGraphEval_eq p q h x).symm.trans hroot)
