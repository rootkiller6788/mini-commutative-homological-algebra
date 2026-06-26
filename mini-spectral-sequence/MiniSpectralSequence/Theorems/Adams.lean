import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

/-
# Adams Spectral Sequence

The Adams spectral sequence computes stable homotopy groups
of a spectrum X from its cohomology as a module over the
Steenrod algebra A:
E_2^{s,t} = Ext_A^{s,t}(H^*(X), F_p) ⇒ π_{t-s}^S(X)_p^∧.

Key features:
- The Adams E_2-term is the cohomology of the Steenrod algebra.
- Convergence to the p-completed stable homotopy groups.
- The Adams differential: d_r : E_r^{s,t} → E_r^{s+r,t+r-1}.
- The Adams filtration on stable homotopy.
- The Adams vanishing line and the vanishing theorem.
- The May spectral sequence for computing Ext_A.
- The lambda algebra and its applications.
- The algebraic Atiyah-Hirzebruch spectral sequence.
- The Adams-Novikov spectral sequence based on MU or BP.
- The chromatic spectral sequence.
- Change-of-rings isomorphism.
- The algebraic Steenrod algebra.
- The Adams spectral sequence for modules over a
  Hopf algebroid.
- The motivic Adams spectral sequence.
- The equivariant Adams spectral sequence.
- The classical Adams E_2-term for spheres.
- The Toda bracket and Adams differentials.
- The Adams edge and the Hurewicz homomorphism.
-)

end MiniSpectralSequence
