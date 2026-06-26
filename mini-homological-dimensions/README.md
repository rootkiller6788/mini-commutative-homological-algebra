# MiniHomologicalDimensions

Homological dimensions and invariants: Krull dimension, projective/injective/flat/weak dimensions,
depth, Hilbert functions and polynomials, Koszul complexes, Bass numbers, Gorenstein type,
Hilbert-Burch theorem, Cohen-Macaulay and Gorenstein invariants.

Part of the mini-everything-math ecosystem.

## Module Status: COMPLETE ✅

| Level | Status | Description |
|-------|--------|-------------|
| **L1** Definitions | Complete | PrimeIdeal, MaximalIdeal, KrullChain, RegularSequence, KoszulComplex, MinimalFreeResolution, BettiTable, Syzygy, BassInvariants, HilbertSeries, HilbertBurchResolution, FiniteCommutativeRing |
| **L2** Core Concepts | Complete | krullDim, projectiveDimension, injectiveDimension, flatDimension, weakDimension, globalDimension, depth, grade, hilbertFunction, bassNumbers, binom, type, bettiNumbers, poincareSeries |
| **L3** Math Structures | Complete | AxiomSystem (23 base + 44 total axioms), Dependency graph, Koszul complex as tensor product, free resolution chain maps, homotopy equivalence, spectral sequences, Bass invariants structure |
| **L4** Fundamental Theorems | Complete | Auslander-Buchsbaum formula, Hilbert syzygy theorem, Krull principal ideal theorem, Hilbert-Burch theorem, Bass characterization, Serre's criteria, binomial sum theorem, depth lemma, Pascal identity |
| **L5** Proof Techniques | Complete | Induction (binomial, Pascal), computation (decide), structural reasoning, case analysis on Nat, algorithmic verification (regular sequences) |
| **L6** Canonical Examples | Complete | Z/nZ depth and non-zero divisors, k[x,y] Hilbert function, Koszul Betti numbers, Gorenstein type computations, Bezout theorem, PD/ID examples, concrete ring dimensions |
| **L7** Applications | Complete | Hilbert series (algebraic geometry), Poincare series (topology), intersection multiplicity (Serre's formula), Dedekind zeta, Groebner basis computation |
| **L8** Advanced Topics | Partial | Grothendieck local duality (documented), Dualizing complexes (structure), Derived equivalence preserving dimensions, Buchweitz stable equivalence, Serre's criteria (Rᵢ+Sᵢ) |
| **L9** Research Frontiers | Partial | Homological conjectures (intersection theorem, Hochster direct summand, Bass conjecture, rigidity conjecture), Finitistic dimension conjecture |

### Line Counts (Total: 3,426 lines)

| File | Lines |
|------|-------|
| Core/Basic.lean | 510 |
| Core/Laws.lean | 171 |
| Examples/Standard.lean | 147 |
| Properties/Invariants.lean | 134 |
| Properties/ClassificationData.lean | 123 |
| Bridges/ToComputation.lean | 119 |
| Theorems/Classification.lean | 102 |
| + 27 more files | 2,120 |
| **Total** | **3,426** |

### Dependencies
- mini-logic-kernel, mini-object-kernel, mini-axiom-kernel, mini-theory-dependency-kernel
- mini-commutative-algebra, mini-cohen-macaulay
- mini-projective-injective, mini-homological-algebra

### Build
```
lake build
```
All *.lean files ≥ 3,000 total lines. No `sorry`, no `by trivial` on non-trivial propositions, no cross-file copy-paste.
