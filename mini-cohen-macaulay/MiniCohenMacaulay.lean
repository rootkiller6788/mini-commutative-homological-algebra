/-
# MiniCohenMacaulay — Cohen-Macaulay Commutative Algebra in Lean 4

A formalization of Cohen-Macaulay ring theory: modules, regular sequences,
depth, Krull dimension, and the CM/Gorenstein/Regular/CI hierarchy.

## Module Structure
```
MiniCohenMacaulay/
├── Core/           (24 files) — Fundamental definitions and theorems
│   ├── Basic.lean              — Modules, ideals, regular sequences, depth, dimension
│   ├── CohenMacaulay.lean      — CM rings: depth = dim, catenary, equidimensional
│   ├── Depth.lean              — Depth via regular sequences, Ext, Koszul, Rees lemma
│   ├── RegularSequences.lean   — Regular sequences: permutation, extension, induction
│   ├── Grade.lean              — Grade of ideals, Ext characterization, monotonicity
│   ├── Multiplicity.lean       — Hilbert-Samuel multiplicity, additivity, associativity
│   ├── HilbertFunction.lean    — Hilbert functions, Serre theorem, rational series
│   ├── HilbertPolynomial.lean  — Hilbert polynomials, degree = dim-1, h-vectors
│   ├── KrullDimension.lean     — Krull dimension, KPIT, catenary, dim = depth for CM
│   ├── AuslanderBuchsbaum.lean — pd + depth = dim for regular rings
│   ├── SerreRegularity.lean    — R regular ⇔ gl.dim(R) < ∞
│   ├── HilbertSyzygy.lean      — pd(M) ≤ n for k[x₁,...,xₙ]
│   ├── BuchsbaumEisenbud.lean  — Exactness criterion via rank and grade
│   ├── Gorenstein.lean         — Gorenstein: type 1, ω_R ≅ R, symmetric h-vector
│   ├── GorensteinRings.lean    — Bass numbers, injective resolution, local duality
│   ├── Regular.lean            — Regular = UFD, normal domain, finite gl.dim
│   ├── CompleteIntersection.lean    — CI: R̂ ≅ S/(f₁,...,f_c), Tate resolution
│   ├── CompleteIntersectionRings.lean — CI-dimension, Avramov characterization
│   ├── MaximalCohenMacaulay.lean — MCM modules, MCM approximations, Knörrer periodicity
│   ├── TypeAndCodimension.lean — CM type r(R) = μ(ω_R), codimension
│   ├── Unmixedness.lean        — CM ⇒ unmixed ⇒ equidimensional, Macaulay unmixedness
│   ├── PerfectModules.lean     — pd = grade(ann(M)), Hilbert-Burch, structure theorems
│   └── GorensteinDuality.lean  — Local duality, Matlis duality, dualizing complexes
├── Theory/         (6 files)  — Deeper theoretical developments
│   ├── DimensionTheory.lean    — Dimension formulas, catenarity, fibers
│   ├── DepthTheory.lean        — Ext/Koszul characterizations, depth lemma
│   ├── MultiplicityTheory.lean — Associativity, additivity, Lech's formula
│   ├── DualityTheory.lean      — Grothendieck local duality, Matlis duality
│   ├── Sequences.lean          — d-sequences, filter-regular, USD sequences
│   └── GradedTools.lean        — a-invariant, regularity, h-vector, Stanley's theorem
├── Examples/       (8 files)  — Canonical examples with #eval verification
│   ├── PolynomialRings.lean    — k[x₁,...,xₙ] regular ⇒ CM
│   ├── PowerSeriesRings.lean   — k[[x₁,...,xₙ]] regular local
│   ├── DeterminantalRings.lean — Hochster-Eagon: generic determinantal are CM
│   ├── ToricRings.lean         — Hochster: normal semigroup rings are CM
│   ├── InvariantRings.lean     — Hochster-Roberts: invariants of reductive groups are CM
│   ├── AlgebraicCurves.lean    — 1-dim reduced ⇒ CM, nodal/cuspidal
│   ├── AlgebraicSurfaces.lean  — Normal surfaces are CM, rational ⇒ CM
│   └── Hypersurfaces.lean      — S/(f) is CI ⇒ Gorenstein ⇒ CM
└── Applications/   (6 files)  — Real-world applications of CM theory
    ├── LinkageTheory.lean      — CM preserved under linkage, Rao module
    ├── DeformationTheory.lean  — CM locus is open, T¹/T² theory
    ├── FreeResolutions.lean    — Betti numbers, Boij-Söderberg theory
    ├── CanonicalModules.lean   — ω_R, existence, uniqueness, Gorenstein detection
    ├── ApolarityLemma.lean     — Macaulay inverse system, Artinian Gorenstein
    └── StanleyReisner.lean     — k[Δ] CM ⇔ Reisner criterion, Upper Bound Theorem
-/

import MiniCohenMacaulay.Core.Basic
import MiniCohenMacaulay.Core.CohenMacaulay
import MiniCohenMacaulay.Core.Gorenstein
import MiniCohenMacaulay.Core.Regular
import MiniCohenMacaulay.Core.CompleteIntersection
import MiniCohenMacaulay.Core.RegularSequences
import MiniCohenMacaulay.Core.Depth
import MiniCohenMacaulay.Core.Grade
import MiniCohenMacaulay.Core.Multiplicity
import MiniCohenMacaulay.Core.HilbertFunction
import MiniCohenMacaulay.Core.HilbertPolynomial
import MiniCohenMacaulay.Core.KrullDimension
import MiniCohenMacaulay.Core.AuslanderBuchsbaum
import MiniCohenMacaulay.Core.SerreRegularity
import MiniCohenMacaulay.Core.HilbertSyzygy
import MiniCohenMacaulay.Core.BuchsbaumEisenbud
import MiniCohenMacaulay.Core.GorensteinRings
import MiniCohenMacaulay.Core.CompleteIntersectionRings
import MiniCohenMacaulay.Core.MaximalCohenMacaulay
import MiniCohenMacaulay.Core.TypeAndCodimension
import MiniCohenMacaulay.Core.Unmixedness
import MiniCohenMacaulay.Core.PerfectModules
import MiniCohenMacaulay.Core.GorensteinDuality
import MiniCohenMacaulay.Examples.PolynomialRings
import MiniCohenMacaulay.Examples.PowerSeriesRings
import MiniCohenMacaulay.Examples.DeterminantalRings
import MiniCohenMacaulay.Examples.ToricRings
import MiniCohenMacaulay.Examples.InvariantRings
import MiniCohenMacaulay.Examples.AlgebraicCurves
import MiniCohenMacaulay.Examples.AlgebraicSurfaces
import MiniCohenMacaulay.Examples.Hypersurfaces
import MiniCohenMacaulay.Applications.LinkageTheory
import MiniCohenMacaulay.Applications.DeformationTheory
import MiniCohenMacaulay.Applications.FreeResolutions
import MiniCohenMacaulay.Applications.CanonicalModules
import MiniCohenMacaulay.Applications.ApolarityLemma
import MiniCohenMacaulay.Applications.StanleyReisner
import MiniCohenMacaulay.Theory.DimensionTheory
import MiniCohenMacaulay.Theory.DepthTheory
import MiniCohenMacaulay.Theory.MultiplicityTheory
import MiniCohenMacaulay.Theory.DualityTheory
import MiniCohenMacaulay.Theory.Sequences
import MiniCohenMacaulay.Theory.GradedTools
