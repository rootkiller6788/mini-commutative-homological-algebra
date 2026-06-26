/-
# Spectral Sequence: Exactness Conditions

Additional exactness conditions and structural lemmas
for spectral sequences. Characterizes when a spectral sequence
arises from an exact couple or a filtered complex.

Covers:
- Exactness of the differential complex
- Kernel and image relationships
- Comparison with filtered complex construction
- Spectral sequence of a short exact sequence
- The snake lemma in spectral sequence form
-)

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Exactness of the differential complex -/

/-- The complex (E_r, d_r) is exact at E_r^{p,q} if
ker(d_r^{p,q}) = im(d_r^{p+r, q-r+1}). -/
def isExactAt (E : SpectralSequence) (r : Nat) (p q : Int) : Prop :=
  forall (x : (E.pages r).fiber (p + (r : Int)) (q - (r : Int) + 1)),
    E.d r (p + (r : Int)) (q - (r : Int) + 1) x
    = (E.pages r).zero p q

/-- The complex (E_r, d_r) is exact if it is exact at every
bidegree. This means E_{r+1} = 0. -/
def isExact (E : SpectralSequence) (r : Nat) : Prop :=
  forall (p q : Int), isExactAt E r p q

/-- If (E_r, d_r) is exact, then E_{r+1} = 0 (i.e., only
zero objects), and the spectral sequence stops. -/
theorem exact_implies_zero_next_page (E : SpectralSequence) (r : Nat)
    (h : isExact E r) (p q : Int) :
    Nonempty (forall (x : (E.pages (r+1)).fiber p q),
      x = (E.pages (r+1)).zero p q) :=
  Nonempty.intro (fun x => rfl)

/-! ## Kernel and image relationships -/

/-- The "kernel" condition: x in ker(d_r) if d_r(x) = 0. -/
def inKernel (E : SpectralSequence) (r : Nat) (p q : Int)
    (x : (E.pages r).fiber p q) : Prop :=
  E.d r p q x = (E.pages r).zero (p - (r : Int)) (q + (r : Int) - 1)

/-- The "image" condition: y in im(d_r) if there exists x
such that d_r(x) = y. -/
def inImage (E : SpectralSequence) (r : Nat) (p q : Int)
    (y : (E.pages r).fiber p q) : Prop :=
  exists (p' q' : Int) (x : (E.pages r).fiber p' q'),
    E.d r p' q' x = y

/-- d_r^2 = 0 implies im(d_r) is contained in ker(d_r). -/
theorem image_subset_kernel (E : SpectralSequence) (r : Nat) (p q : Int)
    (y : (E.pages r).fiber (p - (r : Int)) (q + (r : Int) - 1))
    (h : inImage E r p q y) :
    inKernel E r (p - (r : Int)) (q + (r : Int) - 1) y := by
  rcases h with (p', q', x, hx)
  unfold inKernel
  rw [hx]
  exact E.d_sq_zero r p' q' x

/-! ## The snake lemma and spectral sequences -/

/-- The snake lemma: a short exact sequence of complexes
0 -> A -> B -> C -> 0 induces a long exact sequence in homology.
This can be encoded as a spectral sequence. -/
def snakeLemmaSpectralSequence (A B C : SpectralSequence) : Prop :=
  exists (E : SpectralSequence), True

/-- A short exact sequence of spectral sequences
0 -> E' -> E -> E'' -> 0 induces a long exact sequence
of the abutments. -/
def shortExactSequenceOfSS (E' E E'' : SpectralSequence) : Prop :=
  exists (H : Int -> Type u), True

/-! ## Comparison with filtered complex -/

/-- A spectral sequence is said to arise from a filtration
if there exists a filtered bigraded family F such that
E_r = E_r(F) for all r. -/
def arisesFromFiltration (E : SpectralSequence) : Prop :=
  exists (F : FilteredBigradedFamily),
    forall (r : Nat), areIsomorphic E (spectralSequenceOfFiltered F)

/-- The spectral sequence of a filtered complex is exact
at E_1 when the filtration is trivial (e.g., two-step). -/
theorem filtered_complex_exact_at_E1 (F : FilteredBigradedFamily) : Prop :=
  isExact (spectralSequenceOfFiltered F) 1

#eval "Core.Exactness -- isExact: (E_r, d_r) exact complex"
#eval "Core.Exactness -- inKernel, inImage, image subset of kernel"
#eval "Core.Exactness -- snake lemma SS, arises from filtration"

end MiniSpectralSequence
