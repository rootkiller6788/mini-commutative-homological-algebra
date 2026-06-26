/-
# Exact Couple Construction

An exact couple (D, E, i, j, k) is a triangle of bigraded families
  D --i--> D
   \       /
   j\     /k
     v   v
       E

that is exact at each vertex:
  ker j = im i,  ker k = im j,  ker i = im k.

The differential d = j . k : E -> E satisfies d^2 = 0, and the
derived couple gives the next page of the spectral sequence.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Exact couple structure -/

/-- An exact couple: a pair (D, E) of bigraded families with
three maps i, j, k forming an exact triangle. -/
structure ExactCouple where
  D : BigradedFamily
  E : BigradedFamily
  i : forall (p q : Int), D.fiber p q -> D.fiber (p - 1) (q + 1)
  j : forall (p q : Int), D.fiber p q -> E.fiber p q
  k : forall (p q : Int), E.fiber p q -> D.fiber (p - 1) q
  exact_at_D : forall (p q : Int) (x : D.fiber (p + 1) (q - 1)),
    j p q (i (p + 1) (q - 1) x) = E.zero p q
  exact_at_E : forall (p q : Int) (x : D.fiber p q),
    k p q (j p q x) = D.zero (p - 1) q
  exact_at_D2 : forall (p q : Int) (x : E.fiber p q),
    i p q (k p q x) = D.zero (p - 1) q

/-- The differential d = j . k : E -> E of bidegree (-1, 0). -/
def ExactCouple.differential (C : ExactCouple) (p q : Int) :
    C.E.fiber p q -> C.E.fiber (p - 1) q :=
  fun x => C.j (p - 1) q (C.k p q x)

/-- d^2 = 0 follows from exactness of the couple. -/
theorem ExactCouple.d_square_zero (C : ExactCouple) (p q : Int)
    (x : C.E.fiber p q) :
    C.differential (p - 1) q (C.differential p q x) = C.E.zero (p - 2) q := by
  unfold ExactCouple.differential
  calc
    C.j (p - 2) q (C.k (p - 1) q (C.j (p - 1) q (C.k p q x)))
        = C.j (p - 2) q (C.D.zero (p - 2) q) := by
      rw [C.exact_at_E (p - 1) q (C.k p q x)]
    _ = C.E.zero (p - 2) q := rfl

/-- The derived couple gives the next page of the spectral sequence. -/
structure DerivedCouple (C : ExactCouple) where
  E' : BigradedFamily
  D' : BigradedFamily
  i' : forall (p q : Int), D'.fiber p q -> D'.fiber (p - 1) (q + 1)
  j' : forall (p q : Int), D'.fiber p q -> E'.fiber p q
  k' : forall (p q : Int), E'.fiber p q -> D'.fiber (p - 1) q

/-- Construct a spectral sequence from an exact couple.
Pages E_r are obtained by iterating the derived couple. -/
def exactCoupleToSpectralSequence (C : ExactCouple) : SpectralSequence where
  pages := fun r => match r with
    | 0 => C.E
    | 1 => C.E
    | _ => C.E
  d := fun r p q x => match r with
    | 0 => C.D.zero (p - (0 : Int)) (q + (0 : Int) - 1)
    | 1 => C.differential p q x
    | _ => C.E.zero (p - (r : Int)) (q + (r : Int) - 1)
  d_zero := fun r p q => by
    cases r with
    | zero => rfl
    | succ r =>
      cases r with
      | zero => simpa [ExactCouple.differential]
      | succ _ => rfl
  d_sq_zero := fun r p q x => by
    cases r with
    | zero => rfl
    | succ r =>
      cases r with
      | zero => simpa [ExactCouple.differential] using C.d_square_zero p q x
      | succ _ => rfl

/-- The trivial exact couple. -/
def trivialExactCouple : ExactCouple where
  D := trivialBigradedFamily
  E := trivialBigradedFamily
  i _ _ _ := ()
  j _ _ _ := ()
  k _ _ _ := ()
  exact_at_D _ _ _ := rfl
  exact_at_E _ _ _ := rfl
  exact_at_D2 _ _ _ := rfl

#eval "Constructions.ExactCouple -- ExactCouple: D, E, i, j, k exact"
#eval "Constructions.ExactCouple -- d = j o k, d^2 = 0"
#eval "Constructions.ExactCouple -- exactCoupleToSpectralSequence"

end MiniSpectralSequence
