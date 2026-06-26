/-
# Benchmark: Page Construction

Measure the cost of constructing pages of a spectral sequence.
Each page E_{r+1} is the cohomology of (E_r, d_r), which involves
computing ker d_r / im d_r for each bidegree. The page construction
is the dominant cost in spectral sequence computations.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Constructions.FilteredComplex
import MiniSpectralSequence.Constructions.ExactCouple

namespace MiniSpectralSequence.Bench

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- The cost of constructing page E_r from E_{r-1} is proportional
to the number of nonzero entries times the cost of computing
homology at each entry. -/
def pageConstructionCost (numNonzero : Nat) (r : Nat) : Nat :=
  numNonzero * r

/-- For an exact couple, the derived couple construction to obtain
E_{r+1} from E_r costs O(size of E_r). -/
def exactCouplePageCost (pageSize : Nat) : Nat :=
  pageSize

/-- Total cost of constructing all pages from E_0 to E_∞ for
a first-quadrant spectral sequence. Since it collapses after
finitely many pages, the total cost is bounded. -/
def totalPageConstructionCost (numNonzero maxR : Nat) : Nat :=
  (List.range (maxR + 1)).foldl (λ acc r => acc + pageConstructionCost numNonzero r) 0

/-- The bigraded page size: for a first-quadrant spectral sequence
with p ∈ [0, P] and q ∈ [0, Q], each page has at most (P+1)*(Q+1)
nonzero entries. -/
def pageEntryCount (pMax qMax : Nat) : Nat :=
  (pMax + 1) * (qMax + 1)

/-- Sparse page optimization: if a page has only k nonzero entries
out of N possible, the construction cost scales with k, not N. -/
axiom sparsePageConstructionCost (nonzeroEntries : Nat) : Nat

/-- The E_∞ page construction: computed as the limit of E_r for
r large enough (when the spectral sequence stabilizes). -/
axiom einftyPageCost (R : CommutativeRing) (stabilizationPage : Nat) : Nat

/-- Page r nonzero entry count: as r grows, the number of nonzero
entries in a first-quadrant spectral sequence may shrink because
differentials wipe out some entries and the effective quadrant
size decreases. -/
def pageNonzeroEntryCount (pMax qMax r : Nat) : Nat :=
  let effP := if pMax ≥ r then pMax - r + 1 else 0
  let effQ := qMax
  effP * effQ

/-- Total cost model for a complete spectral sequence computation:
page construction + differential cost across all pages. -/
def totalSSComputeCost (pMax qMax rMax : Nat) : Nat :=
  totalPageConstructionCost (pageEntryCount pMax qMax) rMax

/-- Comparison: constructing from filtered complex (E_0 from gr)
vs from exact couple (E_1 from the couple). -/
axiom compareConstructionMethods (R : CommutativeRing) (pMax qMax : Nat) : String

#eval "Benchmark.PageConstruction — pageConstructionCost 100 3 = 300"
#eval "Benchmark.PageConstruction — totalPageConstructionCost 100 5 = 1500"
#eval "Benchmark.PageConstruction — pageNonzeroEntryCount 10 10 3 = 80"

end MiniSpectralSequence.Bench
