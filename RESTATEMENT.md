# RESTATEMENT — Route C restated from the CAP-CHECK record

Date: 2026-12-02. Restatement gate only. No math proved, no code
touched. Record restated from: CAP-CHECK, merged on main at
68f5017e5189053fc9f19cccc35bdd824bf12586. Route pick: Route C first.

## 1. Route C's theorem, as it stands in the build

Plain language: IF the zeta function on the critical line is
eventually capped at the Littlewood scale exp(C·log t / log log t)
for every real constant C, AND IF any off-line zero would force
critical-line values at or above that same scale infinitely often
(the repulsion), THEN the Riemann Hypothesis holds. The implication
is proved, sorry-free, trio-only. Both hypotheses are open; one of
them, as quantified, can never hold (§2).

Exact Lean references (main @ 68f5017):

- `RHRouteC.GrowthBound_new (C : Real) : Prop` —
  RH/Core/Sockets.lean, line 28: eventually in t,
  |ζ(1/2 + it)| ≤ exp(C · log t / log log t). David's authored
  statement (July), carried verbatim with the gate-forced
  (t : ℝ) binder annotation.
- `RHRouteC.ZeroRepulsion : Prop` — RH/Core/Sockets.lean, line 32:
  if there exists a zero ρ of ζ with ρ ≠ 1, ρ not a trivial zero,
  and ρ.re ≠ 1/2, then there exists c₁ > 0 such that for every B
  there is t ≥ B with exp(c₁ · log t / log log t) ≤ |ζ(1/2 + it)|.
  Class B: Littlewood's theorem in conditional form; true,
  discharge incomplete (unproved in-tree).
- `RHRouteC.riemannHypothesis_of_growth_and_repulsion` —
  RH/RouteC/growthbound.lean, line 49:
  (hG : ∀ C : ℝ, GrowthBound_new C) (hR : ZeroRepulsion) →
  RiemannHypothesis. The proof applies hG only at C = c₁/2, where
  c₁ is ZeroRepulsion's constant.
- `RHRouteC.RouteC_Bridge` — RH/RouteC/growthbound.lean, line 79:
  (∀ C : ℝ, GrowthBound_new C) ∧ ZeroRepulsion;
  `RH_from_route_c` (line 81) closes RH from it.
- `RH.RouteC.GrowthBoundNew` — RH/RouteC/Main.lean: the abbrev
  ∀ C : ℝ, RHRouteC.GrowthBound_new C; `RH.RouteC.routeC_rh`
  restates the implication against the canonical
  RH.RiemannHypothesis.
- Route D's terminal `RH.RouteD.routeD_rh` takes the same pair
  (hG, hR) and is routeC_rh applied — it inherits this bundle
  exactly.

## 2. What CAP-CHECK says about the cap

Verdict (c): the cap as stated is too strong. As quantified over
all real C, its C ≤ 0 instances are false — at C = 0 the cap reads
|ζ| ≤ 1 eventually, refuted by the Hardy–Littlewood second moment
I₁(T) ~ T log T, which forces |ζ(1/2+it)| ≳ √(log T) at
arbitrarily large t; at C < 0 the cap forces |ζ| → 0. So the
hypothesis (∀ C : ℝ, GrowthBound_new C) is unsatisfiable, and the
implication of §1, though a valid proved conditional, is vacuous
as it stands. For every fixed C > 0 the cap is not refuted: the
best proved bound is Bourgain's |ζ(1/2+it)| ≪ t^(13/84+ε) (2017),
whose exponent (13/84)·log t exceeds the cap's C·log t/log log t
by a full log log t factor in the exponent; the cap at any single
C₀ > 0 would imply Lindelöf, the converse is unavailable, and
even under RH the cap's shape is known only for some constant
(best C = (log 2)/2, Chandee–Soundararajan). With the best proved
bound in place of the cap, ZeroRepulsion does not collide — the
route's closing power rests entirely on the cap hypothesis.
Full text: CAP-CHECK.md on main.

## 3. What would count as closing the cap

An unconditional proof of the cap hypothesis in a satisfiable
form — concretely, a proof of GrowthBound_new C for every
C > 0, discharging hG. Nothing weaker closes it: Bourgain-scale
bounds fall a log log t factor short in the exponent; Lindelöf
alone carries no rate and does not yield the cap; the known
consequences of RH yield the cap's shape only above
C = (log 2)/2. Closing the cap is one of Route C's two debts;
the other is the in-tree discharge of ZeroRepulsion (Class B,
true, unproved in-tree). Both discharged, Route C — and with it
Route D's inherited terminal — closes unconditionally. The
proved domination lemma exp_loglog_dominates_sq is not a debt;
it stands, and no longer carries the route.

## 4. What would count as re-balancing the pair

Re-balancing is a statement change, authored by David alone; this
file proposes, it does not enact. The repair CAP-CHECK specifies
is the quantifier restriction of the cap hypothesis from
∀ C : ℝ to ∀ C > 0, in the three places the ∀ C form sits:
the implication and RouteC_Bridge (RH/RouteC/growthbound.lean)
and the GrowthBoundNew abbrev (RH/RouteC/Main.lean); Route D
inherits through routeC_rh. Under that form the existing proof
goes through unchanged — it applies the cap only at c₁/2 > 0 —
and the hypothesis becomes satisfiable and open (status (b) in
CAP-CHECK's terms), instead of vacuous.

One discrepancy is flagged for David's ruling, not resolved
here: the route pick named the restated debt as
"∃ C > 0, GrowthBound_new C". That ∃ form does NOT feed the
existing proof: the proof needs a cap constant strictly below
ZeroRepulsion's c₁, and c₁ is produced by the repulsion after
any cap constant would already be fixed — no order between a
pre-fixed C₀ and c₁ is guaranteed. The ∀ C > 0 form is the one
the proof consumes. The PROPOSED statement in §5 therefore uses
∀ C > 0, per CAP-CHECK's specified weakening.

## 5. PROPOSED statement — PROPOSED / NOT IN BUILD

```lean
-- PROPOSED — restated Route C implication, quantifier repaired.
-- Not in any .lean file. David authors any statement that
-- enters the build.
theorem riemannHypothesis_of_growth_and_repulsion
    (hG : ∀ C : ℝ, 0 < C → GrowthBound_new C)
    (hR : ZeroRepulsion) :
    RiemannHypothesis
```

## 6. What stays open

- The cap's proof (∀ C > 0 form): open; §3 states what closes it.
- ZeroRepulsion's discharge in-tree: open (Class B).
- The re-balancing itself: proposed in §4–§5, not enacted; it
  enters the build only as a future landing on David's word.
- Route D remains exactly as conditional as Route C.
