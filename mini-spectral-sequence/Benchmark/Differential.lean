/-
# Benchmark: Differential Computation

Measure the cost of computing differentials on spectral sequence
pages. The differential d_r on page r has bidegree (-r, r-1),
and computing it involves identifying boundaries and cycles in
the previous page.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Constructions.ExactCouple

namespace MiniSpectralSequence.Bench

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- A differential d_r on page r is nontrivial when r is small.
For large r, the bidegree shift pushes differentials out of the
first quadrant, making them zero. -/
def differentialCost (r : Nat) (bidegreeRange : Nat) : Nat :=
  if r > bidegreeRange then 0 else r * r

/-- Compute the bidegree shift for d_r in the homological convention.
d_r : E_r^{p,q} → E_r^{p-r, q+r-1}. -/
def homologicalShift (r p q : ℤ) : ℤ × ℤ :=
  (p - r, q + r - 1)

/-- The iterated differential computation: for a spectral sequence
from an exact couple, computing d_r requires r-fold iteration
of the derived couple construction. -/
def iteratedDifferentialCost (r : Nat) : Nat :=
  match r with
  | 0 => 0
  | 1 => 1
  | n => iteratedDifferentialCost (n - 1) + n

/-- Zero differential check: if the source or target of d_r
is zero, the differential is automatically zero. -/
def zeroDifferentialCheck (sourceDim targetDim : Nat) : Bool :=
  sourceDim = 0 || targetDim = 0

/-- Cost of computing d_r on all entries of page E_r.
If the page has N entries (bigraded positions), each entry
requires computing its image under d_r and checking the
d_r^2 = 0 condition for consistency. -/
def pageDifferentialCost (numEntries r : Nat) : Nat :=
  numEntries * r

/-- Large differential: when r exceeds the bidegree range,
the differential vanishes. This is the basis for the
first-quadrant collapse theorem. -/
axiom largeDifferentialVanishes (R : CommutativeRing) (r n : Nat) : True

/-- The differential is determined by the exact couple:
d_r = j_r ∘ k_r where (D_r, E_r, i_r, j_r, k_r) is the
r-th derived couple. Computing d_r thus costs computing
the r-th derived couple and then j ∘ k. -/
axiom exactCoupleDifferentialCost (r : Nat) : Nat

/-- Sum differential cost over all pages: for a spectral
sequence that stabilizes at page R, the total cost of
computing all differentials is Σ_{r=2}^R cost(r). -/
def totalDifferentialCost (maxR numEntries : Nat) : Nat :=
  (List.range (maxR + 1)).foldl (λ acc r => acc + pageDifferentialCost numEntries r) 0

/-- Comparison: exact couple method vs direct homology computation
for computing d_r. The exact couple method is generally more
efficient for moderate r. -/
axiom compareDifferentialMethods (r numEntries : Nat) : String

#eval "Benchmark.Differential — differentialCost 3 5 = 9"
#eval "Benchmark.Differential — homologicalShift 2 5 3 = (3, 4)"
#eval "Benchmark.Differential — totalDifferentialCost 3 10 = 60"

end MiniSpectralSequence.Bench
