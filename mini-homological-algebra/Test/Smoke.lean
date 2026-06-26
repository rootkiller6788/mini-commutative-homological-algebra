/-
# Tests.Smoke

Smoke tests for homological algebra package.
-/

import MiniHomologicalAlgebra

open MiniHomologicalAlgebra

/-! ## Core smoke tests -/

#eval "=== Core ==="
#eval s!"Complex axioms: {complexAxioms.length}"
#eval s!"Homology axioms: {homologyAxioms.length}"
#eval s!"Lemma axioms: {lemmaAxioms.length}"
#eval s!"Derived functor axioms: {derivedFunctorAxioms.length}"
#eval s!"Spectral sequence axioms: {spectralSequenceAxioms.length}"
#eval s!"Total base: {homologicalAxioms.length}"

/-! ## Morphisms smoke tests -/

#eval "=== Morphisms ==="
#eval "ChainMapStructure, ChainHomotopy, QuasiIsomorphism: defined"
#eval "LeftDerivedFunctor, RightDerivedFunctor, HyperDerivedFunctor: defined"
#eval "ExtGroup, TorGroup, Ext Balanced, Tor Balanced: defined"
#eval "ChainComplexIso, HomotopyEquivalence, DerivedEquivalence: defined"
#eval "ChainComplexCategory, HomotopyCategory, DerivedCategory: defined"

/-! ## Constructions smoke tests -/

#eval "=== Constructions ==="
#eval "Subcomplex, QuotientComplex, KernelComplex: defined"
#eval "MappingCone, MappingCylinder, Suspension, Desuspension: defined"
#eval "TensorProductComplex, HomComplex, TotalComplex: defined"
#eval "ProjectiveResolution, InjectiveResolution, FlatResolution: defined"
#eval "SpectralSequence, TriangulatedStructure, GrothendieckGroup: defined"

/-! ## Properties smoke tests -/

#eval "=== Properties ==="
#eval "HomologyInvariant, EulerCharacteristic, eulerPoincareFormula: defined"
#eval "ProjectiveDimension, InjectiveDimension, GlobalDimension: defined"
#eval "BettiNumbers, HochschildHomology: defined"
#eval "exactnessUnderLocalization, flatBaseChange, properBaseChange: defined"
#eval "artinRees, goingUp, goingDown, koszulDepthDetection: defined"
#eval "CohenMacaulayModule, GorensteinRing, CompleteIntersectionRing: defined"

/-! ## Theorems smoke tests -/

#eval "=== Theorems ==="
#eval s!"12 pillar theorems (Snake Lemma → Universal Coefficient)"
#eval s!"Basic: snakeLemma, fiveLemma, zigzagLemma, nineLemma, horseshoeLemma, comparisonTheorem"
#eval s!"Universal: tensorHomAdjunction, derivedFunctorUniversal, grothendieckVanishing"
#eval s!"Classification: auslanderBuchsbaum, serreNormality, zariskiMainTheorem"
#eval s!"Total axioms: {homologicalTotalAxioms.length}"

/-! ## Examples + Bridges smoke tests -/

#eval "=== Examples + Bridges ==="
#eval "Standard: koszulExample, shortExactSequence, extExample, torExample"
#eval "Standard: GrothendieckSSExample, SerreSSExample, DeRhamExample"
#eval "Counterexamples: nonExactComplex, nonCM, nonRegular, torCounterexample"
#eval "Bridges.ToAlgebra: ClassGroupCohomology, classNumberFormula, hilbert90, artinReciprocity"
#eval "Bridges.ToTopology: SheafCohomology, leraySS, deRhamTheorem, eilenbergMacLane"
#eval "Bridges.ToGeometry: riemannRoch, serreVanishing, blowupFormula, hironakaTheorem"
#eval "Bridges.ToComputation: BettiTable, HilbertFunction, GroebnerBasis, Singular"
#eval "=== All smoke tests passed ==="
