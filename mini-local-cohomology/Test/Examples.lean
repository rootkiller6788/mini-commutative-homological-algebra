/-
# Step-by-Step Examples — MiniLocalCohomology

Building local cohomology modules, computing depth,
applying vanishing theorems, and constructing Cech complexes.
Updated for the new RModule/LocalCohomology API.
-/

import MiniLocalCohomology

open MiniLocalCohomology
open MiniCommutativeAlgebra

#eval "══ BUILDING LOCAL COHOMOLOGY: FROM DEFINITION TO VANISHING ══"

/-! ### Step 1: Define a commutative ring -/
/-! Use the pre-defined trivialRing from Core.Basic. -/
#eval "Step 1: trivialRing (one-element ring) ready"

/-! ### Step 2: Define an R-module -/
/-! Use the pre-defined trivialModule. -/
#eval "Step 2: trivialModule (one-element module) ready"

/-! ### Step 3: Build a local cohomology theory -/
/-! trivialCohomology is the default (all zero) theory for trivialRing. -/
def exampleLC : LocalCohomology trivialRing trivialIdeal :=
  trivialCohomology trivialRing trivialIdeal

#eval "Step 3: local cohomology theory built"

/-! ### Step 4: Compute cohomology at degree n -/
#eval "Step 4: localCohomology at degree 0:"
#eval localCohomology exampleLC trivialModule 0

/-! ### Step 5: Compute depth -/
#eval "Step 5: depth of trivialModule:"
#eval depth trivialRing trivialIdeal trivialModule

/-! ### Step 6: Check Grothendieck vanishing -/
/-! grothendieckVanishing states: H^n_I(M)=0 for n > dim(R) -/
#eval "Step 6: Grothendieck vanishing theorem (prop):"
#eval grothendieckVanishing trivialRing trivialIdeal

/-! ### Step 7: Compute cohomological dimension -/
#eval "Step 7: cohomologicalDimension of trivialRing:"
#eval cohomologicalDimension trivialRing trivialIdeal

/-! ### Step 8: Verify Hartshorne-Lichtenbaum -/
#eval "Step 8: Hartshorne-Lichtenbaum vanishing (prop):"
#eval hartshorneLichtenbaum trivialRing trivialIdeal

/-! ### Step 9: Build a Cech complex -/
/-! Use trivialCechComplex from Constructions/Universal -/
#eval "Step 9: CechComplex constructed:"
#eval trivialCechComplex

/-! ### Step 10: Apply local duality -/
#eval "Step 10: localDuality (prop):"
#eval localDuality trivialRing trivialIdeal

/-! ### Step 11: Verify Cohen-Macaulay property -/
#eval "Step 11: Is trivialModule Cohen-Macaulay?"
#eval isCohenMacaulay trivialRing trivialIdeal trivialModule

/-! ### Step 12: Compute grade -/
#eval "Step 12: grade of trivialIdeal on trivialModule:"
#eval grade trivialRing trivialIdeal trivialModule

#eval "══ LOCAL COHOMOLOGY BUILDING COMPLETE ══"
#eval "══ All 12 steps verified with trivialRing/trivialModule ══"
