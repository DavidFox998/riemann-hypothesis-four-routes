# OPEN-DEBTS.md — Audit, 2026-12-01, main c18bae7 — No route closed unconditional.

Audit only. Every item below blocks "closed unconditional" for its route.
File + line are as of main c18bae7 (host: riemann-hypothesis-four-routes,
toolchain 4.15.0). Print status is from the lane gates: "trio" means the
proof of the (conditional or stand-in) statement depends only on
propext / Classical.choice / Quot.sound.

## Route A — 8 debts

- **D-A1 · Modularity_X0_143_OPEN** — `RH/RouteA/ArakelovRH/C02_Modularity.lean:42` — OPEN Prop socket (Class B): the Weil zero-counting bound for X₀(143), stated in-file as "OPEN. Not discharged here or anywhere in this package." Close it: prove the modularity zero-counting bound for the genuine S_weil. Status: definition only; consumed as a field of FullChainOpenDebt.
- **D-A2 · VojtaHeightBound_X0_143_OPEN** — `RH/RouteA/ArakelovRH/C04_HeightBound.lean:47` — OPEN Prop socket (Class B): Arakelov → height bound (Vojta/Faltings surface). Close it: prove the height bound. Status: definition only; FullChainOpenDebt field.
- **D-A3 · DiscriminantBound_X0_143_OPEN** — `RH/RouteA/ArakelovRH/C05_Discriminant.lean:52` — OPEN Prop socket (Class B): discriminant/Noether bound for the genuine Arakelov pairing. Close it: prove the bound for the genuine pairing (see D-A5). Status: definition only; FullChainOpenDebt field.
- **D-A4 · ArakelovPositivity_to_RH_Bridge** — `RH/RouteA/ArakelovRH/Master.lean:27` — Class C socket: the whole remaining implication ArakelovPositivity → RH, as one Prop. Close it: prove the bridge (the Bost–Connes/Langlands descent it names), or replace it with a proved route. Status: definition only; FullChainOpenDebt field `bridge` (C07_RHCombinator.lean), aliased as C07_ArakelovBridge_OPEN (C07_RHCombinator.lean:70).
- **D-A5 · Abbès–Ullmo stand-in** — `RH/RouteA/ArakelovRH/C01_Arakelov.lean:31` (`arakelovSelfIntersection X := 4·(g−1)/g` by definition) and `:41` (X₀ genus hard-coded: 13 if N = 143, else 1) — stand-in definition, not the Arakelov self-intersection. `abbes_ullmo_1996_1_2` (Scaffold/AbbesUllmo.lean:31) and `h2_weil_transfer_abbes_ullmo` (:44) are trio-only proofs about the stand-in; they are not Abbès–Ullmo 1996 Thm 1.2. Close it: define ⟨ω,ω⟩_Ar genuinely (arithmetic intersection theory) and prove the slope formula for it.
- **D-A6 · C07_FullChain_RH_conditional** — `RH/RouteA/ArakelovRH/C07_RHCombinator.lean:64` — conditional theorem (trio): premise is the whole `FullChainOpenDebt` record (`:41`; fields modularity `:46`, vojta `:48`, discriminant `:50`, bridge). The companion `C07_RH_of_Arakelov` (`:74`) is likewise conditional on the bridge (D-A4). Close it: discharge D-A1–D-A4; the combinator itself is proved.
- **D-A7 · KimSarnak_OPEN** — `RH/RouteA/ArakelovRH/C14_SpectralGap.lean:102` — OPEN Prop socket (Class B): ∀ squarefree N, λ₁(N) ≥ 975/4096 (Kim–Sarnak bound). Consumed by `lambda_1_pos_143` (`:120`, conditional on it) and `bc6_from_spectral_gap` (`:132`). Close it: prove the spectral-gap bound.
- **D-A8 · BC6SelbergTrace_OPEN** — `RH/RouteA/ArakelovRH/C14_SpectralGap.lean:110` — OPEN Prop socket (Class B): the Selberg-trace / Weil-bound transfer producing the S_weil bound. Consumed by `bc6_from_spectral_gap` (`:132`, conditional on D-A7 + D-A8 + pairing positivity). Close it: prove the trace-formula bound for the concrete S_weil.

## Route B — 3 debts

- **D-B1 · LanglandsTransfer** — `RH/RouteB/Langlands/Descent.lean:34` — Class B socket (definition): every ζ zero is a zero of L_fn (GL₂ functoriality for the newform f₁₄₃a1; absent from Mathlib). Premise of `grh_to_rh_descent` (`:71`). Close it: construct the L-function and prove the transfer.
- **D-B2 · OffCriticalZero_WeilViolation** — `RH/RouteB/Langlands/Descent.lean:42` — Class B socket (definition) **with drafting flag**: the first disjunct of its conclusion (`:45`) is ρ.re = 1/2 itself, partially restating the goal. Premise of `grh_from_weil_bound` (`:55`). Close it: prove the violation statement for the concrete S_weil — and restate it without the goal-restating disjunct as part of any honest discharge.
- **D-B3 · h_weil (Weil bound hypothesis)** — `RH/RouteB/Langlands/Descent.lean:59` — Class B hypothesis: `∀ T > 1, ‖S_weil T‖ ≤ C·T / log T`, taken as a premise of `grh_from_weil_bound` (trio as a conditional). Close it: prove the Weil bound for the concrete S_weil and C.

## Route C — 2 debts

- **D-C1 · GrowthBound** — `RH/Core/Sockets.lean:18` — Class C socket: `∃ C > 0, ∀ t ≥ 2, |ζ(1/2 + it)| ≤ C·(log t)²`. **False as stated** (Littlewood-lineage Ω-results); awaits David's replacement statement — do not discharge, do not repair in place. Close it: David authors a replacement statement, then prove that.
- **D-C2 · ZeroRepulsion** — `RH/Core/Sockets.lean:23` — Class B socket: Littlewood's theorem in conditional form (an off-line zero forces critical-line growth). True; discharge incomplete (the rh-growth-contradiction work tree is not in this host). Close it: prove it. The implication `riemannHypothesis_of_growth_and_repulsion` (RH/RouteC/growthbound.lean:47) and `RH_from_route_c` (`:63`) are proved (trio) — the route is exactly these two sockets.

## Route D — 1 debt

- **D-D1 · routeD_rh (conditional terminal)** — `RH/RouteD/Main.lean:27` — conditional theorem (trio): takes `GrowthBound` (D-C1) and `ZeroRepulsion` (D-C2) as premises, via `RH.RouteC.routeC_rh` (RH/RouteC/Main.lean:18). Close it: closes automatically when D-C1 and D-C2 close; no Route-D-native socket. Status notes (not debts): `eta_pair_sum_positive` (Main.lean:9) is unconditional (trio); `self_symmetry_active` (Main.lean:15) is trio-only since the REPAIR landing cleared all 40 native_decide; the Siegel eta file proves its real-zero statement unconditionally.

## Bridge / P5 — 4 debts

- **D-Br1 · K_143** — `RH/Bridge/C01_Arakelov.lean:114` — opaque constant (`opaque K_143 : ℝ`), legacy placeholder. A concrete route already exists in-file: `K_143_val` (`:98`, noncomputable def). Close it: eliminate the opaque and use the concrete value everywhere. Status: no lane terminal depends on it (Lane 4 disclosure).
- **D-Br2 · S_weil** — `RH/Bridge/C01_Arakelov.lean:131` — opaque function (`opaque S_weil : ℝ → ℝ`). Close it: define the Weil zero-sum concretely.
- **D-Br3 · L_143a1** — `RH/Bridge/C01_Arakelov.lean:135` — opaque function (`opaque L_143a1 : ℂ → ℂ`). `GRH_E_143a1` (`:141`) is a genuine GRH predicate over it, but contentless until L_143a1 is defined. Close it: define L(s, 143a1) concretely (the newform L-function).
- **D-Br4 · M7_LOCKED** — `RH/Bridge/Certificates.lean:42` — placeholder (`def M7_LOCKED : Prop := True`), cited by nothing. Close it: replace with the real M7 statement, or delete it. Out-of-host note (not counted): `P5_HeckeTransfer_14_OPEN` was never copied into this host (Lane 4: not in the build closure).

## Bost-Connes gate files — 2 debts

- **D-BC1 · C_S4_interval_certificate premise** — `RH/RouteA/BostConnes/Threshold.lean:38` (the certificate Prop) and `:42` (`C_S4_gt_two_sqrt_13`, conditional on it) — conditional theorem (trio as a conditional; Class B). The certificate is an explicit interval statement about C_S4's defining sum, so it is formalizable in principle. Close it: prove the interval certificate by interval arithmetic. Status notes (not debts): `C_S4_pos` (`:20`) and `C_S4_threshold_gap` (`:28`) are unconditional (trio).
- **D-BC2 · GateM1Certificate stub** — `RH/RouteA/BostConnes/GateM1Certificate.lean:14` — provenance stub, not a certificate: `external_bc6_bridge_recorded : Prop := True` (`:14`), `external_bc6_bridge_provenance` (`:16`) and `arakelov_18_atom_certificate : True` (`:19`) are both trivial. Close it: replace with a genuine M1 gate certificate, or formally retire the file (the real BC6 terminal in this host is Route A's `bc6_from_spectral_gap`, itself conditional — D-A7/D-A8). Status notes (not debts): Arithmetic.lean is clean — `s4_members_prime` and `gate1_arithmetic_complete` are unconditional (trio) since the Arithmetic depth repair; C06_ZetaControl.lean's theorems are unconditional.

## Totals

Total debts: **20** — Route A 8 · Route B 3 · Route C 2 · Route D 1 · Bridge/P5 4 · Bost-Connes 2.
No route is closed unconditional. Every route's proved core is trio-only;
what remains is exactly the sockets, stand-ins, placeholders, and premises
listed above.
