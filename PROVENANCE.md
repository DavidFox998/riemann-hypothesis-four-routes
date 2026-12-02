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
