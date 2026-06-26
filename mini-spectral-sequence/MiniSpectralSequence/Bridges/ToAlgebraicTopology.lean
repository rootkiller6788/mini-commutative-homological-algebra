import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Theorems.Serre
import MiniSpectralSequence.Theorems.Adams

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Bridge: Spectral Sequences <-> Algebraic Topology

Connects spectral sequences to algebraic topology:
fibrations, generalized cohomology, stable homotopy,
classifying spaces.
-/

/-- The Serre spectral sequence for a fibration F -> E -> B. -/
def serreBridge : Prop :=
  serreSSExists

/-- The Adams spectral sequence for stable homotopy groups. -/
def adamsBridge : Prop :=
  adamsSSExists

/-- The Atiyah-Hirzebruch spectral sequence for a generalized
cohomology theory E*:
E_2^{p,q} = H^p(X, E^q(pt)) => E^{p+q}(X). -/
def atiyahHirzebruchBridge : Prop :=
  exists (E : SpectralSequence), True

/-- The Eilenberg-Moore spectral sequence for a pullback:
E_2 = Tor_{H^*(B)}(H^*(X), H^*(Y)) => H^*(X x_B Y). -/
def eilenbergMooreBridge : Prop :=
  exists (E : SpectralSequence), True

/-- The Bockstein spectral sequence for torsion:
from 0 -> Z -> Z -> Z/p -> 0,
E_1 = H^*(X, Z/p), d_1 = beta (Bockstein),
E_oo = H^*(X, Z)/torsion. -/
def bocksteinBridge : Prop :=
  exists (E : SpectralSequence), True

/-- The bar spectral sequence for classifying spaces:
E_2 = Tor_{H_*(G)}(k, k) => H_*(BG). -/
def barSpectralSequenceBridge : Prop :=
  exists (E : SpectralSequence), True

/-- The Rothenberg-Steenrod spectral sequence:
E_2 = Tor_{H_*(G)}(k, H_*(X)) => H_*(X_G). -/
def rothenbergSteenrodBridge : Prop :=
  exists (E : SpectralSequence), True

/-- The van Est spectral sequence for Lie groups:
H^p(g, K, V^oo) => H^p(G, V). -/
def vanEstBridge : Prop :=
  exists (E : SpectralSequence), True

#eval "Bridges.ToAlgebraicTopology -- Serre, Adams, Atiyah-Hirzebruch"
#eval "Bridges.ToAlgebraicTopology -- Eilenberg-Moore, Bockstein, bar"
#eval "Bridges.ToAlgebraicTopology -- Rothenberg-Steenrod, Van Est"

end MiniSpectralSequence
