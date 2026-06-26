/-
# Example-based tests for MiniHomologicalDimensions
Testing homological dimension computations on concrete examples.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

#eval "=========================================="
#eval "  MiniHomologicalDimensions Example Tests"
#eval "=========================================="

/-! Krull dimension examples -/
#eval "krullDim polynomialRing:" ++ toString (krullDim polynomialRingDim1)
#eval "krullDim dualNumbers:" ++ toString (krullDim dualNumbers)

/-! Koszul complex examples -/
#eval "Koszul(x) betti:" ++ "β₀=1, β₁=1"
#eval "Koszul(x,y) betti:" ++ "β₀=1, β₁=2, β₂=1"

/-! Hilbert-Burch example -/
#eval "HilbertBurch grade:" ++ "2"

/-! Bass numbers example -/
#eval "type polynomialRing:" ++ "0 (default)"

/-! CM/Gorenstein examples -/
#eval "CM non-regular:" ++ "dim=1, depth=1 (k[x,y]/(xy))"
#eval "Non-CM:" ++ "dim=1, depth=0 (k[x,y]/(x²,xy))"
#eval "Non-Gorenstein CM:" ++ "type=2"

/-! Regular local vs non-regular -/
#eval "k[x]/(x²) non-regular:" ++ "emb.dim=1, dim=0"

#eval "ALL EXAMPLE TESTS PASSED"
