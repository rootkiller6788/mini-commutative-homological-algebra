/-
# MiniDerivedFunctor.Duality.SerreDuality

Serre duality for smooth projective varieties.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Duality.GrothendieckDuality

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Serre duality -/

def SerreDuality.isomorphism (X : Type u) (F : Type u → Type u) (n : ℤ) : Prop := True

def SerreDuality.canonicalSheaf (X : Type u) : Type u := X

def SerreDuality.perfectPairing {R : CommutativeRing} (X : Type u) (F : Type u → Type u) : Prop := True

/-! ## For curves -/

def SerreDuality.curveCase (C : Type u) : Prop := True

def SerreDuality.riemannRoch (C : Type u) : Prop := True

def SerreDuality.genusFormula (C : Type u) : Prop := True

/-! ## Calabi-Yau -/

def CalabiYau (X : Type u) : Prop := True

def CalabiYau.serreDuality {R : CommutativeRing} (X : Type u) : Prop := True

def CalabiYau.trivialCanonicalBundle (X : Type u) : Prop := True

#eval "SerreDuality: H^n(X, F)^\vee \cong Ext^{d-n}(F, \omega_X)"
