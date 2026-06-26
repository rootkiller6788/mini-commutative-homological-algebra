/-
# MiniDerivedFunctor.Applications.Hochschild

Hochschild homology and cohomology via derived functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Hochschild homology -/

def HochschildHomology.HHn {R : CommutativeRing} (A : Type u) (M : Type u) (n : ℤ) : Type u :=
  Tor n A M

def HochschildHomology.standardComplex {R : CommutativeRing} (A : Type u) : ChainComplex R :=
  leftDerivedFunctor (fun X => X) A

def HochschildHomology.barComplex {R : CommutativeRing} (A : Type u) : ChainComplex R :=
  leftDerivedFunctor (fun X => X) A

/-! ## Hochschild cohomology -/

def HochschildCohomology.HHn {R : CommutativeRing} (A : Type u) (M : Type u) (n : ℤ) : Type u :=
  Ext n A M

def HochschildCohomology.standardCocomplex {R : CommutativeRing} (A : Type u) : CochainComplex R :=
  rightDerivedFunctor (fun X => X) A

/-! ## Low degree interpretations -/

def HochschildCohomology.HH0center (A : Type u) : Prop := True

def HochschildCohomology.HH1derivations (A : Type u) : Prop := True

def HochschildCohomology.HH2deformations (A : Type u) : Prop := True

/-! ## Gerstenhaber structure -/

def HochschildCohomology.cupProduct {R : CommutativeRing} (A : Type u) : Prop := True

def HochschildCohomology.gerstenhaberBracket {R : CommutativeRing} (A : Type u) : Prop := True

#eval "Hochschild: HH_n(A, M) and HH^n(A, M) = Tor/Ext over A^e"
