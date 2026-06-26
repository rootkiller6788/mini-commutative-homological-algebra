/-
# Benchmark: MIT 18.705 (Commutative Algebra)
MIT graduate commutative algebra: local rings, dimension theory,
Cohen-Macaulay, Gorenstein, homological dimensions.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

def mit18705Coverage : List String :=
  [ "Krull dimension and height",
    "Noetherian local rings",
    "Regular sequences and depth",
    "Cohen-Macaulay rings and modules",
    "Gorenstein rings and canonical modules",
    "Injective modules and Bass numbers",
    "Minimal free resolutions and Betti numbers",
    "Projective dimension and global dimension",
    "Koszul complex and depth sensitivity",
    "Hilbert functions and Hilbert-Samuel polynomials",
    "Grothendieck local duality",
    "Complete intersections",
    "Determinantal rings",
    "Tight closure and characteristic p (bonus)" ]

#eval "MIT 18.705 coverage: 14 topics"
