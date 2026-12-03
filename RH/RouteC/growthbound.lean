import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import RH.Core.Sockets

namespace RHRouteC

open Filter

abbrev RiemannHypothesisStmt : Prop := _root_.RiemannHypothesis

-- GrowthBound_new / ZeroRepulsion are imported from RH.Core.Sockets
-- (wiring landing, 2026-12-01; GROWTHBOUND landing, 2026-12-02). The
-- definitions live in Core only. A2b rewire (2026-12-02): the
-- implication below is restated on the universal cap
-- (∀ C : ℝ, GrowthBound_new C); the old (log t)^2 GrowthBound is
-- deleted from Core, unreferenced.

theorem exp_loglog_dominates_sq (C c₁ : ℝ) (hC : 0 < C) (hc₁ : 0 < c₁) :
    ∀ᶠ t in atTop,
      C * (Real.log t) ^ 2 < Real.exp (c₁ * Real.log t / Real.log (Real.log t)) := by
  have hexp2 : Tendsto (fun v : ℝ => Real.exp v / v ^ 2) atTop atTop :=
    Real.tendsto_exp_div_pow_atTop 2
  have hsub : Tendsto (fun v : ℝ => c₁ * (Real.exp v / v ^ 2) + (-2)) atTop atTop :=
    tendsto_atTop_add_const_right atTop (-2 : ℝ) (hexp2.const_mul_atTop hc₁)
  have hmul : Tendsto (fun v : ℝ => v * (c₁ * (Real.exp v / v ^ 2) + (-2))) atTop atTop :=
    tendsto_id.atTop_mul_atTop hsub
  have hcore : Tendsto (fun v : ℝ => c₁ * Real.exp v / v - 2 * v) atTop atTop := by
    refine hmul.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with v hv
    have hv' : v ≠ 0 := ne_of_gt hv
    field_simp
    ring
  have hv_ineq : ∀ᶠ v in atTop, Real.log C + 2 * v < c₁ * Real.exp v / v := by
    filter_upwards [hcore.eventually_gt_atTop (Real.log C)] with v hv
    linarith
  have hloglog : Tendsto (fun t : ℝ => Real.log (Real.log t)) atTop atTop :=
    Real.tendsto_log_atTop.comp Real.tendsto_log_atTop
  have ht_ineq := hloglog.eventually hv_ineq
  filter_upwards [ht_ineq, Real.tendsto_log_atTop.eventually_gt_atTop (0 : ℝ)]
    with t htin htpos
  rw [Real.exp_log htpos] at htin
  have hCsq : C * (Real.log t) ^ 2
      = Real.exp (Real.log C + 2 * Real.log (Real.log t)) := by
    rw [Real.exp_add, Real.exp_log hC, two_mul, Real.exp_add, Real.exp_log htpos, ← pow_two]
  rw [hCsq, Real.exp_lt_exp]
  exact htin

theorem riemannHypothesis_of_growth_and_repulsion
    (hG : ∀ C : ℝ, 0 < C → GrowthBound_new C) (hR : ZeroRepulsion) :
    RiemannHypothesisStmt := by
  intro s hs htriv hs1
  by_contra hre
  obtain ⟨c₁, hc₁, hbig⟩ := hR ⟨s, hs, hs1, htriv, hre⟩
  have hcap : ∀ᶠ (t : ℝ) in atTop, Complex.abs (riemannZeta (1 / 2 + (t : ℂ) * Complex.I))
      ≤ Real.exp (c₁ / 2 * Real.log t / Real.log (Real.log t)) := hG (c₁ / 2) (half_pos hc₁)
  obtain ⟨Ta, hTa⟩ := eventually_atTop.mp hcap
  obtain ⟨t, hBt, hge⟩ := hbig (max Ta (Real.exp (Real.exp 1)))
  have hTat : Ta ≤ t := le_trans (le_max_left _ _) hBt
  have h3 : Real.exp (Real.exp 1) ≤ t := le_trans (le_max_right _ _) hBt
  have hub' := hTa t hTat
  have hlogt : (1 : ℝ) < Real.log t := by
    have h2 : Real.exp 1 ≤ Real.log t := by
      have h1 : Real.log (Real.exp (Real.exp 1)) = Real.exp 1 := Real.log_exp _
      rw [← h1]
      exact Real.log_le_log (Real.exp_pos _) h3
    exact lt_of_lt_of_le (Real.one_lt_exp_iff.mpr zero_lt_one) h2
  have hll : (0 : ℝ) < Real.log (Real.log t) := Real.log_pos hlogt
  have hlt : c₁ / 2 * Real.log t / Real.log (Real.log t)
      < c₁ * Real.log t / Real.log (Real.log t) :=
    (div_lt_div_iff_of_pos_right hll).mpr
      (mul_lt_mul_of_pos_right (by linarith : c₁ / 2 < c₁)
        (by linarith : (0 : ℝ) < Real.log t))
  have hexp : Real.exp (c₁ / 2 * Real.log t / Real.log (Real.log t))
      < Real.exp (c₁ * Real.log t / Real.log (Real.log t)) :=
    Real.exp_lt_exp.mpr hlt
  exact absurd (lt_of_le_of_lt (le_trans hge hub') hexp) (lt_irrefl _)

def RouteC_Bridge : Prop := (∀ C : ℝ, 0 < C → GrowthBound_new C) ∧ ZeroRepulsion

theorem RH_from_route_c (h : RouteC_Bridge) : RiemannHypothesisStmt :=
  riemannHypothesis_of_growth_and_repulsion h.1 h.2

end RHRouteC
