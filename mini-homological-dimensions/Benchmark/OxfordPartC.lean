/-
# Benchmark: Oxford Part C C3.4 (Commutative Algebra)
Oxford Part C commutative algebra: depth, Cohen-Macaulay,
Auslander-Buchsbaum, Hilbert functions.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

def oxfordC34Coverage : List String :=
  [ "Regular sequences and depth",
    "Cohen-Macaulay rings: definition and properties",
    "Krull dimension and height",
    "Auslander-Buchsbaum formula",
    "Projective dimension over regular local rings",
    "Hilbert functions of graded modules",
    "Hilbert-Samuel polynomial and multiplicity",
    "Koszul complex and depth detection",
    "Hilbert Syzygy Theorem",
    "Serre's regularity criterion",
    "Gorenstein rings and type",
    "Hilbert-Burch: grade-2 perfect ideals",
    "Associated graded rings",
    "Rees algebra and blowup algebra" ]

#eval "Oxford Part C C3.4 coverage: 14 topics"
