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

/-- Replacement socket — statement authored by David J Fox (July work:
    upstream/RouteC/lean/Ingham/ZeroRepulsion.lean, line 59), inserted
    verbatim 2026-12-02 under FIRE GROWTHBOUND, with one gate-forced
    binder annotation (t : ℝ) — amendment A1, approved by David
    2026-12-02; every other character as authored. Statement-only: no proof
    supplied or claimed; the socket is open. Supersedes the (log t)^2
    GrowthBound, false by Littlewood 1924 Ω-results (see OPEN-DEBTS D-C1). -/
def GrowthBound_new (C : Real) : Prop :=
  ∀ᶠ (t : ℝ) in Filter.atTop, Complex.abs (riemannZeta (1/2 + (t : ℂ) * Complex.I)) ≤ Real.exp (C * Real.log t / Real.log (Real.log t))

/-- QUARANTINED in-file (amendment A2a, approved by David 2026-12-02) — the
    original (log t)^2 GrowthBound, Class C, FALSE as stated (Littlewood
    1924 Ω-results; OPEN-DEBTS D-C1). Retained only so existing references
    (RH.RouteC abbrev, the Route C implication, Route D's hypothesis)
    still elaborate. It is NOT the route's socket — the socket is
    GrowthBound_new above. Removal awaits the A2b rewire landing
    (separate fire). Do not discharge, do not repair in place. -/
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
