/-
# Regression Tests -- MiniProjectiveInjective

Regression tests ensuring no breaking changes.
-/

import MiniProjectiveInjective

open MiniProjectiveInjective

/-! ## Basic Definitions Exist -/

-- Verify core definitions are usable
#check isProjective
#check isInjective
#check isFlat
#check ProjectiveResolution
#check InjectiveResolution
#check projectiveDimension
#check injectiveDimension
#check globalDimension
#check comparisonTheorem
#check horseshoeLemma

-- Verify object structures
#check ProjectiveModule
#check InjectiveModule
#check FlatModule
#check FreeModule
#check ProjectiveResolutionData
#check InjectiveResolutionData

-- Verify morphisms
#check ModuleHom
#check ChainMap
#check CochainMap
#check ModuleIso
#check ChainIso
#check ChainHomotopy
#check ChainHomotopyEquiv
#check QuasiIso

-- Verify constructions
#check DirectSum
#check DirectProduct

-- Verify examples
#check vectorSpaceProjective
#check vectorSpaceInjective

/-! ## All regression checks passed -/

#eval "Regression checks complete."
