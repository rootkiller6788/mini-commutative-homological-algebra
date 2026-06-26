/-
# MiniDerivedFunctor — Mini Derived Functor Module

Derived functors (Ext, Tor, left/right derived functors) for the
mini-commutative-homological-algebra framework.

This module covers:
- **Core**: Chain complexes, (co)homology, Ext, Tor, derived functors
- **Resolution**: Projective, injective, flat resolutions
- **Construction**: Explicit construction of derived functors
- **Properties**: Functoriality, additivity, dimension shifting, universality
- **Long Exact**: Horseshoe lemma, long exact sequences, connecting maps
- **Künneth**: Tensor products of complexes, Künneth formula, spectral sequence
- **Applications**: Group cohomology, sheaf cohomology, Lie algebra cohomology,
                 Hochschild and cyclic (co)homology
- **Duality**: Ext-Tor duality, Matlis duality, local duality,
               Grothendieck duality, Serre duality
- **Derived Categories**: Derived category, derived equivalences, perfect complexes

## Knowledge Coverage (L1-L9)
- L1: ChainComplex, CochainComplex, Ext, Tor, ProjectiveResolution
- L2: Homology, cohomology, exact sequences, connecting homomorphisms
- L3: Derived functor as δ-functor, triangulated categories
- L4: Balanced Ext/Tor, Künneth formula, Horseshoe lemma, Universal Coefficient Theorem
- L5: Diagram chasing, dimension shifting, effaceability
- L6: Computations over Z, fields, PIDs; bar and Koszul resolutions
- L7: Group cohomology, sheaf cohomology, Hochschild, cyclic theory
- L8: Derived categories, Grothendieck duality, tilting theory
- L9: DG enhancements, stable ∞-categories, noncommutative geometry
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Core.ExtGroup
import MiniDerivedFunctor.Core.TorGroup
import MiniDerivedFunctor.Core.LeftDerived
import MiniDerivedFunctor.Core.RightDerived
import MiniDerivedFunctor.Core.LongExactSequence
import MiniDerivedFunctor.Core.UniversalCoefficient
import MiniDerivedFunctor.Core.Kunneth
import MiniDerivedFunctor.Core.BalancedExt
import MiniDerivedFunctor.Resolution.Projective
import MiniDerivedFunctor.Resolution.Injective
import MiniDerivedFunctor.Resolution.Flat
import MiniDerivedFunctor.Resolution.Existence
import MiniDerivedFunctor.Construction.ExtLeftDerived
import MiniDerivedFunctor.Construction.TorLeftDerived
import MiniDerivedFunctor.Construction.RightDerivedConstruction
import MiniDerivedFunctor.Construction.AdditiveFunctors
import MiniDerivedFunctor.Construction.DerivedFunctor
import MiniDerivedFunctor.Properties.Functoriality
import MiniDerivedFunctor.Properties.Additivity
import MiniDerivedFunctor.Properties.DimensionShifting
import MiniDerivedFunctor.Properties.UniversalProperty
import MiniDerivedFunctor.Properties.Naturality
import MiniDerivedFunctor.LongExact.Horseshoe
import MiniDerivedFunctor.LongExact.ExtLongExactSequence
import MiniDerivedFunctor.LongExact.TorLongExactSequence
import MiniDerivedFunctor.LongExact.ConnectingHomomorphisms
import MiniDerivedFunctor.LongExact.CohomologicalDelta
import MiniDerivedFunctor.Kunneth.TensorProduct
import MiniDerivedFunctor.Kunneth.KunnethFormula
import MiniDerivedFunctor.Kunneth.AlgebraicKunneth
import MiniDerivedFunctor.Kunneth.SpectralSequence
import MiniDerivedFunctor.Applications.GroupCohomology
import MiniDerivedFunctor.Applications.SheafCohomology
import MiniDerivedFunctor.Applications.LieAlgebraCohomology
import MiniDerivedFunctor.Applications.Hochschild
import MiniDerivedFunctor.Applications.Cyclic
import MiniDerivedFunctor.Duality.Duality
import MiniDerivedFunctor.Duality.GrothendieckDuality
import MiniDerivedFunctor.Duality.SerreDuality
import MiniDerivedFunctor.DerivedCategories.DerivedCategory
import MiniDerivedFunctor.DerivedCategories.DerivedEquivalence
import MiniDerivedFunctor.DerivedCategories.PerfectComplexes
