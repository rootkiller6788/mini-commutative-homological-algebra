import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

/-
# Grothendieck Spectral Sequence

The Grothendieck spectral sequence computes the derived
functors of a composition. Given left-exact functors
F : A → B and G : B → C with F sending injectives to
G-acyclics, there is a spectral sequence:
E_2^{p,q} = (R^p G)(R^q F)(X) ⇒ R^{p+q}(G ∘ F)(X).

This is the most general form. Special cases include:
- The Hochschild-Serre spectral sequence (group cohomology).
- The Leray spectral sequence (sheaf cohomology).
- The Cartan-Eilenberg spectral sequence for hypercohomology.
- The Lyndon-Hochschild-Serre spectral sequence for
  group extensions.
- The change-of-rings spectral sequences.
- The base-change spectral sequence in algebraic geometry.
- The Grothendieck composite functor spectral sequence
  for Ext and Tor.
- The descent spectral sequence (Cech cohomology).
- The local-to-global Ext spectral sequence.
- The spectral sequence for the composition of
  Hom and tensor functors.
- The Grothendieck spectral sequence for sheaf cohomology
  and direct image.
- The spectral sequence for the composition of
  derived categories.
- The composite of derived functors in any abelian category
  with enough injectives.
-)

end MiniSpectralSequence
