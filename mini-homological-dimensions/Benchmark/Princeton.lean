/-
# Benchmark: Princeton MAT 525 (Commutative Algebra II)
Princeton advanced commutative algebra: homological dimensions,
Cohen-Macaulay, local cohomology, duality.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

def princeton525Coverage : List String :=
  [ "Homological dimensions: pd, id, fd, gl.dim",
    "Depth and regular sequences",
    "Cohen-Macaulay rings: unmixedness and systems of parameters",
    "Gorenstein rings: canonical modules and duality",
    "Complete intersections and Golod rings",
    "Hilbert-Burch theorem",
    "Minimal free resolutions over local rings",
    "Betti numbers and Poincaré series",
    "Hilbert functions: Hilbert-Serre theorem",
    "Local cohomology: H^i_I(M)",
    "Grothendieck duality and dualizing complexes",
    "Bass numbers and injective resolutions",
    "Serre's criteria (R_i) and (S_i)",
    "Intersection multiplicities (Serre's formula)" ]

#eval "Princeton MAT 525 coverage: 14 topics"
