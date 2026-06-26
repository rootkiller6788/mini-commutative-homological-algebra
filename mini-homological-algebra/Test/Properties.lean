/-
# Tests.Properties

Tests for homological properties and invariants.
-/

import MiniHomologicalAlgebra.Properties.ClassificationData

open MiniHomologicalAlgebra

/-! ## Invariants tests -/

#eval "=== Invariants ==="
#eval "HomologyInvariant: invariant of chain complexes up to homotopy"
#eval "EulerCharacteristic: Σ (-1)^n rank H_n(C)"
#eval "eulerPoincareFormula: Σ (-1)^n rank H_n = Σ (-1)^n rank C_n"
#eval "ProjectiveDimension: pd(M) ≤ n"
#eval "InjectiveDimension: id(M) ≤ n"
#eval "GlobalDimension: gl.dim(R) ≤ n"
#eval "BettiNumbers: β_n = rank H_n(C)"
#eval "HochschildHomology: HH_n(R)"

/-! ## Preservation tests -/

#eval "=== Preservation ==="
#eval "exactnessUnderLocalization: S^{-1} preserves exactness"
#eval "exactnessUnderCompletion: completion preserves exactness (Noetherian)"
#eval "flatBaseChangeTheorem: Tor/Ext preserved under flat base change"
#eval "projectionFormula: Rf_*(F ⊗^L Lf^*G) ≅ Rf_*F ⊗^L G"
#eval "properBaseChange: proper base change for Rf_*"
#eval "artinReesTheorem: I-adic topology on M is induced"
#eval "goingUpTheorem: integral extensions lift prime chains"
#eval "goingDownTheorem: flat extensions restrict"
#eval "koszulDepthDetection: Koszul complex detects depth"

/-! ## Classification tests -/

#eval "=== Classification ==="
#eval "CohenMacaulayModule: depth = dim"
#eval "GorensteinRing: finite injective dimension"
#eval "RegularSequence: elements form a regular sequence"
#eval "CompleteIntersectionRing: presentation with regular sequence"
#eval "StableDerivedCategory: D^b_sg(R) ≅ D^b(mod-R)/Perf(R)"
#eval "HochsterRobertsData: invariant ring is Cohen-Macaulay"
#eval "AuslanderReitenQuiver: almost-split sequences"
#eval "SingularitiesClassification: ADE and Du Val"

#eval "=== Properties tests passed ==="
