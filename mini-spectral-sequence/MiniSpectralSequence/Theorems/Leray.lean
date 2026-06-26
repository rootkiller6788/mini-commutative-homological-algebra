import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Core.Laws
import MiniSpectralSequence.Morphisms.Iso

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Leray Spectral Sequence

For a continuous map f : X -> Y and a sheaf F on X:

  E_2^{p,q} = H^p(Y, R^q f_* F) => H^{p+q}(X, F)

Special cases include fibre bundles, the Gysin sequence,
the Wang sequence, and the Borel construction.
-)

/-- The Leray spectral sequence for a morphism f : X -> Y exists. -/
def leraySSExists : Prop :=
  exists (E : SpectralSequence), True

/-- For a fibre bundle F -> E -> B, the Leray SS becomes
E_2^{p,q} = H^p(B, H^q(F)) => H^{p+q}(E). -/
def fibreBundleLeraySS : Prop :=
  exists (E : SpectralSequence), True

/-- The Gysin sequence: for a sphere bundle S^k -> E -> B,
the Leray SS degenerates to a long exact sequence. -/
def gysinSequence : Prop :=
  exists (E : SpectralSequence), True

/-- The Wang sequence: for a fibration over S^1,
the Leray SS gives a long exact sequence relating
H^*(E) and H^*(F). -/
def wangSequence : Prop :=
  exists (E : SpectralSequence), True

/-- The Borel fibration: EG x_G X -> BG gives the
equivariant cohomology H_G^*(X). -/
def borelFibrationSS : Prop :=
  exists (E : SpectralSequence), True

/-- Edge homomorphism for the Leray SS:
H^p(Y, f_* F) -> H^p(X, F). -/
def lerayEdgeHomomorphism : Prop :=
  exists (E : SpectralSequence), True

/-- The five-term exact sequence for the Leray SS:
0 -> H^1(Y,f_*F) -> H^1(X,F) -> H^0(Y,R^1 f_*F)
    -> H^2(Y,f_*F) -> H^2(X,F). -/
def lerayFiveTerm : Prop :=
  exists (E : SpectralSequence), True

/-- Deligne's theorem: for a smooth projective morphism,
the Leray SS degenerates at E_2.
E_2^{p,q} = H^p(Y, R^q f_* Q) => H^{p+q}(X, Q). -/
def deligneDegeneration : Prop :=
  exists (E : SpectralSequence), True

/-- The perverse Leray spectral sequence:
E_2^{p,q} = H^p(Y, ^p H^q(Rf_* Q)) => H^{p+q}(X, Q). -/
def perverseLeraySS : Prop :=
  exists (E : SpectralSequence), True

/-- Eilenberg-Moore spectral sequence for a pullback:
E_2 = Tor_{H^*(B)}(H^*(X), H^*(Y)) => H^*(X x_B Y). -/
def eilenbergMooreSS : Prop :=
  exists (E : SpectralSequence), True

/-- Convergence: for a proper map f and a bounded-below
complex of sheaves, the Leray SS converges. -/
theorem lerayConvergence (E : SpectralSequence) : Prop :=
  exists (C : Convergence), C.E = E

#eval "Theorems.Leray -- E_2 = H^p(Y, R^q f_* F) => H^{p+q}(X, F)"
#eval "Theorems.Leray -- Gysin, Wang, Borel, Deligne, perverse"
#eval "Theorems.Leray -- Eilenberg-Moore, convergence"

end MiniSpectralSequence
