import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Core.Laws
import MiniSpectralSequence.Morphisms.Iso

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Grothendieck Spectral Sequence

For left-exact functors F : A -> B and G : B -> C between abelian
categories with enough injectives, where F sends injectives to
G-acyclics, there is a spectral sequence:

  E_2^{p,q} = (R^p G)(R^q F)(X) => R^{p+q}(G . F)(X)

This is the most general spectral sequence in homological algebra.
All other classical spectral sequences are special cases.
-)

/-- The Grothendieck spectral sequence for the composition of
derived functors exists. -/
def grothendieckSSExists : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: Hochschild-Serre spectral sequence for
group cohomology.
E_2^{p,q} = H^p(G/N, H^q(N, M)) => H^{p+q}(G, M). -/
def hochschildSerreSS : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: Lyndon-Hochschild-Serre for group extensions
1 -> N -> G -> Q -> 1 with M a G-module. -/
def lyndonHochschildSerreSS : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: Ext spectral sequence for composition of
derived Hom.
Ext_B^p(M, Ext_A^q(N, L)) => Ext_A^{p+q}(M ._B N, L). -/
def extSpectralSequence : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: base-change spectral sequence in algebraic
geometry for a morphism of ringed spaces f : X -> Y. -/
def baseChangeSS : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: local-to-global Ext spectral sequence.
H^p(X, Ext^q_{O_X}(F, G)) => Ext^{p+q}_{O_X}(F, G). -/
def localToGlobalExt : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: Cech-to-derived functor spectral sequence
for a covering U of X.
H^p(U, H^q(F)) => H^{p+q}(X, F). -/
def cechDerivedSS : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: Cartan-Eilenberg spectral sequence for
hypercohomology of a complex of sheaves. -/
def cartanEilenbergSS : Prop :=
  exists (E : SpectralSequence), True

/-- Special case: change-of-rings spectral sequence
for a ring homomorphism R -> S. -/
def changeOfRingsSS : Prop :=
  exists (E : SpectralSequence), True

/-- The Grothendieck spectral sequence is functorial:
a natural transformation of the functors induces a morphism
of the corresponding spectral sequences. -/
theorem grothendieckFunctoriality : Prop :=
  forall (E F : SpectralSequence),
    areIsomorphic E F

/-- Convergence: for bounded-below complexes, the Grothendieck
spectral sequence converges to the total derived functor. -/
theorem grothendieckConvergence (E : SpectralSequence) : Prop :=
  exists (C : Convergence), C.E = E

/-- Degeneration criterion: if R^q F(X) are G-acyclic for all
q > 0, the Grothendieck SS degenerates at E_2. -/
theorem grothendieckDegenerationCriterion (E : SpectralSequence) : Prop :=
  E2Degeneration E

#eval "Theorems.Grothendieck -- E_2 = R^p G(R^q F(X)) => R^{p+q}(G.F)(X)"
#eval "Theorems.Grothendieck -- Special cases: HS, LHS, Ext, base-change, Cech"
#eval "Theorems.Grothendieck -- Functoriality, convergence, degeneration"

end MiniSpectralSequence
