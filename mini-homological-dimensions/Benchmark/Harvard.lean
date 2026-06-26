/-
# Benchmark: Harvard Math 221 (Commutative Algebra)
Harvard graduate commutative algebra: Krull dimension, depth,
Cohen-Macaulay, Gorenstein, regular local rings.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

def harvardMath221Coverage : List String :=
  [ "Krull dimension: dim(R) = sup length of prime chains",
    "Krull Principal Ideal Theorem: ht(P) ≤ n",
    "Depth: depth_I(M) = max length of M-regular sequence in I",
    "Cohen-Macaulay: depth = dim ⇒ every SOP is regular",
    "Gorenstein: id(R) < ∞, type = 1, Poincare duality",
    "Regular local: gl.dim < ∞, dim = emb.dim",
    "Auslander-Buchsbaum: pd(M) + depth(M) = depth(R)",
    "Hilbert-Burch: grade-2 perfect ideals",
    "Hilbert Syzygy: gl.dim(k[X₁,...,Xₙ]) = n",
    "Koszul complex: K(x) exact iff x is regular",
    "Hilbert Polynomial: H_M(n) = polynomial for n >> 0",
    "Hilbert-Samuel multiplicity",
    "Bass numbers: μ^i(P, M) in minimal injective resolution",
    "Serre criteria: (Rᵢ) + (Sᵢ)",
    "Local cohomology: H^i_I(M) via Čech/Koszul" ]

#eval "Harvard Math 221 coverage: 15 topics"
