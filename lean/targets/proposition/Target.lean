import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open Polynomial

/-- The normalized root moment about a center, counting roots with multiplicity. -/
noncomputable def KhavinsonNonunivalenceRadius.rootMoment (F : ℂ[X]) (p : ℝ) (c : ℂ) : ℝ :=
  ((F.roots.map (fun z => ‖z - c‖ ^ p)).sum / F.natDegree) ^ (1 / p)

/-- The infimum of the normalized root moment over complex centers. -/
noncomputable def KhavinsonNonunivalenceRadius.sigma (F : ℂ[X]) (p : ℝ) : ℝ :=
  ⨅ c : ℂ, KhavinsonNonunivalenceRadius.rootMoment F p c

/-- Conjecture 4 of arXiv:1010.5167v2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ F : ℂ[X], F.natDegree = n → F.eval 0 = 0 →
    ∀ p : ℝ, 1 ≤ p → ∀ r : ℝ, KhavinsonNonunivalenceRadius.sigma F p * Real.sin (Real.pi / n) < r →
      ¬ Set.InjOn (fun z => F.eval z) (Metric.closedBall (0 : ℂ) r)
