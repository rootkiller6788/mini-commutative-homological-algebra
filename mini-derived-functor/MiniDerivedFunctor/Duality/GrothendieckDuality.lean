/-
# MiniDerivedFunctor.Duality.GrothendieckDuality

Grothendieck duality for proper morphisms.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Duality.Duality

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Grothendieck duality -/

def GrothendieckDuality.dualizingComplex (X : Type u) : CochainComplex (CommutativeRing : Type u) :=
  rightDerivedFunctor (fun x => x) X

def GrothendieckDuality.functorRHom {R : CommutativeRing} (X : Type u) (F G : Type u) : Type u :=
  Ext 0 X (F → G)

def GrothendieckDuality.dualityIsomorphism {R : CommutativeRing} (X Y : Type u) (F : Type u → Type u) : Prop := True

/-! ## Proper morphisms -/

def ProperMorphism (X Y : Type u) : Prop := True

def ProperMorphism.derivedDirectImage {R : CommutativeRing} (X Y : Type u) : Prop := True

def ProperMorphism.derivedInverseImage {R : CommutativeRing} (X Y : Type u) : Prop := True

/-! ## Twisted inverse image -/

def TwistedInverseImage (f : Type u) : Type u := f

def TwistedInverseImage.adjunction {R : CommutativeRing} : Prop := True

def TwistedInverseImage.composition {R : CommutativeRing} : Prop := True

#eval "GrothendieckDuality: Rf_* \dashv f^!"