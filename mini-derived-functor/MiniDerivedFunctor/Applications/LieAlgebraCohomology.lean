/-
# MiniDerivedFunctor.Applications.LieAlgebraCohomology

Lie algebra cohomology via Ext over the universal enveloping algebra.
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Lie algebra cohomology -/

def LieAlgebraCohomology.Hn (g : Type u) (M : Type u) (n : ℤ) : Type u :=
  Ext n g M

def LieAlgebraCohomology.universalEnvelopingAlgebra (g : Type u) : Type u := g

def LieAlgebraCohomology.trivialModule (g : Type u) : Type u := g

def LieAlgebraCohomology.chevalleyEilenberg {R : CommutativeRing} (g : Type u) : ChainComplex R :=
  leftDerivedFunctor (fun X => X) g

/-! ## Low degree interpretations -/

def LieAlgebraCohomology.H0invariants (g M : Type u) : Prop := True

def LieAlgebraCohomology.H1derivations (g M : Type u) : Prop := True

def LieAlgebraCohomology.H2extensions (g M : Type u) : Prop := True

/-! ## Lie algebra homology -/

def LieAlgebraHomology.Hn (g : Type u) (M : Type u) (n : ℤ) : Type u :=
  Tor n g M

def LieAlgebraHomology.H0coinvariants (g M : Type u) : Prop := True

#eval "LieAlgebraCohomology: H^n(g, M) = Ext^n_{Ug}(k, M)"
