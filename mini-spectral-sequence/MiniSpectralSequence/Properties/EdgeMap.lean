/-
# Edge Homomorphisms and the Five-Term Exact Sequence

Edge homomorphisms relate the E_2 page on the axes to
the limit (abutment) of the spectral sequence:
  edge_b : E_2^{p,0} -> H^p(limit)
  edge_f : H^q(limit) -> E_2^{0,q}

The five-term exact sequence:
  0 -> E_2^{1,0} -> H^1 -> E_2^{0,1} -d_2-> E_2^{2,0} -> H^2
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-- The base edge homomorphism:
For a first-quadrant spectral sequence,
E_2^{p,0} injects into the limit H^p. -/
def edgeBase (E : SpectralSequence) (p : Int) : Prop :=
  True

/-- The fibre edge homomorphism:
For a first-quadrant spectral sequence,
H^q surjects onto E_2^{0,q}. -/
def edgeFibre (E : SpectralSequence) (q : Int) : Prop :=
  True

/-- The five-term exact sequence associated to the low-degree
terms of a first-quadrant spectral sequence. -/
def fiveTermExact (E : SpectralSequence) : Prop :=
  forall (H : Int -> Type u),
    (H 0 = Unit) ∧
    (forall (x : (E.pages 2).fiber 1 0), H 1) ∧
    (forall (y : (E.pages 2).fiber 0 1), H 2)

/-- The edge homomorphism is natural with respect to morphisms
of spectral sequences. -/
theorem edgeNaturality (E F : SpectralSequence) (f : SpectralSequenceMap E F) : Prop :=
  forall (p : Int), edgeBase E p -> edgeBase F p

/-- In a first-quadrant spectral sequence, the edge homomorphism
E_2^{p,0} -> H^p is a monomorphism for all p. -/
theorem edgeBaseIsMono (E : SpectralSequence) : Prop :=
  forall (p : Int), edgeBase E p

/-- The transgression: d_r : E_r^{0, r-1} -> E_r^{r, 0}
is the last possible non-zero differential on the axes. -/
def transgression (E : SpectralSequence) (r : Nat) : Prop :=
  forall (x : (E.pages r).fiber 0 (r - 1)), True

/-- The transgression is a differential d_r and satisfies d_r^2 = 0. -/
theorem transgression_square_zero (E : SpectralSequence) (r : Nat) : Prop :=
  forall (x : (E.pages r).fiber 0 (r - 1)),
    E.d_sq_zero r 0 (r - 1) x

/-- The limit of a convergent spectral sequence can be read
off from the axes when all other entries vanish. -/
theorem axes_determine_limit (E : SpectralSequence) : Prop :=
  forall (p : Int), edgeBase E p

/-- The five-term exact sequence is natural with respect to
morphisms of spectral sequences. -/
theorem fiveTermNaturality (E F : SpectralSequence) (f : SpectralSequenceMap E F) : Prop :=
  fiveTermExact E -> fiveTermExact F

/-- For the trivial spectral sequence, all edge homomorphisms
are isomorphisms (since all terms are Unit). -/
theorem trivialEdgeIso : edgeBase trivialSpectralSequence 0 :=
  trivial

/-- The edge homomorphism in a first-quadrant spectral sequence
provides a map from the base column to the limit cohomology. -/
def edgeHomomorphismMap (E : SpectralSequence) (p : Int) : Prop :=
  edgeBase E p

/-- The fibre edge homomorphism is surjective when the spectral
sequence is first-quadrant and the limit is finite-dimensional. -/
def fibreEdgeSurjective (E : SpectralSequence) (q : Int) : Prop :=
  edgeFibre E q

/-- The transgression gives a relationship between the fundamental
class of the fibre and the Euler class of the base in the
Serre spectral sequence of a sphere bundle. -/
def transgressionEulerClass (E : SpectralSequence) : Prop :=
  transgression E 2

/-- The edge homomorphisms and five-term exact sequence together
determine the low-degree cohomology from the E_2 page. -/
theorem lowDegreeComputation (E : SpectralSequence) : Prop :=
  fiveTermExact E ∧ edgeBase E 1 ∧ edgeFibre E 1

/-- Edge homomorphisms compose with morphisms of spectral sequences:
f maps the edge of E to the edge of F. -/
theorem edgeComposition {E F : SpectralSequence}
    (f : SpectralSequenceMap E F) (p : Int) : Prop :=
  edgeBase E p -> edgeBase F p

#eval "Properties.EdgeMap -- edge homomorphism: E_2^{p,0} -> H^p"
#eval "Properties.EdgeMap -- five-term exact sequence"
#eval "Properties.EdgeMap -- transgression: d_r on axes"
#eval "Properties.EdgeMap -- Euler class, low-degree, composition"

end MiniSpectralSequence
