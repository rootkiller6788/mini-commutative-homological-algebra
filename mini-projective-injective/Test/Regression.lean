/-
# Regression Tests -- MiniProjectiveInjective

Type-checking regression tests for the new API.
-/
import MiniProjectiveInjective
open MiniProjectiveInjective

/-! ## Core Definitions Type Check -/

#check MiniProjectiveInjective.CommutativeRing
#check MiniProjectiveInjective.Module
#check MiniProjectiveInjective.ModuleHom
#check MiniProjectiveInjective.Submodule
#check MiniProjectiveInjective.isProjective
#check MiniProjectiveInjective.isInjective
#check MiniProjectiveInjective.isFlat
#check MiniProjectiveInjective.isExact
#check MiniProjectiveInjective.ShortExactSequence
#check MiniProjectiveInjective.ProjectiveResolution
#check MiniProjectiveInjective.InjectiveResolution
#check MiniProjectiveInjective.ChainComplex
#check MiniProjectiveInjective.CochainComplex
#check MiniProjectiveInjective.projectiveDimension
#check MiniProjectiveInjective.injectiveDimension
#check MiniProjectiveInjective.globalDimension
#check MiniProjectiveInjective.zeroModule
#check MiniProjectiveInjective.ringZ
#check MiniProjectiveInjective.moduleZ

/-! ## Object Structures Type Check -/

#check MiniProjectiveInjective.ProjectiveModule
#check MiniProjectiveInjective.InjectiveModule
#check MiniProjectiveInjective.FlatModule
#check MiniProjectiveInjective.FreeModule
#check MiniProjectiveInjective.FreeModuleObj
#check MiniProjectiveInjective.DirectSum
#check MiniProjectiveInjective.DirectProduct
#check MiniProjectiveInjective.Biproduct
#check MiniProjectiveInjective.QuotientModule

/-! ## Morphism Structures Type Check -/

#check MiniProjectiveInjective.ModuleIso
#check MiniProjectiveInjective.ChainMap
#check MiniProjectiveInjective.CochainMap
#check MiniProjectiveInjective.ChainHomotopy
#check MiniProjectiveInjective.ChainHomotopyEquiv
#check MiniProjectiveInjective.QuasiIso

/-! ## Theorem Type Check -/

#check MiniProjectiveInjective.projective_epi_splits
#check MiniProjectiveInjective.direct_summand_of_projective
#check MiniProjectiveInjective.zero_module_projective
#check MiniProjectiveInjective.zero_module_injective
#check MiniProjectiveInjective.ker_eq_bot_iff_mono
#check MiniProjectiveInjective.epi_iff_image_full
#check MiniProjectiveInjective.injective_of_retract
#check MiniProjectiveInjective.projective_preserved_by_iso
#check MiniProjectiveInjective.injective_preserved_by_iso
#check MiniProjectiveInjective.projective_implies_flat

#eval "All regression checks passed"
