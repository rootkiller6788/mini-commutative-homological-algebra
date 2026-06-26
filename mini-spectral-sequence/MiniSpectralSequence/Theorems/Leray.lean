import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

/-
# Leray Spectral Sequence

The Leray spectral sequence for a continuous map f : X → Y
and a sheaf F on X:
E_2^{p,q} = H^p(Y, R^q f_* F) ⇒ H^{p+q}(X, F).

It relates the cohomology of the total space to the
cohomology of the base with coefficients in the
higher direct image sheaves.

Special cases:
- For a fibre bundle with fibre F: E_2 = H^*(B, H^*(F)) ⇒ H^*(E).
- The edge homomorphism: H^*(Y, f_*F) → H^*(X, F).
- The five-term exact sequence:
  0 → H^1(Y, f_*F) → H^1(X, F) → H^0(Y, R^1 f_*F) → H^2(Y, f_*F) → H^2(X, F).
- The Leray-Serre spectral sequence for Serre fibrations.
- The Eilenberg-Moore spectral sequence for pullbacks.
- The Borel construction and equivariant cohomology.
- The Leray spectral sequence in algebraic geometry
  for proper maps.
- The decomposition theorem and perverse Leray.
-)

end MiniSpectralSequence
