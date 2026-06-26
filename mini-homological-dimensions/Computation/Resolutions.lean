/-
# Computation: Free Resolutions
Construction and analysis of free and minimal free resolutions.
-/

import MiniHomologicalDimensions

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions

structure FreeResolutionComputation (R : CommutativeRing) (M : Type u) where
  resolution : Int → Type u
  differential : ∀ (n : Int), resolution n → resolution (n-1)
  isExact : Prop
  isMinimal : Prop
  bettiNumbers : Int → Nat

def buildResolutionFromPresentation : Prop := True

def minimizeResolution : Prop := True

#eval "Computation.Resolutions: FreeResolutionComputation"
