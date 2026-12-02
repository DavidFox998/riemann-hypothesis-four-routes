/-
  Lane 1 — copy-only, definitions-only. Date: 2026-12-01.

  Source (designated canonical by David, 2026-12-01):
  riemann-hypothesis-four-routes, upstream/RouteC/lean/growthbound.lean,
  lines 11-19, at commit 501c0d019bf10312a34119392168478e8e6d4d30.

  Contents: GrowthBound and ZeroRepulsion, copied verbatim,
  character-for-character. No theorems. No proofs. No discharge.
-/
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

namespace RHRouteC

/-- Class C — false as stated. Awaits David’s replacement statement. Do not discharge, do not repair in place. -/
def GrowthBound : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, 2 ≤ t →
    Complex.abs (riemannZeta (1 / 2 + (t : ℂ) * Complex.I)) ≤ C * (Real.log t) ^ 2

/-- Class B — Littlewood’s theorem in conditional form (gated on an off-line zero). True, discharge incomplete. -/
def ZeroRepulsion : Prop :=
  (∃ ρ : ℂ, riemannZeta ρ = 0 ∧ ρ ≠ 1 ∧ (¬ ∃ n : ℕ, ρ = -2 * (n + 1)) ∧ ρ.re ≠ 1 / 2) →
    ∃ c₁ : ℝ, 0 < c₁ ∧ ∀ B : ℝ, ∃ t : ℝ, B ≤ t ∧
      Real.exp (c₁ * Real.log t / Real.log (Real.log t))
        ≤ Complex.abs (riemannZeta (1 / 2 + (t : ℂ) * Complex.I))

end RHRouteC
