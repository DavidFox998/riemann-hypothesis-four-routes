import Lake
open Lake DSL

package «rh-four-routes» where
  version := v!"0.1.0"
  leanOptions := #[⟨`autoImplicit, false⟩]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.15.0"

@[default_target]
lean_lib RHCore where
  roots := #[`RH.Core]

-- Route A lane lib (Lane 6 copy-in 2026-12-01; wired by REPAIR-AB).
-- The 2026-10-09 note here said Route A had no honest Lean source left;
-- that described the old filing tree and was superseded by Lane 6: the
-- ArakelovRH chain now lives in RH/RouteA/ArakelovRH, the Bost-Connes
-- gate files in RH/RouteA/BostConnes.
@[default_target]
lean_lib RHRouteA where
  srcDir := "RH/RouteA"
  roots := #[`ArakelovRH.C01_Arakelov, `ArakelovRH.C02_Modularity,
    `ArakelovRH.C03_Positivity, `ArakelovRH.C04_HeightBound, `ArakelovRH.C05_Discriminant,
    `ArakelovRH.C06_BostConnes, `ArakelovRH.C08_Positivity, `ArakelovRH.C11_ArakelovPairing,
    `ArakelovRH.C14_SpectralGap, `ArakelovRH.Scaffold.AbbesUllmo, `ArakelovRH.Master,
    `ArakelovRH.C07_RHCombinator, `BostConnes.Arithmetic, `BostConnes.Threshold,
    `BostConnes.C06_ZetaControl, `BostConnes.GateM1Certificate]

@[default_target]
lean_lib RouteBSource where
  srcDir := "upstream/RouteB/lean"
  roots := #[`Langlands.Descent]

@[default_target]
lean_lib RouteCSource where
  srcDir := "upstream/RouteC/lean"
  roots := #[`growthbound]

@[default_target]
lean_lib RouteDSource where
  srcDir := "upstream/RouteD"
  roots := #[
    `Siegel.SiegelZeroFreeElementary,
    `Family.Brothers1419,
    `Family.BrothersAnalysis,
    `Family.GapHamming,
    `SelfSymmetry.Core
  ]

@[default_target]
lean_lib P5Source where
  srcDir := "upstream/P5"
  roots := #[
    `Towers.RH.Chain.C01_Arakelov,
    `Towers.RH.Formalized.Certificates
  ]

@[default_target]
lean_lib RHP5 where
  roots := #[`RH.P5]

@[default_target]
lean_lib RHBridge where
  roots := #[`RH.Bridge.Certificates, `RH.Bridge.C01_Arakelov]

-- Route B lane lib (Lane 5 copy-in 2026-12-01; wired by REPAIR-AB):
-- builds the RH/RouteB lane copy as RH.RouteB.Langlands.Descent,
-- alongside the upstream staging copy (RouteBSource, Langlands.Descent).
@[default_target]
lean_lib RHRouteB where
  roots := #[`RH.RouteB.Langlands.Descent]

-- 2026-10-09 roadmap phase1: RHRouteA / RHRouteB wrappers quarantined
-- (their source files proved deceptive RH-claim artifacts; see QUARANTINE.md).
-- REPAIR-AB (2026-12-01): the names RHRouteA / RHRouteB now belong to the
-- lane libs above, which build the Lane 6 / Lane 5 copies; the quarantined
-- 2026-10-09 wrappers remain quarantined and are not these libs.

@[default_target]
lean_lib RHRouteC where
  roots := #[`RH.RouteC]

@[default_target]
lean_lib RHRouteD where
  roots := #[`RH.RouteD]

-- 2026-10-09 roadmap phase1: RHTests quarantined (it #checked the
-- quarantined wrappers' theorems, including a closed RH term built on the
-- sorried Route A bridge); RHFourRoutes aggregator quarantined
-- (it imported the quarantined Route A/B wrappers).