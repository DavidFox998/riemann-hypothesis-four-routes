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
