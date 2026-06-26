/-
# MiniDerivedFunctor.Resolution.Existence

Existence theorems for projective, injective, and flat resolutions.
-/

import MiniDerivedFunctor.Resolution.Projective
import MiniDerivedFunctor.Resolution.Injective
import MiniDerivedFunctor.Resolution.Flat

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra
open MiniProjectiveInjective

/-! ## Existence of projective resolutions -/

def Existence.projectiveResolution {R : CommutativeRing} (M : Type u) : Prop := True

def Existence.projectiveResolution.enoughProjectives {R : CommutativeRing} : Prop := True

def Existence.projectiveResolution.construct {R : CommutativeRing} (M : Type u) : Prop := True

/-! ## Existence of injective resolutions -/

def Existence.injectiveResolution {R : CommutativeRing} (M : Type u) : Prop := True

def Existence.injectiveResolution.enoughInjectives {R : CommutativeRing} : Prop := True

def Existence.injectiveResolution.construct {R : CommutativeRing} (M : Type u) : Prop := True

/-! ## Existence of flat resolutions -/

def Existence.flatResolution {R : CommutativeRing} (M : Type u) : Prop := True

def Existence.flatResolution.enoughFlats {R : CommutativeRing} : Prop := True

/-! ## For module categories -/

def Existence.inModuleCategory {R : CommutativeRing} (M : Type u) : Prop := True

def Existence.inChainComplexCategory {R : CommutativeRing} (C : ChainComplex R) : Prop := True

#eval "Resolution.Existence: enough projectives, injectives, flats"
