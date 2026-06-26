import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

/-
# Serre Spectral Sequence

The Serre spectral sequence for a Serre fibration F → E → B:
E_2^{p,q} = H^p(B, H^q(F)) ⇒ H^{p+q}(E).

For homology:
E^2_{p,q} = H_p(B, H_q(F)) ⇒ H_{p+q}(E).

Key features:
- The edge homomorphism H^*(B) → H^*(E) is induced by the projection.
- The transgression: d_n : E_n^{0,n-1} → E_n^{n,0}.
- The cohomology Serre spectral sequence is a spectral sequence
  of algebras (cup product).
- The homology Serre spectral sequence is a spectral sequence
  of coalgebras.
- The Kudo-Araki transgression theorem for Steenrod operations.
- The Serre exact sequence for low degrees.
- The Whitehead exact sequence.
- The Hurewicz theorem in the Serre spectral sequence.
- Applications to homotopy groups of spheres.
- The Eilenberg-MacLane space computation.
- The Postnikov tower spectral sequence.
- The homology of loop spaces via the Serre spectral sequence.
- The path-loop fibration:
  E_2 = H^*(B, H^*(\Omega B)) ⇒ H^*(pt) = k.
- The cohomology of classifying spaces.
- The Borel-Hirzebruch theorem on characteristic classes.
-)

end MiniSpectralSequence
