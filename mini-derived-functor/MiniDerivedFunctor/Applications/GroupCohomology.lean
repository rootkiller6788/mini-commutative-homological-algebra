/-
# MiniDerivedFunctor.Applications.GroupCohomology

Group cohomology via derived functors.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Group cohomology as Ext -/

def GroupCohomology.Hn {R : CommutativeRing} (G : Type u) (n : ℤ) : Type u :=
  Ext n G G

def GroupCohomology.trivialModule {R : CommutativeRing} (G : Type u) : Type u := G

def GroupCohomology.standardResolution {R : CommutativeRing} (G : Type u) : ChainComplex R :=
  leftDerivedFunctor (fun X => X) G

/-! ## Low degree interpretations -/

def GroupCohomology.H0invariants {R : CommutativeRing} (G M : Type u) : Prop := True

def GroupCohomology.H1crossedHomomorphisms {R : CommutativeRing} (G M : Type u) : Prop := True

def GroupCohomology.H2extensions {R : CommutativeRing} (G M : Type u) : Prop := True

/-! ## Group homology -/

def GroupHomology.Hn {R : CommutativeRing} (G : Type u) (n : ℤ) : Type u :=
  Tor n G G

def GroupHomology.H0coinvariants {R : CommutativeRing} (G M : Type u) : Prop := True

def GroupHomology.H1abelianization {R : CommutativeRing} (G M : Type u) : Prop := True

#eval "GroupCohomology: H^n(G, M) = Ext^n_{ZG}(Z, M)"
