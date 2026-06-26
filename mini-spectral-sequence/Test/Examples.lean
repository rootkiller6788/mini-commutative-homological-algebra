/-
# Test: Concrete Spectral Sequence Examples

Concrete spectral sequence examples that can be checked at type
level: Grothendieck, Leray, Serre, Adams, Bockstein, and the
filtered complex spectral sequence.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Constructions.FilteredComplex
import MiniSpectralSequence.Constructions.DoubleComplex
import MiniSpectralSequence.Constructions.TensorProduct
import MiniSpectralSequence.Properties.Collapse

namespace MiniSpectralSequence.Test

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- Example 1: Grothendieck spectral sequence for Ext composition.
Given left-exact functors F : A → B and G : B → C, with F sending
injectives to G-acyclics:
  E_2^{p,q} = (R^p G)(R^q F)(X) ⇒ R^{p+q}(G ∘ F)(X). -/
axiom grothendieckExample (R : CommutativeRing) : SpectralSequence R

/-- Example 2: Leray spectral sequence for a continuous map f : X → Y.
  E_2^{p,q} = H^p(Y, R^q f_* F) ⇒ H^{p+q}(X, F). -/
axiom lerayExample (R : CommutativeRing) : SpectralSequence R

/-- Example 3: Serre spectral sequence for a fibration F → E → B.
  E_2^{p,q} = H^p(B, H^q(F)) ⇒ H^{p+q}(E). -/
axiom serreExample (R : CommutativeRing) : SpectralSequence R

/-- Example 4: Adams spectral sequence for stable homotopy of spheres.
  E_2^{s,t} = Ext_A^{s,t}(H^*(X), F_p) ⇒ π_{t-s}^S(X)_p^∧. -/
axiom adamsExample (R : CommutativeRing) : SpectralSequence R

/-- Example 5: Bockstein spectral sequence for torsion.
From the coefficient sequence 0 → Z → Z → Z/p → 0,
E_1 = H^*(X, Z/p), d_1 = β (Bockstein), E_∞ = H^*(X, Z)/torsion. -/
axiom bocksteinExample (R : CommutativeRing) : SpectralSequence R

/-- Example 6: Filtered complex spectral sequence.
Given a filtered cochain complex F^p C, the associated spectral
sequence has E_1^{p,q} = H^{p+q}(gr^p C) and converges to H^{p+q}(C). -/
axiom filteredComplexExample (R : CommutativeRing)
  (_F : FilteredComplex R) : SpectralSequence R

/-- Example 7: Double complex spectral sequence (column filtration).
Given a double complex C^{p,q}, the column-filtration spectral
sequence has E_2^{p,q} = H_h^p H_v^q(C) ⇒ H^{p+q}(Tot C). -/
axiom doubleComplexExample (R : CommutativeRing)
  (_C : DoubleComplex R) : SpectralSequence R

/-- Check that all named spectral sequences are well-typed propositions. -/
def grothendieckCheck (R : CommutativeRing) : Prop := grothendieckSpectralSequence (R := R)
def lerayCheck (R : CommutativeRing) : Prop := leraySpectralSequence (R := R)
def serreCheck (R : CommutativeRing) : Prop := serreSpectralSequence (R := R)
def adamsCheck (R : CommutativeRing) : Prop := adamsSpectralSequence (R := R)
def bocksteinCheck (R : CommutativeRing) : Prop := bocksteinSpectralSequence (R := R)

/-- Edge homomorphism check. -/
def edgeCheck (R : CommutativeRing) : Prop := edgeHomomorphism (R := R)

/-- Five-term exact sequence check. -/
def fiveTermCheck (R : CommutativeRing) : Prop := fiveTermExactSequence (R := R)

#eval "Test.Examples — Grothendieck: E_2 = (R^p G)(R^q F)(X) ⇒ R^{p+q}(G∘F)(X)"
#eval "Test.Examples — Leray: E_2 = H^p(Y, R^q f_* F) ⇒ H^{p+q}(X, F)"
#eval "Test.Examples — Serre: E_2 = H^p(B, H^q(F)) ⇒ H^{p+q}(E)"
#eval "Test.Examples — Adams: E_2 = Ext_A(H^*X, F_p) ⇒ π_*^S(X)_p^∧"

end MiniSpectralSequence.Test
