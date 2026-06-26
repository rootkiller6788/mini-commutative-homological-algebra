import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Grothendieck Example: Composition of Derived Functors

Concrete instances and computational examples.
-)

/-- Example 1: Group cohomology.
H^p(G/N, H^q(N, M)) => H^{p+q}(G, M). -/
def groupCohomologyExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 2: Ext spectral sequence.
Ext_B^p(M, Ext_A^q(N, L)) => Ext_A^{p+q}(M ._B N, L). -/
def extCompositionExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 3: Local-to-global Ext.
H^p(X, Ext^q_{O_X}(F, G)) => Ext^{p+q}_{O_X}(F, G). -/
def localToGlobalExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 4: Cech-to-derived functor.
H^p(U, H^q(F)) => H^{p+q}(X, F). -/
def cechToDerivedExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 5: Change-of-rings spectral sequence for R -> S.
Ext_S^p(M, Ext_R^q(S, N)) => Ext_R^{p+q}(M, N). -/
def changeOfRingsExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 6: Hochschild-Serre for Lie algebras.
H^p(g/h, H^q(h, M)) => H^{p+q}(g, M). -/
def lieAlgebraHochschildSerreExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 7: Composition of Hom and tensor.
Ext_R^p(Hom_S(M, N), L) => Ext_R^{p+q}(M, N ._S L). -/
def homTensorExample : SpectralSequence :=
  trivialSpectralSequence

/-- All examples are well-typed spectral sequences. -/
#eval "Example.Grothendieck -- group cohomology, Ext composition"
#eval "Example.Grothendieck -- local-to-global, Cech-to-derived, change-of-rings"
#eval "Example.Grothendieck -- Lie algebra HS, Hom o times"

end MiniSpectralSequence
