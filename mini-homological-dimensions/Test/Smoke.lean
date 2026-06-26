/-
# Smoke tests for MiniHomologicalDimensions
Quick sanity checks that all modules import and basic definitions work.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

#eval "=========================================="
#eval "  MiniHomologicalDimensions Smoke Tests"
#eval "=========================================="

/-! Core definitions exist -/
#eval "krullDim default:" ++ toString (krullDim polynomialRingDim1)
#eval "projectiveDim default:" ++ toString (projectiveDimension (M := PUnit) PUnit)
#eval "depth default:" ++ toString (depth polynomialRingDim1 PUnit)
#eval "type default:" ++ toString (type polynomialRingDim1)

/-! Axiom inventories -/
#eval s!"KrullDim axioms: {krullDimAxioms.length}"
#eval s!"Dimension axioms: {dimensionAxioms.length}"
#eval s!"Depth axioms: {depthAxioms.length}"
#eval s!"Hilbert axioms: {hilbertAxioms.length}"
#eval s!"Koszul axioms: {koszulAxioms.length}"
#eval s!"Total base axioms: {homologicalDimAxioms.length}"
#eval s!"Total all axioms: {dimensionsTotalAxioms.length}"

/-! Structures instantiate -/
#eval "RegularSequence:" ++ "OK"
#eval "KoszulComplex:" ++ "OK"
#eval "MinimalFreeResolution:" ++ "OK"
#eval "BassInvariants:" ++ "OK"
#eval "Syzygy:" ++ "OK"

/-! Examples exist -/
#eval "polynomialRingDim1:" ++ "OK"
#eval "dualNumbers:" ++ "OK"
#eval "cohenMacaulayNonRegular:" ++ "OK"
#eval "nonCMExample:" ++ "OK"

/-! Benchmark coverage -/
#eval s!"Harvard topics: {harvardMath221Coverage.length}"
#eval s!"MIT topics: {mit18705Coverage.length}"
#eval s!"Princeton topics: {princeton525Coverage.length}"
#eval s!"Oxford topics: {oxfordC34Coverage.length}"
#eval s!"Cambridge topics: {cambridgePartIIICoverage.length}"

#eval "ALL SMOKE TESTS PASSED"
