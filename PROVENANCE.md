# PROVENANCE — RH unified repo (host: riemann-hypothesis-four-routes)

Every file in the host carries one line here: origin repo + commit hash +
what it is + gate status. No file exists in the host without a provenance line.

## Lane 1 — Core socket definitions (2026-12-01, copy-only)

- `RHRouteC.GrowthBound` — source repo riemann-hypothesis-four-routes, source file `upstream/RouteC/lean/growthbound.lean` lines 11–13, source commit `501c0d019bf10312a34119392168478e8e6d4d30` — landed at `RH/Core/Sockets.lean`, Lane 1, copy verbatim, 2026-12-01 — gate status: definition only, Class C socket (false as stated; awaits David's replacement statement).
- `RHRouteC.ZeroRepulsion` — source repo riemann-hypothesis-four-routes, source file `upstream/RouteC/lean/growthbound.lean` lines 15–19, source commit `501c0d019bf10312a34119392168478e8e6d4d30` — landed at `RH/Core/Sockets.lean`, Lane 1, copy verbatim, 2026-12-01 — gate status: definition only, Class B socket (Littlewood conditional form; discharge incomplete).

Notes:
- The P5 copy of both definitions (`upstream/P5/Towers/RH/GrowthContradiction.lean` lines 85–103) is character-identical to the designated canonical text, but was not the source of the copy.
- The scaffold copy (`upstream/Core/ArakelovRH/Scaffold/GrowthContradiction.lean` lines 35–48) is non-canonical, was not copied, and stays frozen: it differs in characters (GrowthBound `1/2` spacing; ZeroRepulsion conjunct order, coercion spelling, line breaks) and is not in the build closure of any lib in the host lakefile.
