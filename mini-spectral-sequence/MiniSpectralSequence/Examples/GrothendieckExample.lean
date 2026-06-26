import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

/-
# Grothendieck Example: Composition of Derived Functors

Concrete instances of the Grothendieck spectral sequence:
- Group cohomology: H^p(G, H^q(N, M)) ⇒ H^{p+q}(G, M)
  for a normal subgroup N ⊲ G with M a G-module.
- Sheaf cohomology and direct image: the Leray case.
- The Ext spectral sequence: Ext^p_B(M, Ext^q_A(N, L)) ⇒ Ext^{p+q}_A(M ⊗_B N, L).
- The Cech-to-derived functor spectral sequence.
- The local-to-global Ext: H^p(X, Ext^q_{O_X}(F, G)) ⇒ Ext^{p+q}_{O_X}(F, G).
- The Hochschild-Serre spectral sequence for Lie algebras.
- The spectral sequence for the composition of Hom and ⊗.
- The change-of-rings spectral sequence.
-)

end MiniSpectralSequence
