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

## Lane 4 — Bridge / P5 copy-in (2026-12-01, copy-only)

- `Certificates.lean` (P5 M5 certificate + source RH predicate) — source repo riemann-hypothesis-four-routes, source file `upstream/P5/Towers/RH/Formalized/Certificates.lean` lines 1–45 (`TheoremaAureum.RiemannHypothesis` line 26; `VALOR_M5` 36; `M5_H1_proved` 38, kernel `decide`), source commit `831af4178102d153b0d2bdcd1dbf72e74965fd79` — landed at `RH/Bridge/Certificates.lean`, Lane 4, copy verbatim (sha256 `22536a66435d71b4c7c6796c140f79b52237b2d1221c5e966c743a7096a26a0e`, byte-identical), 2026-12-01 — gate status: `M5_H1_proved` depends on no axioms; the predicate is the genuine Mathlib statement. In-file note: line 42 `M7_LOCKED : Prop := True` is a placeholder definition, copied as-is, cited by no lane terminal.
- `C01_Arakelov.lean` (C01 chain head: Arakelov surface definitions) — source file `upstream/P5/Towers/RH/Chain/C01_Arakelov.lean` lines 1–206 (`ArakelovPositivity` 52; `X₀` 63; `GRH_E_143a1` 141), source commit `831af4178102d153b0d2bdcd1dbf72e74965fd79` — landed at `RH/Bridge/C01_Arakelov.lean`, Lane 4, copy verbatim (sha256 `2e833152c3ade33033af31315b115e855ac2fa08179f1ffde32ea757783d0f58`, byte-identical), 2026-12-01 — gate status: helper the certificate file imports; contains 3 opaque placeholder constants copied as-is and disclosed here — `K_143` (line 114, self-described legacy placeholder), `S_weil` (line 131), `L_143a1` (line 135). No lane terminal depends on them; they are not discharged and not hidden.

Notes:
- Bridge is not yet rewired to Core: `RH/P5/Interface.lean` (pre-existing, unchanged, not a copy target of this lane) still imports the upstream copies. Wiring is a separate lane.
- The bridge socket `P5_HeckeTransfer_14_OPEN` (Class B–C, OPEN per the audit) is not in the P5 build closure — it is named only in comments in non-closure chain files (C02/C04/C05) — so nothing representing it was copied in this lane.
