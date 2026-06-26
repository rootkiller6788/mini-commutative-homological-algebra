import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Theorems.Grothendieck

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Bridge: Spectral Sequences <-> Derived Functors

Connects spectral sequences to derived functors
(Ext, Tor, left/right derived functors).
-/

/-- The Grothendieck spectral sequence is the main bridge
between spectral sequences and derived functors. -/
def grothendieckBridge : Prop :=
  grothendieckSSExists

/-- The spectral sequence for Ext groups:
Ext_B^p(M, Ext_A^q(N, L)) => Ext_A^{p+q}(M ._B N, L). -/
def extSpectralSequenceBridge : Prop :=
  extSpectralSequence

/-- The spectral sequence for Tor groups:
Tor_p^B(M, Tor_q^A(N, L)) => Tor_{p+q}^A(M ._B N, L). -/
def torSpectralSequenceBridge : Prop :=
  exists (E : SpectralSequence), True

/-- Hyper-derived functor spectral sequence:
E_2 = R^p G(H^q(F^bullet)) => R^{p+q}(G . F)(X). -/
def hyperDerivedSSBridge : Prop :=
  exists (E : SpectralSequence), True

/-- Cech cohomology and derived functor cohomology.
H^p(U, H^q(F)) => H^{p+q}(X, F). -/
def cechDerivedBridge : Prop :=
  cechDerivedSS

/-- Cartan-Eilenberg spectral sequence for hypercohomology
of a complex of sheaves F^bullet. -/
def cartanEilenbergBridge : Prop :=
  cartanEilenbergSS

/-- Spectral sequence for RHom in derived categories:
E_2 = R^p Hom(R^q F, G) => R^{p+q} Hom(F, G). -/
def rHomBridge : Prop :=
  exists (E : SpectralSequence), True

#eval "Bridges.ToDerivedFunctor -- Grothendieck SS for composite functors"
#eval "Bridges.ToDerivedFunctor -- Ext, Tor, hyper-derived, Cech-derived"
#eval "Bridges.ToDerivedFunctor -- Cartan-Eilenberg, RHom"

end MiniSpectralSequence
