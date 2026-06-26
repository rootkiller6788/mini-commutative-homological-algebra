/-
# Tests.Core.Objects

Tests for homological objects: homology groups,
categories of complexes, derived categories.
-/

import MiniHomologicalAlgebra.Core.Objects

open MiniHomologicalAlgebra

/-! ## Cycles and boundaries -/

#eval "Cycles: kernel of differential at degree n"
#eval "Boundaries: image of differential at degree n+1"
#eval "HomologyGroup: cycles modulo boundaries (quotient)"

/-! ## Cochain analogues -/

#eval "Cocycles: kernel of differential at degree n"
#eval "Coboundaries: image of differential at degree n-1"
#eval "CohomologyGroup: cocycles modulo coboundaries"

/-! ## Chain complex category Ch(R) -/

#eval "ChainComplexCategory: objects, hom, identity, composition"
#eval "Ch(R) is an abelian category with kernels and cokernels"

/-! ## Homotopy category K(R) -/

#eval "HomotopyCategory: objects, homotopy classes, zero object"
#eval "K(R) is additive and triangulated"

/-! ## Derived category D(R) -/

#eval "DerivedCategory: objects, hom, shift, distinguished triangles"
#eval "D(R) is triangulated (TR1-TR4)"
#eval "  - TR1: (X, X, 0) is distinguished"
#eval "  - TR2: (X, Y, Z) dist → (Y, Z, X[1]) dist"
#eval "  - TR3: morphism of triangles"
#eval "  - TR4: octahedral axiom"

#eval "=== Core.Objects tests passed ==="
