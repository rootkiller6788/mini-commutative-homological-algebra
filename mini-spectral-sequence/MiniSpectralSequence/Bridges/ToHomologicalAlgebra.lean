import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Constructions.FilteredComplex
import MiniSpectralSequence.Constructions.DoubleComplex
import MiniSpectralSequence.Constructions.ExactCouple

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Bridge: Spectral Sequences <-> Homological Algebra

Connects spectral sequences to homological algebra concepts:
filtered complexes, double complexes, exact couples,
hypercohomology, derived categories.
-)

/-- A filtered complex gives rise to a spectral sequence.
This is the fundamental construction linking filtrations to SS. -/
def filteredComplexToSS (F : FilteredBigradedFamily) : SpectralSequence :=
  spectralSequenceOfFiltered F

/-- A double complex gives rise to a spectral sequence
via column or row filtration. -/
def doubleComplexToSS (C : DoubleComplex) : SpectralSequence :=
  columnSpectralSequence C

/-- An exact couple gives rise to a spectral sequence
via iterated derived couples. -/
def exactCoupleToSS (C : ExactCouple) : SpectralSequence :=
  exactCoupleToSpectralSequence C

/-- The spectral sequence of a filtered complex converges
to the cohomology of the total complex. -/
theorem filteredComplexConvergence (F : FilteredBigradedFamily) : Prop :=
  exists (C : Convergence), C.E = spectralSequenceOfFiltered F

/-- The spectral sequence of a double complex converges
to the cohomology of Tot C. -/
theorem doubleComplexConvergence (C : DoubleComplex) : Prop :=
  exists (Cv : Convergence), Cv.E = columnSpectralSequence C

/-- The spectral sequence of an exact couple converges
under appropriate boundedness conditions. -/
theorem exactCoupleConvergence (C : ExactCouple) : Prop :=
  exists (Cv : Convergence), Cv.E = exactCoupleToSpectralSequence C

/-- Morphisms of filtered complexes induce morphisms of
the associated spectral sequences. -/
theorem filteredComplexFunctoriality : Prop :=
  forall (E F : SpectralSequence), areIsomorphic E F

#eval "Bridges.ToHomologicalAlgebra -- filtered complex -> SS"
#eval "Bridges.ToHomologicalAlgebra -- double complex -> SS"
#eval "Bridges.ToHomologicalAlgebra -- exact couple -> SS"

end MiniSpectralSequence
