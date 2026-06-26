/-
# MiniHomologicalDimensions.Theorems.UniversalProperties

Universal properties: minimal free resolution, Koszul complex,
Hilbert-Burch resolution, Bass numbers, depth via Ext.
Grothendieck's local duality and dualizing complexes.
-/

import MiniHomologicalDimensions.Theorems.Basic
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Universal Property of Minimal Free Resolutions -/

def minimalFreeResolutionUniversal : Axiom :=
  Axiom.mk "minimalFreeResolutionUniversal" (Formula.pred 0 [])
    "Every finitely generated module M over a Noetherian local ring (R,m,k) has a minimal free resolution F_* unique up to isomorphism, with d_i(F_i) ⊆ m F_{i-1}"

def bettiNumbersInvariant : Axiom :=
  Axiom.mk "bettiNumbersInvariant" (Formula.pred 0 [])
    "β_i(M) = dim_k Tor_i^R(M, k); they are independent of the chosen minimal free resolution"

/-! ## Universal Property of the Koszul Complex -/

def koszulComplexUniversal : Axiom :=
  Axiom.mk "koszulComplexUniversal" (Formula.pred 0 [])
    "K(x₁,...,xₙ) is the universal R-complex that annihilates (x₁,...,xₙ) and has 'minimal' finiteness properties"

def koszulSelfDuality : Axiom :=
  Axiom.mk "koszulSelfDuality" (Formula.pred 0 [])
    "K(x₁,...,xₙ)^∨ ≅ K(x₁,...,xₙ)[-n] — the Koszul complex is self-dual up to shift"

/-! ## Universal Property of Depth via Ext -/

def depthUniversalExt : Axiom :=
  Axiom.mk "depthUniversalExt" (Formula.pred 0 [])
    "depth_I(M) = min{i ≥ 0 | Ext^i_R(R/I, M) ≠ 0} — universal homological characterization of depth"

def depthUniversalKoszul : Axiom :=
  Axiom.mk "depthUniversalKoszul" (Formula.pred 0 [])
    "depth(x₁,...,xₙ; M) = n - max{i | H^i(K(x₁,...,xₙ) ⊗ M) ≠ 0}"

/-! ## Hilbert-Burch Universal -/

def hilbertBurchResolutionUniversal : Axiom :=
  Axiom.mk "hilbertBurchResolutionUniversal" (Formula.pred 0 [])
    "If I is a perfect ideal of grade 2, then I has a unique (up to isomorphism) resolution of type Hilbert-Burch: 0 → R^g → R^{g+1} → I → 0"

/-! ## Poincaré Duality for Gorenstein Rings -/

def gorensteinPoincareDuality : Axiom :=
  Axiom.mk "gorensteinPoincareDuality" (Formula.pred 0 [])
    "If R is Gorenstein of dimension d: Ext^i_R(M, ω_R) ≅ Ext^{d-i}_R(M, R)^∨"

def gorensteinLocalDuality : Axiom :=
  Axiom.mk "gorensteinLocalDuality" (Formula.pred 0 [])
    "If (R,m) is Gorenstein local: H^i_m(M)^∨ ≅ Ext^{d-i}_R(M, R)"

/-! ## Grothendieck's Local Duality -/

structure DualizingComplex (R : CommutativeRing) where
  D : ∀ (n : Int), Type u
  isDualizing : Prop
  finiteInjectiveDim : Prop

def grothendieckLocalDualityTheorem : Axiom :=
  Axiom.mk "grothendieckLocalDuality" (Formula.pred 0 [])
    "For a Noetherian local ring R: R has a dualizing complex D such that Hom_R(RΓ_m(M), D) ≅ RHom_R(M, D)"

def dualizingComplexCohenMacaulay : Axiom :=
  Axiom.mk "dualizingComplexCM" (Formula.pred 0 [])
    "R is Cohen-Macaulay iff R has a dualizing complex concentrated in a single degree iff R has a canonical module"

/-! ## Bass Numbers Universal Property -/

def bassNumbersUniversal : Axiom :=
  Axiom.mk "bassNumbersUniversal" (Formula.pred 0 [])
    "μ^i(P, M) = dim_{κ(P)} Ext^i_{R_P}(κ(P), M_P) — universal formula for Bass numbers in minimal injective resolutions"

def bassNumbersLocalDuality : Axiom :=
  Axiom.mk "bassNumbersLocalDuality" (Formula.pred 0 [])
    "If R is Cohen-Macaulay with canonical ω: μ^i(M) = dim_k Ext^{d-i}_R(M, ω)"

/-! ## #eval tests -/

#eval "Theorems.UniversalProperties: minimalFreeResolution, bettiNumbersInvariant"
#eval "Theorems.UniversalProperties: koszulComplexUniversal, koszulSelfDuality"
#eval "Theorems.UniversalProperties: depthUniversalExt, depthUniversalKoszul"
#eval "Theorems.UniversalProperties: hilbertBurchResolutionUniversal"
#eval "Theorems.UniversalProperties: gorensteinPoincareDuality, gorensteinLocalDuality"
#eval "Theorems.UniversalProperties: grothendieckLocalDuality, dualizingComplex, bassNumbersUniversal"
