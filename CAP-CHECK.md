# CAP-CHECK — Literature check: can GrowthBound_new close?

Date: 2026-12-02. Literature only. No math proved, no code touched.
Branch: cap-check, from main ae1772c. Toolchain 4.15.0.

## Cap verbatim (David's authored statement, RH/Core/Sockets.lean)

```lean
def GrowthBound_new (C : Real) : Prop :=
  ∀ᶠ t in Filter.atTop, Complex.abs (riemannZeta (1/2 + (t : ℂ) * Complex.I)) ≤ Real.exp (C * Real.log t / Real.log (Real.log t))
```

A2b uses it as the hypothesis `(hG : ∀ C : ℝ, GrowthBound_new C)`.
Closing the cap means proving that ∀ C hypothesis unconditionally.

### Quantifier check — the C ≤ 0 instances are false

As quantified over all real C, the hypothesis is unsatisfiable:

- C = 0: the cap reads |ζ(1/2+it)| ≤ exp(0) = 1 eventually. False.
  The second moment I₁(T) = ∫₀ᵀ |ζ(1/2+it)|² dt ~ T log T
  (Hardy–Littlewood [HL16]) forces max_{[0,T]} |ζ(1/2+it)| ≳ √(log T),
  so |ζ(1/2+it)| > 1 at arbitrarily large t.
- C < 0: exp(C·log t / log log t) → 0, so the cap forces
  |ζ(1/2+it)| → 0. False by the same moment bound.

Hence (∀ C : ℝ, GrowthBound_new C) can never hold, and the A2b
implication — a valid, proved, trio-only conditional — is vacuous as
it stands. The A2b proof applies the cap only at C = c₁/2 > 0, so the
defect is in the hypothesis's quantifier range, not in the proof.

For every fixed C > 0 the cap is NOT refuted: every known lower-bound
scale for max |ζ(1/2+it)| lies strictly below exp(C·log t/log log t) —
Littlewood's Ω-scale exp(c√(log t/log log t)), and the strongest known
unconditional large-values scale, Bondarenko–Seip's
exp(Θ(√(log T · log log log T))), are both o(C·log t/log log t) in the
exponent.

## Best proved bound (with citation)

For every ε > 0,

  |ζ(1/2 + it)| ≪_ε t^(13/84 + ε)      (t → ∞),

i.e. μ(1/2) ≤ 13/84 ≈ 0.15476. J. Bourgain, "Decoupling, exponential
sums and the Riemann zeta function", J. Amer. Math. Soc. 30 (2017),
no. 1, 205–224. This remains the best known subconvex bound for ζ(s)
on the critical line (corroborated in: "A survey of moment bounds for
ζ(s): from Heath Brown's work to the present", arXiv:2509.20335,
§1; P. Michel's subconvexity lecture notes, 2024: "The current best
record is 13/84 by Bourgain"). In exponent form: the best proved
bound is log|ζ(1/2+it)| ≤ (13/84 + ε)·log t eventually, up to the
implicit constant.

## Gap comparison

Proved exponent: (13/84 + ε)·log t — linear in log t.
Cap exponent (fixed C > 0): C·log t / log log t.

For every fixed C > 0, the ratio of the proved exponent to the cap
exponent is ((13/84)/C)·log log t → ∞. The best proved bound is
therefore WEAKER than the cap for every C > 0, by a full log log t
factor in the exponent. In μ-terms: the literature proves
μ(1/2) ≤ 13/84; any single instance of the cap with C > 0 would force
μ(1/2) = 0, with an explicit rate.

## Lindelöf relation

The cap (already at any single fixed C₀ > 0) implies the Lindelöf
hypothesis: given ε > 0, once log log t ≥ C₀/ε one has
C₀·log t/log log t ≤ ε·log t, hence |ζ(1/2+it)| ≤ exp(ε log t) = t^ε
eventually — Lindelöf with constant 1. The converse is not available:
Lindelöf bounds |ζ| ≤ C(ε)·t^ε with C(ε) uncontrolled as ε → 0,
while the cap is exactly the diagonal rate ε(t) = C/log log t with
constant 1. Decisively, even the Riemann Hypothesis — which implies
Lindelöf — is currently known to yield the cap's shape only for some
constant: on RH, Littlewood [Lit24] proved
|ζ(1/2+it)| ≪ exp(C·log t/log log t), and the best known constant is
C = (log 2)/2 (Chandee–Soundararajan [CS11]; both via the moment
survey above, §1). So no known implication gives GrowthBound_new C
for C ≤ (log 2)/2, even assuming RH. Relation: cap (∀ C > 0 form) is
strictly stronger than Lindelöf; the implication runs cap ⇒ Lindelöf
only.

## Collision check

Replace the cap by the best proved bound and ask whether the host's
ZeroRepulsion (an off-line zero forces |ζ(1/2+it)| ≥
exp(c₁·log t/log log t), c₁ > 0, at arbitrarily large t) still
collides. It does not: the repulsion scale log t/log log t is
o(log t), strictly below the proved upper scale (13/84)·log t, so
the proved upper bound and the repulsion lower bound are consistent
— no contradiction. The pair (best proved bound, ZeroRepulsion)
does not close anything; Route C's closing power rests entirely on
the cap hypothesis.

## Verdict

**(c) — the cap as stated is too strong; the pair needs
re-balancing.** As quantified (∀ C : ℝ), the hypothesis is partly
refuted (C ≤ 0, by the Hardy–Littlewood second moment), so it is
unsatisfiable and the A2b conditional is vacuous as it stands. The
specified weakening is the quantifier restriction

  (hG : ∀ C : ℝ, 0 < C → GrowthBound_new C),

under which the A2b proof goes through unchanged (it applies the cap
only at C = c₁/2 > 0). In that weakened form the cap's status is
**(b) open**: not refuted for any C > 0, strictly stronger than
Lindelöf (which it implies), not known even under RH for
C ≤ (log 2)/2, and separated from the best proved bound
(Bourgain 2017, t^(13/84+ε)) by a full log log t factor in the
exponent. The cap is not closed by any known theorem, and this check
makes no claim that it is.

## Sources

- J. Bourgain, Decoupling, exponential sums and the Riemann zeta
  function, J. Amer. Math. Soc. 30 (2017), no. 1, 205–224.
- A survey of moment bounds for ζ(s): from Heath Brown's work to
  the present, arXiv:2509.20335 (2025), §1 — for [Bou17], the
  Littlewood [Lit24] RH-conditional bound at the cap's scale, the
  Chandee–Soundararajan [CS11] constant C = (log 2)/2, and the
  Hardy–Littlewood [HL16] second moment I₁(T) ~ T log T.
- C. Hughes, Extreme values of Riemann zeta over (0,T), Bristol
  2016 (slides) — for the Bondarenko–Seip large-values scale and
  the Farmer–Gonek–Hughes maximal-order conjecture, both below the
  cap's scale for C > 0.
