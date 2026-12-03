# PROVENANCE — RH unified repo (host: riemann-hypothesis-four-routes)

Every file in the host carries one line here: origin repo + commit hash +
what it is + gate status. No file exists in the host without a provenance line.

## Lane 1 — Core socket definitions (2026-12-01, copy-only)

- `RHRouteC.GrowthBound` — source repo riemann-hypothesis-four-routes, source file `upstream/RouteC/lean/growthbound.lean` lines 11–13, source commit `501c0d019bf10312a34119392168478e8e6d4d30` — landed at `RH/Core/Sockets.lean`, Lane 1, copy verbatim, 2026-12-01 — gate status: definition only, Class C socket (false as stated; awaits David's replacement statement).
- `RHRouteC.ZeroRepulsion` — source repo riemann-hypothesis-four-routes, source file `upstream/RouteC/lean/growthbound.lean` lines 15–19, source commit `501c0d019bf10312a34119392168478e8e6d4d30` — landed at `RH/Core/Sockets.lean`, Lane 1, copy verbatim, 2026-12-01 — gate status: definition only, Class B socket (Littlewood conditional form; discharge incomplete).

Notes:
- The P5 copy of both definitions (`upstream/P5/Towers/RH/GrowthContradiction.lean` lines 85–103) is character-identical to the designated canonical text, but was not the source of the copy.
- The scaffold copy (`upstream/Core/ArakelovRH/Scaffold/GrowthContradiction.lean` lines 35–48) is non-canonical, was not copied, and stays frozen: it differs in characters (GrowthBound `1/2` spacing; ZeroRepulsion conjunct order, coercion spelling, line breaks) and is not in the build closure of any lib in the host lakefile.

## Lane 2 — Route C copy-in (2026-12-01, copy-only)

- `growthbound.lean` (Route C combinator + domination brick) — source repo riemann-hypothesis-four-routes, source file `upstream/RouteC/lean/growthbound.lean` lines 1–70 (sockets 11–19; `exp_loglog_dominates_sq` 21–49; `riemannHypothesis_of_growth_and_repulsion` 51–63), source commit `1b047507713c7300979a5369001f4d3319b316ef` — landed at `RH/RouteC/growthbound.lean`, Lane 2, copy verbatim (sha256 `c0a76e71fc3604bda9553400016f05acc7864532cfa09397394dae6c64b50586`, byte-identical), 2026-12-01 — gate status: trio-only conditional combinator (sockets GrowthBound Class C / ZeroRepulsion Class B, stated in-file) + trio-only unconditional domination brick.

Notes:
- Route C is not yet rewired to the Core sockets (`RH/Core/Sockets.lean`): the copied file keeps its own in-file socket definitions and imports, exactly as copied. Wiring is a separate lane.
- `RH/RouteC/Main.lean` (the adapted layer: `RH.RouteC.routeC_rh` via the canonical predicate) already lived in the lane directory before Lane 2; it was not a copy target of this lane and is unchanged.

## Lane 3 — Route D copy-in (2026-12-01, copy-only; repair is a separate landing)

- `SiegelZeroFreeElementary.lean` (eta pair-sum positivity) — source repo riemann-hypothesis-four-routes, source file `upstream/RouteD/Siegel/SiegelZeroFreeElementary.lean` lines 1–115, source commit `7ab710307f1f5a525be3619197de2ba43cc08fd6` — landed at `RH/RouteD/SiegelZeroFreeElementary.lean`, Lane 3, copy verbatim (byte-identical), 2026-12-01 — gate status: trio-only, citable (`SiegelElementary.eta_pos`).
- `SelfSymmetry/Core.lean` (self-symmetry certificate) — source file `upstream/RouteD/SelfSymmetry/Core.lean` lines 1–39, source commit `7ab710307f1f5a525be3619197de2ba43cc08fd6` — landed at `Quarantine/SelfSymmetry/Core.lean`, Lane 3, copy verbatim (byte-identical), 2026-12-01 — gate status: **QUARANTINE** — Class A; its component theorems are proved by `native_decide` and `self_symmetry_clean` depends on `Lean.ofReduceBool`. Leaves Quarantine only after the Class A repair (native_decide → kernel decide, separate landing) and a trio-only re-print.
- `Family/Brothers1419.lean` lines 1–66, `Family/BrothersAnalysis.lean` lines 1–60, `Family/GapHamming.lean` lines 1–51 — source files under `upstream/RouteD/Family/`, source commit `7ab710307f1f5a525be3619197de2ba43cc08fd6` — landed at `Quarantine/Family/`, Lane 3, copy verbatim (byte-identical), 2026-12-01 — gate status: **QUARANTINE** — dependency closure of `SelfSymmetry/Core.lean` (it imports exactly these three); same Class A native_decide taint, same repair landing.

Notes:
- Route D is not yet rewired: `RH/RouteD/Main.lean` (pre-existing in the lane, unchanged) still imports the upstream copies. Wiring is a separate lane.
- The repair of the quarantined self-symmetry set is NOT part of this lane; this lane is copy-only.

## Repair — self-symmetry Class A (2026-12-01, on branch repair-self-symmetry; source commit `c5f7af4ade2c07bdfa13fb02a42983bc19ce6809`)

The four quarantined files below were repaired in place in Quarantine: every `native_decide` replaced by a kernel `decide` or an explicit finite proof; no theorem statement changed (verified: all 59 original declaration statements identical before/after). Files remain in Quarantine — moving out is a separate sign-off.

- `Quarantine/Family/Brothers1419.lean` — Repair, native_decide -> decide / explicit proof, 2026-12-01, source commit `c5f7af4ade2c07bdfa13fb02a42983bc19ce6809`. 12 native_decide cleared. Added kernel-reducible apparatus: `popcountF` (structural-recursion popcount), bridge `bits_count_eq_popcountF` + `popcount_eq` (`Nat.bits` is `Nat.binaryRec` and does not kernel-reduce, so popcount statements are proved through the bridge, then `decide`). Re-print: `Eutheos.all_brothers_popcount_6` and `Eutheos.certified_brothers_clean` trio-only.
- `Quarantine/Family/BrothersAnalysis.lean` — Repair, native_decide -> decide / explicit proof, 2026-12-01, source commit `c5f7af4ade2c07bdfa13fb02a42983bc19ce6809`. 10 native_decide cleared; popcount via the Brothers1419 bridge; `prime_brothers_prime` by explicit `norm_num` primality proofs (the `Nat.Prime` decidability instance has no kernel-checkable depth window). Re-print: `brothers_all_popcount_6` trio-only, `brothers_analysis_clean` no axioms.
- `Quarantine/Family/GapHamming.lean` — Repair, native_decide -> decide / explicit proof, 2026-12-01, source commit `c5f7af4ade2c07bdfa13fb02a42983bc19ce6809`. 4 native_decide cleared. Added `min_gapF` (insertion-sort surrogate; `List.mergeSort` does not kernel-reduce) with bridge `min_gap_eq` via `List.mergeSort_eq_insertionSort`, and `hammingF` / `min_hammingF` with `pair_check` (a `decide`-checked `List.decidableBAll` statement) plus `foldl_min_ge`, since the 1225-step `Nat.min` fold is not kernel-checkable by `decide`. Re-print: gap theorems `[propext, Quot.sound]`, `hamming_ge_2` trio-only.
- `Quarantine/SelfSymmetry/Core.lean` — Repair, native_decide -> decide / explicit proof, 2026-12-01, source commit `c5f7af4ade2c07bdfa13fb02a42983bc19ce6809`. 14 native_decide cleared; `self_symmetry_clean` is now assembled from the repaired `core_*` theorems. Re-print: **`SelfSymmetry.self_symmetry_clean` → [propext, Classical.choice, Quot.sound]** — trio-only, `Lean.ofReduceBool` gone. `RH.RouteD.self_symmetry_active`, printed from the unchanged `RH/RouteD/Main.lean` elaborated against this repaired chain, is likewise trio-only; the as-built library still imports the upstream copies until the move-out / wiring landings.

## Wiring — Core sockets + self-symmetry move-out (2026-12-01, on branch wiring-core-sockets; source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`)

- `RH/RouteC/growthbound.lean` — Wired to Core, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`: the in-file `GrowthBound` / `ZeroRepulsion` definitions were deleted and replaced by `import RH.Core.Sockets`. No theorem statement or proof in the file changed.
- Duplicate check for Route D / Bridge / P5: no `GrowthBound` / `ZeroRepulsion` definitions existed in `RH/RouteD/`, `RH/Bridge/`, or `RH/P5/` — nothing to delete there.
- `Quarantine/Family/Brothers1419.lean` → `RH/RouteD/Family/Brothers1419.lean` — Moved out of Quarantine, REPAIR trio-only, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`. Content unchanged (no import edit needed).
- `Quarantine/Family/BrothersAnalysis.lean` → `RH/RouteD/Family/BrothersAnalysis.lean` — Moved out of Quarantine, REPAIR trio-only, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`. Only change: import path `Family.Brothers1419` → `RH.RouteD.Family.Brothers1419`.
- `Quarantine/Family/GapHamming.lean` → `RH/RouteD/Family/GapHamming.lean` — Moved out of Quarantine, REPAIR trio-only, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`. Only change: import path as above.
- `Quarantine/SelfSymmetry/Core.lean` → `RH/RouteD/SelfSymmetry/Core.lean` — Moved out of Quarantine, REPAIR trio-only, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`. Only change: the three `Family.*` import paths → `RH.RouteD.Family.*`. The Quarantine copies are deleted; no second copy remains in the lanes.
- `RH/RouteD/Main.lean` — Imports rewired, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`: `Siegel.SiegelZeroFreeElementary` → `RH.RouteD.SiegelZeroFreeElementary` (the Lane 3 lane copy) and `SelfSymmetry.Core` → `RH.RouteD.SelfSymmetry.Core` (the moved repaired chain). No statement or proof changed.
- `RH/Core.lean` — One import line added, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`: `import RH.Core.Sockets`. Found by this landing's gate: the aggregator never imported the Lane 1 sockets module, so `RH.Core.Sockets` had no olean in the build and the rewired Route C file could not resolve its Core import (Lane 1's standalone elaboration had masked the gap). With this line the Core sockets are in the build graph.
- `RH/RouteC/Main.lean` — One import line changed, 2026-12-01, source commit `2bd31f2fb280a4d1b8c58d6edc95ea0541e600a8`: `import growthbound` → `import RH.RouteC.growthbound` (the Lane 2 lane copy, rewired to Core in this landing). Forced by this landing's gate: with the Core sockets in the build graph, `RH.RouteC.Main` could no longer import the upstream `growthbound` module — the environment already contained `RHRouteC.GrowthBound` / `RHRouteC.ZeroRepulsion` from `RH.Core.Sockets`, and the upstream module's duplicate definitions were rejected. Main's abbrevs and theorems now resolve to the lane copy and, through it, to the Core socket definitions. No statement or proof changed.

Notes:
- After this wiring, within the `RH/` lane tree `GrowthBound` and `ZeroRepulsion` are defined only in `RH/Core/Sockets.lean`. The frozen `upstream/` provenance copies still carry the original texts — they are the archived sources the lanes were copied from, not part of the unified lanes.
- Upstream imports remaining in built lanes after this landing, named plainly: `RH/P5/Interface.lean` still imports `Towers.RH.Formalized.Certificates` from P5Source (the Bridge lane copies in `RH/Bridge/` are not yet what Interface builds against). The RouteCSource / RouteDSource / P5Source libraries still compile the frozen `upstream/` copies as source libraries — that is the provenance record the lanes were copied from. Rewiring Interface is a further landing if called.

## Lane 5 — Route B copy-in (2026-12-01, on branch lane-5-route-b; source commit `8fba52b1c5b0585988b6c8d4e4ab61fdb5eaf339`)

- `RH/RouteB/Langlands/Descent.lean` — copied verbatim from `upstream/RouteB/lean/Langlands/Descent.lean` lines 1–79 (sha256 `2e59304fc8fd307b510d56e855466528ef6c73c89da8ba01374881eed44cdeab`), Lane 5 copy-in, 2026-12-01, source commit `8fba52b1c5b0585988b6c8d4e4ab61fdb5eaf339`. This file is the entire build closure of the RouteBSource library (root `Langlands.Descent`; it imports Mathlib only). The other ~40 files under `upstream/RouteB/lean/` (Closure/, KimSarnak/, GRH/, Foundations/, Selberg/, SubClosure/) are not in the build closure and were not copied.
  Contents, with audit class labels verbatim: the proved combinators `grh_from_weil_bound`, `grh_to_rh_descent`, and the brick `rpow_half_lt_rpow_beta` (all trio-only, re-printed at this lane's gate); the sockets `LanglandsTransfer` (Class B — GL₂ functoriality for X₀(143), absent from Mathlib), the Weil bound hypothesis `h_weil` of `grh_from_weil_bound` (Class B), and `OffCriticalZero_WeilViolation` (Class B, **with drafting flag**: its conclusion is a disjunction whose first disjunct is `ρ.re = 1 / 2` itself, partially restating the goal). `GRH_for_L` is the lane's goal predicate for the L-function. Not rewired to Core in this lane — copy-in only, as fired.

## P5 rewire — Interface to Bridge copies (2026-12-01, on branch p5-rewire; source commit `d1bea863203d0afb244fc38dbd6b2614bb92630f`)

- `RH/P5/Interface.lean` — Rewired, 2026-12-01, source commit `d1bea863203d0afb244fc38dbd6b2614bb92630f`: `import Towers.RH.Formalized.Certificates` → `import RH.Bridge.Certificates` (the Lane 4 copy). One import line; no statement, proof, or qualified name changed (the copy is byte-identical, same `TheoremaAureum` namespaces).
- Amendments to this landing, both approved by David's word 2026-12-01 after the gate found the blocker: the chambered rewire could not build because no lakefile library covered the `RH.Bridge.*` modules (a lib builds only modules under its root's name-prefix; Lane 4's copies had been verified by standalone elaboration, which masked the gap, as in Lane 1). (1) `lakefile.lean` gained one block — `lean_lib RHBridge where roots := #[`RH.Bridge.Certificates, `RH.Bridge.C01_Arakelov]`; no toolchain, Mathlib pin, or existing lib changed. (2) `RH/Bridge/Certificates.lean` line 2: `import Towers.RH.Chain.C01_Arakelov` → `import RH.Bridge.C01_Arakelov` — one import line in the Lane 4 copy (its C01 target imports Mathlib only). After these amendments: **no built lane imports any upstream module** — the upstream-import grep across `RH/` returns zero.

## Lane 6 — Route A port-in from arakelov-positivity-rh-core (2026-12-01, on branch lane-6-route-a; source commit `ae0a731ba9b8b73f5f6605c3d76c75c2e4825152`)

Origin for all 12 files below: repo `arakelov-positivity-rh-core`, branch `cursor-verify-core`, commit `448972471966e9aa2f0fbf2aa20fd7226b5b9d81`, source toolchain Lean/Mathlib v4.12.0. Ported onto the host's v4.15.0 with **zero edits** — every file is byte-identical to its source (sha256-verified). The 12 files are the complete import closure of the audited citable set; the other three Route A repos were not touched and stay frozen as archaeology.

- `RH/RouteA/C01_Arakelov.lean` — copied verbatim from `ArakelovRH/C01_Arakelov.lean`, Lane 6 port-in, 2026-12-01.
- `RH/RouteA/C02_Modularity.lean` — copied verbatim from `ArakelovRH/C02_Modularity.lean`, Lane 6 port-in, 2026-12-01. Carries the Modularity open surface (one of the four `FullChainOpenDebt` fields).
- `RH/RouteA/C03_Positivity.lean` — copied verbatim from `ArakelovRH/C03_Positivity.lean`, Lane 6 port-in, 2026-12-01. On v4.15.0 it compiles with two warnings only (`div_le_div_iff` deprecated in favour of `div_le_div_iff₀`; one unused-variable linter note) — warnings, not errors; not edited in a copy landing.
- `RH/RouteA/C04_HeightBound.lean` — copied verbatim from `ArakelovRH/C04_HeightBound.lean`, Lane 6 port-in, 2026-12-01.
- `RH/RouteA/C05_Discriminant.lean` — copied verbatim from `ArakelovRH/C05_Discriminant.lean`, Lane 6 port-in, 2026-12-01. Carries the Discriminant open surface.
- `RH/RouteA/C06_BostConnes.lean` — copied verbatim from `ArakelovRH/C06_BostConnes.lean`, Lane 6 port-in, 2026-12-01.
- `RH/RouteA/C07_RHCombinator.lean` — copied verbatim from `ArakelovRH/C07_RHCombinator.lean`, Lane 6 port-in, 2026-12-01. Defines `FullChainOpenDebt` (the structure collecting the four open surfaces: Modularity, Vojta, Discriminant, bridge) and the terminals `C07_FullChain_RH_conditional` (conditional on a fully-closed debt record) and `C07_RH_of_Arakelov` — both trio-only on v4.15.0, re-printed at this lane's gate.
- `RH/RouteA/C08_Positivity.lean` — copied verbatim from `ArakelovRH/C08_Positivity.lean`, Lane 6 port-in, 2026-12-01.
- `RH/RouteA/C11_ArakelovPairing.lean` — copied verbatim from `ArakelovRH/C11_ArakelovPairing.lean`, Lane 6 port-in, 2026-12-01. Terminal `arakelovPairing_X0_143_pos` trio-only.
- `RH/RouteA/C14_SpectralGap.lean` — copied verbatim from `ArakelovRH/C14_SpectralGap.lean`, Lane 6 port-in, 2026-12-01. Terminal `bc6_from_spectral_gap` trio-only.
- `RH/RouteA/Master.lean` — copied verbatim from `ArakelovRH/Master.lean`, Lane 6 port-in, 2026-12-01. Defines the bridge socket `ArakelovPositivity_to_RH_Bridge : Prop := ArakelovPositivity (X₀ 143) → RiemannHypothesis` — **Class C as stated**: the socket is the whole remaining implication, recorded as such.
- `RH/RouteA/Scaffold/AbbesUllmo.lean` — copied verbatim from `ArakelovRH/Scaffold/AbbesUllmo.lean`, Lane 6 port-in, 2026-12-01. **Stand-in labeling (audit, verbatim substance):** `abbes_ullmo_1996_1_2` and `h2_weil_transfer_abbes_ullmo` are trio-only and honestly proved, but the file's ω² is the slope-formula stand-in ω² := 4(g−1)/g with a hard-coded genus table (`X₀ N` genus = `if N = 143 then 13 else 1`), disclosed in the source's own comments; genuine Arakelov ω² is absent from Mathlib. Citable only under that true description — never as Abbès–Ullmo 1996 Thm 1.2.

Port verification: the 12 files keep their `ArakelovRH.*` module names and imports verbatim. On v4.15.0 they were chain-compiled in dependency order (each file to an olean against the host's Mathlib) with zero errors, and all six cited terminals printed trio-only from those oleans. The lane is not yet wired into a host library — module renaming / lib coverage is a separate wiring landing if called.

## Lane 7 — Strays: Lindelof pointer (quarantined in its own repo) + bost-connes gate files (2026-12-01, on branch lane-7-strays; source commit `5a760c8db638774de5eed2c7f9550ff155913447`)

### Part A — Lindelof: quarantined in its own repo (pointer only, NOT copied)

Lindelof quarantined in its own repo: `lindelof-hypothesis-143` @ `570770564499be0771dff990ac98709ceab4aec5`. NOT copied into host. Citable by nothing. Two axioms quantify over all zeros including trivial zeros, `S4_implies_RH_closed` consequent false as stated (its consequent `∀ ρ, riemannZeta ρ = 0 → ρ.re = 1/2` ranges over the trivial zeros too), and the headline `Lindelof_from_S4_X0_143` is assembled from the two axioms and carries no content. Quarantine is by separation: Lindelof stays in its own repo, and this host points at it without containing it.

Amendment note (David's word, 2026-12-01): Lane 7 as first executed copied the repo's 20 files into `Quarantine/lindelof-hypothesis-143/` (commit `47d25c2ae9d674875a31a82df92c264cc105dce7`). David rejected that form before signing — quarantine by separation, not by copy — and the copy was backed out in full on this branch before any merge. No Lindelof file is in this host.

### Part B — bost-connes gate files (Gates M1–M3)

Origin: repo `bost-connes`, branch `main`, commit `e9efbf6ac2b07417e88c7d684234136cf5f6f07f`, source toolchain v4.12.0. Gate files are the four M1–M3 files per the source README's own architecture — the subset that imports Mathlib only. The M4–M8 files (`C07_P5Barrier`, `C08_HeckeTransfer`, `C09_KMSCritical`, `C10_S4Minimal`, `C11_BarrierBypass`) are not gate files and were not copied; neither were `Seal/` (never touched) or the root PDF. All four copies are byte-identical (sha256-verified) and were placed together in `RH/RouteA/` — the unit stays together; Route A's lane already carries the sibling `C06_BostConnes.lean` gate file and Route A is the stated consumer of M3-as-height (Route B's descent also draws on M1–M2; recorded here, the unit was not split).

- `RH/RouteA/Arithmetic.lean` — Gate file (M1 arithmetic base: 143 = 11·13, index, genus, S₄ facts), copied verbatim from `Src/BostConnes/Arithmetic.lean` (sha256 `fb98d66420704b4969be9b7373fac16e1923b510d0505330f044bedf10c3a0de`), Lane 7, 2026-12-01, source commit `e9efbf6ac2b07417e88c7d684234136cf5f6f07f`. Elaboration note: on v4.15.0 the file compiles fully with `maxRecDepth 8192`; under the default 512 the `s4_members_prime` kernel `decide` (Nat.Prime over S₄, worst case 191) exceeds recursion depth. An option-depth artifact, not a proof failure — copied verbatim regardless; raising the option in-file is a repair-landing change, not a copy-landing one. Terminals trio-only, including `gate1_arithmetic_complete` and `s4_members_prime`.
- `RH/RouteA/Threshold.lean` — Gate file (M3 threshold), copied verbatim from `Src/BostConnes/Threshold.lean` (sha256 `748fe0def64fe404881b402dd4381f58a42c328ef0c87d09380d6f1dda2c4bda`), Lane 7, 2026-12-01, source commit `e9efbf6ac2b07417e88c7d684234136cf5f6f07f`. True contents, as the file states on its face: `C_S4_pos` and `C_S4_threshold_gap` are proved unconditionally; `C_S4_gt_two_sqrt_13` is proved **conditional on the explicit premise** `C_S4_interval_certificate` (the decimal enclosure, a `Prop` definition used as a hypothesis — not an axiom, not proved in the file). All trio-only. The source README's names `C_S4_bounds_CLOSED` / `C_S4_gt_two_sqrt_13_CLOSED` do not exist in the file; the record here follows the file, not the README.
- `RH/RouteA/C06_ZetaControl.lean` — Gate file (M3 support: ζ control / excess), copied verbatim from `Src/BostConnes/C06_ZetaControl.lean` (sha256 `1230d3d1ef39f1a7be73b08b1d69eecb7ecc50dafdb7eaec28534e852ce7d6cb`), Lane 7, 2026-12-01, source commit `e9efbf6ac2b07417e88c7d684234136cf5f6f07f`. Terminals `bost_connes_threshold`, `bost_connes_excess`, `genus_sq_lt_c0_sq` trio-only.
- `RH/RouteA/GateM1Certificate.lean` — Gate file by position (the M1 certificate slot), copied verbatim from `Src/BostConnes/GateM1Certificate.lean` (sha256 `9bd140dee9ebccb7c0596bc14f03ee020d7ee635977a086d081ad31e24eda192`), Lane 7, 2026-12-01, source commit `e9efbf6ac2b07417e88c7d684234136cf5f6f07f`. **Recorded as what it is:** a provenance record, per its own header — it does not import the BC6 bridge and proves no gate; its two theorems (`external_bc6_bridge_provenance`, `arakelov_18_atom_certificate`) are `True`-typed and print no axioms. The source README's `gate_m1m3_closed` / `GatesM1M3Certificate.lean` do not exist in the repo. The BC6 terminal itself is `bc6_from_spectral_gap` in Route A (Lane 6), not this file.

### Not copied

Paper shells stay out, per the plan: `Ezekiels-Wheel-Zeta-ZeroFree-` (paper only), `rh-pi10-genus0` (paper + Sage), `lean-theorema-aureum-143` and `theorema-aureum-143` (archive shells). No file from any of them was copied in this lane.

## Repair — Arithmetic maxRecDepth (2026-12-01, on branch repair-arithmetic-depth; source commit `db49eb2c7f688ac26a97e5569fe4b767fe502cb4`)

- `RH/RouteA/Arithmetic.lean` — REPAIR, 2026-12-01: added one line, `set_option maxRecDepth 8192 in`, immediately before the `s4_members_prime` doc comment (the only command in the file that needs the depth; the same scoped form used in the self-symmetry repair). Form note: a bare file-level `set_option` at the very top of the file was tried first and rejected by Lean — `import` commands must precede all other commands (`invalid 'import' command` at the first import), so the scoped `in` form at the theorem is the one-line form that compiles. Reason for the repair: the `s4_members_prime` kernel `decide` over S₄ exceeds the default `maxRecDepth 512`; the file compiles fully at 8192 (verified in Lane 7). Option-depth artifact, not a proof failure. No statement, proof, name, or `decide` changed; the file was verified byte-identical to the Lane 7 (amended) copy (sha256 `fb98d664…`) before the line was added. Source: Lane 7 (amended) copy.

## Lane 4 — Bridge / P5 copy-in (2026-12-01, copy-only)

- `Certificates.lean` (P5 M5 certificate + source RH predicate) — source repo riemann-hypothesis-four-routes, source file `upstream/P5/Towers/RH/Formalized/Certificates.lean` lines 1–45 (`TheoremaAureum.RiemannHypothesis` line 26; `VALOR_M5` 36; `M5_H1_proved` 38, kernel `decide`), source commit `831af4178102d153b0d2bdcd1dbf72e74965fd79` — landed at `RH/Bridge/Certificates.lean`, Lane 4, copy verbatim (sha256 `22536a66435d71b4c7c6796c140f79b52237b2d1221c5e966c743a7096a26a0e`, byte-identical), 2026-12-01 — gate status: `M5_H1_proved` depends on no axioms; the predicate is the genuine Mathlib statement. In-file note: line 42 `M7_LOCKED : Prop := True` is a placeholder definition, copied as-is, cited by no lane terminal.
- `C01_Arakelov.lean` (C01 chain head: Arakelov surface definitions) — source file `upstream/P5/Towers/RH/Chain/C01_Arakelov.lean` lines 1–206 (`ArakelovPositivity` 52; `X₀` 63; `GRH_E_143a1` 141), source commit `831af4178102d153b0d2bdcd1dbf72e74965fd79` — landed at `RH/Bridge/C01_Arakelov.lean`, Lane 4, copy verbatim (sha256 `2e833152c3ade33033af31315b115e855ac2fa08179f1ffde32ea757783d0f58`, byte-identical), 2026-12-01 — gate status: helper the certificate file imports; contains 3 opaque placeholder constants copied as-is and disclosed here — `K_143` (line 114, self-described legacy placeholder), `S_weil` (line 131), `L_143a1` (line 135). No lane terminal depends on them; they are not discharged and not hidden.

Notes:
- Bridge is not yet rewired to Core: `RH/P5/Interface.lean` (pre-existing, unchanged, not a copy target of this lane) still imports the upstream copies. Wiring is a separate lane.
- The bridge socket `P5_HeckeTransfer_14_OPEN` (Class B–C, OPEN per the audit) is not in the P5 build closure — it is named only in comments in non-closure chain files (C02/C04/C05) — so nothing representing it was copied in this lane.

## REPAIR-AB — Route A/B lib coverage wiring (2026-12-01)
Fired by David as FIRE REPAIR-AB (Route A/B wiring), distinct from the Arithmetic FIRE REPAIR merged at b8d2433. Route A lane files moved to RH/RouteA/ArakelovRH/… via git mv, contents untouched, module names unchanged (ArakelovRH.*); Bost-Connes gate files moved to RH/RouteA/BostConnes/… via git mv, contents untouched (BostConnes.*); new lib RHRouteA (srcDir "RH/RouteA") rooted at the Master chain terminals + the four Bost-Connes gate modules; new lib RHRouteB rooted at RH.RouteB.Langlands.Descent — the Lane 5 copy now builds as its own module alongside the upstream staging copy (RouteBSource). Two stale lakefile comments corrected (the "Route A has no honest Lean source left" note and the RHRouteA/RHRouteB wrapper note). No theorem touched; no file content edited except lakefile.lean and this file.

## LICENSE (2026-12-01)
LICENSE, 2026-12-01: MIT LICENSE added at repo root, matching deposits, no code touched.

## DEFAULT-TARGETS (2026-12-01)
DEFAULT-TARGETS, 2026-12-01: lakefile default targets added (@[default_target] on all 11 libs), bare lake build now builds all 11 libs, pre-existing bare-build-noop fixed, no theorem touched.

## DOI v1.0 (2026-12-01)
DOI v1.0: version 10.5281/zenodo.24740945, concept 10.5281/zenodo.24740944, release v1.0-unified-four-rh-routes, commit b8d2433, manual mint authorized, coverage: v1.0 copy-complete not build-complete for Routes A/B, REPAIR-AB post-v1.0 makes both build-complete.

## AUDIT-DEBTS (2026-12-01)
AUDIT-DEBTS, 2026-12-01: OPEN-DEBTS.md added, audit only, no math, no code touched, total 20 debts, Route A 8, Route B 3, Route C 2, Route D 1, Bridge 4, Bost-Connes 2.

## GROWTHBOUND (2026-12-02)
GROWTHBOUND, 2026-12-02: replacement statement GrowthBound_new authored by David J Fox, verbatim, inserted at RH/Core/Sockets.lean (source: upstream/RouteC/lean/Ingham/ZeroRepulsion.lean line 59), with one gate-forced binder annotation (t : ℝ) — amendment A1 approved by David; old GrowthBound quarantined in-file as false as stated — amendment A2a approved by David — retained only so existing references elaborate, no longer the route's socket; Littlewood engine, not Lindelöf; statement-only, proof still open; rewire of Routes C and D to GrowthBound_new scheduled as future landing A2b, its own fire.

## A2B REWIRE (2026-12-02)
A2B, 2026-12-02: Routes C and D rewired to GrowthBound_new — Route C implication and RouteC_Bridge restated on the universal cap (∀ C : ℝ, GrowthBound_new C), contradiction by same-scale exp monotonicity (cap applied at C := c₁/2 against ZeroRepulsion's c₁); RH.RouteC abbrev GrowthBoundNew added, routeC_rh and routeD_rh repointed; quarantined old GrowthBound deleted from RH/Core/Sockets.lean, no references remain; the cap remains a hypothesis — D-C1 now statement-closed and rewired, proof still open.

## CAP-CHECK (2026-12-02)
CAP-CHECK, 2026-12-02: literature check only, no math proved, no code touched, verdict (c) — cap as stated (∀ C : ℝ) too strong: C ≤ 0 instances refuted by the Hardy–Littlewood second moment, hypothesis unsatisfiable, re-balance specified to ∀ C > 0 (status then open, gap a full log log t in the exponent), best proved bound Bourgain 2017, ζ(1/2+it) ≪ t^(13/84+ε).

## RESTATEMENT (2026-12-02)
RESTATEMENT, 2026-12-02: restatement gate only, no math proved, no code touched, Route C first, CAP-CHECK record 68f5017e5189053fc9f19cccc35bdd824bf12586. Restates Route C from the merged CAP-CHECK verdict; PROPOSED quantifier repair (∀ C > 0) recorded in RESTATEMENT.md only, not in build; ∃ C > 0 discrepancy flagged for David's ruling.

## REBALANCE (2026-12-02)
REBALANCE, 2026-12-02: quantifier repair ∀ C : ℝ → ∀ C > 0 in 3 places (implication, RouteC_Bridge, GrowthBoundNew abbrev), ruling ∀ C > 0 per RESTATEMENT merge bd760a5; Amendment R1 approved by David — one argument (half_pos hc₁) added at the single cap application in the implication's proof (growthbound.lean), no tactic changes, proof logic unchanged; the ∀ C form no longer exists in the Route C/D statements, the repaired hypothesis is satisfiable and open per CAP-CHECK.
