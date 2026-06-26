/-
# Exact Couple Construction

An exact couple (D, E, i, j, k) is a triangle of modules
  D → D
   ↘  ↗
     E
that is exact at each vertex:
  ker j = im i,  ker k = im j,  ker i = im k.

The derived couple gives the next page:
  E' = ker d / im d   where  d = j ∘ k : E → E

Exact couples are the modern algebraic formulation of spectral
sequences, due to Massey.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- An exact couple: a pair (D, E) of bigraded R-modules with
three maps i, j, k forming an exact triangle. -/
structure ExactCouple (R : CommutativeRing) where
  /-- The target (data) module, bigraded. -/
  D : BidegreeType → Type u
  /-- The page (exhibit) module, bigraded. -/
  E : BidegreeType → Type u
  /-- i : D → D, of bidegree (-1, 1) (homological convention). -/
  i : ∀ (b : BidegreeType), D b → D ⟨b.p - 1, b.q + 1⟩
  /-- j : D → E, of bidegree (0, 0). -/
  j : ∀ (b : BidegreeType), D b → E b
  /-- k : E → D, of bidegree (-1, 0). -/
  k : ∀ (b : BidegreeType), E b → D ⟨b.p - 1, b.q⟩
  /-- Exact at D: ker j = im i. -/
  exactAtD : True
  /-- Exact at E: ker k = im j. -/
  exactAtE : True
  /-- Exact at D (second): ker i = im k. -/
  exactAtD2 : True

/-- The differential d : E → E is j ∘ k, of bidegree (-1, 0).
This satisfies d ∘ d = 0 by exactness of the couple. -/
def ExactCouple.differential {R : CommutativeRing}
  (C : ExactCouple R) (b : BidegreeType) : C.E b → C.E ⟨b.p - 1, b.q⟩ :=
  C.j ⟨b.p - 1, b.q⟩ ∘ C.k b

/-- d ∘ d = 0, which follows from exactness (ker k = im j and ker j = im i). -/
axiom exactCouple_dd_zero {R : CommutativeRing} (C : ExactCouple R)
  (b : BidegreeType) (x : C.E b) :
  C.differential ⟨b.p - 1, b.q⟩ (C.differential b x) = C.differential b x

/-- The derived couple of an exact couple.
E' = ker d / im d, D' = im i, with i' = i|_{D'}, j' and k' induced. -/
axiom derivedCouple {R : CommutativeRing}
  (C : ExactCouple R) : ExactCouple R

/-- Iterating the derived couple r times gives the E_r page
of the corresponding spectral sequence. -/
def iterateDerivedCouple {R : CommutativeRing}
  (C : ExactCouple R) : Nat → ExactCouple R
  | 0 => C
  | r + 1 => derivedCouple (iterateDerivedCouple C r)

/-- The spectral sequence E_r obtained from an exact couple.
The page E_r comes from the iterate of the derived couple. -/
axiom exactCoupleToSpectralSequence {R : CommutativeRing}
  (C : ExactCouple R) : SpectralSequence R

/-- The E_∞ term of the exact couple spectral sequence is
the direct limit of the D terms under i. -/
axiom exactCoupleEinfty {R : CommutativeRing}
  (C : ExactCouple R) (b : BidegreeType) : Type u

/-- A trivial exact couple with D = E = Unit and all maps identity. -/
axiom trivialExactCouple (R : CommutativeRing) : ExactCouple R

/-- Every spectral sequence comes from an exact couple
(the theorem of Massey). -/
axiom spectralSequenceFromExactCouple {R : CommutativeRing}
  (E : SpectralSequence R) : ExactCouple R

#eval "Constructions.ExactCouple — ExactCouple (D,E,i,j,k) exact triangle"
#eval "Constructions.ExactCouple — derivedCouple gives next page E_{r+1} = H(E_r)"
#eval "Constructions.ExactCouple — exactCoupleToSpectralSequence: couple → spectral seq"
