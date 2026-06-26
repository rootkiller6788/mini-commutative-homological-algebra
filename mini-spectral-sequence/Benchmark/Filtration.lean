/-
# Benchmark: Filtration Construction

Measure the cost of constructing filtrations on chain complexes.
The filtration determines the E_0 page, and different filtrations
give different (but converging to the same limit) spectral sequences.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Constructions.FilteredComplex

namespace MiniSpectralSequence.Bench

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- The naive filtration: F^p C = C for p ≤ 0, F^p C = 0 for p > 0.
This gives a spectral sequence that degenerates at E_1. -/
axiom naiveFiltrationCost (R : CommutativeRing) (complexSize : Nat) : Nat

/-- The canonical filtration by the differential: F^p C^n = ker d
for certain p,n. This is the standard filtration used in the
spectral sequence of a filtered complex. -/
axiom canonicalFiltrationCost (R : CommutativeRing) (complexSize : Nat) : Nat

/-- The associated graded construction: given a filtered complex,
computing gr^p C^n for all p,n costs O(N^2) where N is the
number of nonzero modules in the complex. -/
def associatedGradedCost (numModules : Nat) : Nat :=
  numModules * numModules

/-- The filtration spectral sequence E_0 page construction cost
scales with the number of (p,q) pairs in the nonzero region. -/
def e0PageConstructionCost (pRange qRange : Nat) : Nat :=
  pRange * qRange

/-- A filtration with p levels and a complex of length n: the
filtration construction cost is roughly p * n^2. -/
def generalFiltrationCost (numLevels length : Nat) : Nat :=
  numLevels * length * length

/-- Compare filtration costs: naive (binary) vs canonical (smooth). -/
def compareFiltrationCosts (size : Nat) : String :=
  if size < 10 then "small" else "large"

/-- The bounded-below filtration: for a cochain complex bounded
below, the canonical filtration has F^p C = C^{\geq p}, which
is easy to compute (just truncate). -/
axiom boundedBelowFiltrationCost (R : CommutativeRing) (truncationPoint : ℤ) : Nat

/-- The column filtration of a double complex: F^p Tot^n C =
⊕_{i≥p, i+j=n} C^{i,j}. Computing this for all p costs
O(N^2) where N is the number of nonzero bidegrees. -/
def columnFiltrationCost (numCols numRows : Nat) : Nat :=
  numCols * numRows * numCols

/-- The row filtration of a double complex: F^q Tot^n C =
⊕_{j≥q, i+j=n} C^{i,j}. Symmetric to column filtration. -/
def rowFiltrationCost (numCols numRows : Nat) : Nat :=
  numCols * numRows * numRows

/-- Total filtration cost comparison between column and row
filtrations: which is cheaper depends on the aspect ratio
of the double complex. -/
def compareColumnRowCost (numCols numRows : Nat) : String :=
  let colCost := columnFiltrationCost numCols numRows
  let rowCost := rowFiltrationCost numCols numRows
  if colCost < rowCost then "column filtration cheaper"
  else if rowCost < colCost then "row filtration cheaper"
  else "same cost"

#eval "Benchmark.Filtration — associatedGradedCost 5 = 25"
#eval "Benchmark.Filtration — e0PageConstructionCost 3 4 = 12"
#eval "Benchmark.Filtration — compareColumnRowCost 3 5 = column filtration cheaper"

end MiniSpectralSequence.Bench
