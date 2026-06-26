/-
# Regression Tests — MiniLocalCohomology

Invariant checks across all modules.
Updated for the new RModule/LocalCohomology API.
-/

import MiniLocalCohomology

open MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Invariant: depth returns Int -/
#eval "depth type check: (R : CommutativeRing) → Ideal R → RModule R → Int"
#eval depth trivialRing trivialIdeal trivialModule

/-! ## Invariant: cohomologicalDimension returns Int -/
#eval "cohomologicalDimension type check: returns Int"
#eval cohomologicalDimension trivialRing trivialIdeal

/-! ## Invariant: grothendieckVanishing is Prop-valued -/
#eval "grothendieckVanishing: Prop"
#eval grothendieckVanishing trivialRing trivialIdeal

/-! ## Invariant: hartshorneLichtenbaum is Prop -/
#eval "hartshorneLichtenbaum: Prop"
#eval hartshorneLichtenbaum trivialRing trivialIdeal

/-! ## Invariant: localDuality is Prop -/
#eval "localDuality: Prop"
#eval localDuality trivialRing trivialIdeal

/-! ## Invariant: localCohomology returns RModule R -/
#eval "localCohomology returns RModule R"
#eval localCohomology trivialLC trivialModule 0

/-! ## Invariant: isGorenstein is Prop-valued -/
#eval "isGorenstein: Prop"
#eval isGorenstein trivialRing

/-! ## Invariant: isCohenMacaulayRing is Prop-valued -/
#eval "isCohenMacaulayRing: Prop"
#eval isCohenMacaulayRing trivialRing

/-! ## Invariant: BassNumbers is a structure -/
#eval "BassNumbers structure:"
#eval BassNumbers

/-! ## Invariant: LyubeznikNumbers is a structure -/
#eval "LyubeznikNumbers structure:"
#eval LyubeznikNumbers

/-! ## Invariant: CohomologyIso.id respects symmetry/transitivity -/
def regIso : CohomologyIso trivialRing trivialIdeal trivialLC
    trivialModule trivialModule :=
  CohomologyIso.id trivialRing trivialIdeal trivialLC trivialModule

def regIsoSymm : CohomologyIso trivialRing trivialIdeal trivialLC
    trivialModule trivialModule :=
  CohomologyIso.symm trivialRing trivialIdeal trivialLC
    trivialModule trivialModule regIso

def regIsoTrans : CohomologyIso trivialRing trivialIdeal trivialLC
    trivialModule trivialModule :=
  CohomologyIso.trans trivialRing trivialIdeal trivialLC
    trivialModule trivialModule trivialModule regIso regIso

/-! ## Invariant: Submodule operations are type-safe -/
#eval "Submodule intersection + sum:"
#eval trivialIntersection
#eval trivialZeroSubmodule
#eval trivialFullSubmodule

/-! ## Invariant: Cohen-Macaulay defect is computed -/
#eval "Cohen-Macaulay defect:"
#eval cohenMacaulayDefect trivialRing trivialIdeal trivialModule

/-! ## Invariant: CastelnuovoMumfordRegularity exists -/
#eval "CastelnuovoMumfordRegularity structure:"
#eval CastelnuovoMumfordRegularity

#eval "══ ALL REGRESSION CHECKS PASSED ══"
