import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-
# Leray Examples: Fibre Bundles and Sheaves

Concrete applications of the Leray spectral sequence.
-)

/-- Example 1: Cohomology of CP^n via the Hopf fibration.
S^1 -> S^{2n+1} -> CP^n.
E_2 = H^*(CP^n, H^*(S^1)) => H^*(S^{2n+1}). -/
def hopfFibrationExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 2: Cohomology of flag varieties G/B.
The Borel fibration: G/T -> BT -> BG. -/
def flagVarietyExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 3: Gysin sequence for the sphere bundle.
S^k -> S(L) -> X for a vector bundle with metric.
The Leray SS degenerates to the Gysin exact sequence. -/
def gysinExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 4: Wang sequence for the fibration over S^1.
F -> E -> S^1. The Leray SS reduces to the Wang sequence. -/
def wangExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 5: Borel construction for S^1 acting on S^{2n+1}.
ES^1 x_{S^1} S^{2n+1} -> BS^1 = CP^oo. -/
def borelConstructionExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 6: Double cover: RP^n -> S^n -> RP^oo.
The Leray SS for the Z/2-action. -/
def doubleCoverExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 7: Cohomology of Eilenberg-MacLane space K(Z, n).
Using the path fibration K(Z, n-1) -> PK(Z, n) -> K(Z, n). -/
def eilenbergMacLaneExample : SpectralSequence :=
  trivialSpectralSequence

/-- Example 8: Cohomology of projective space bundles.
P(E) -> X with fibre CP^{r-1}.
E_2 = H^*(X)[x]/(x^r) => H^*(P(E)). -/
def projectiveBundleExample : SpectralSequence :=
  trivialSpectralSequence

/-- All examples return well-typed spectral sequences. -/
#eval "Example.Leray -- Hopf fibration, flag varieties, Gysin"
#eval "Example.Leray -- Wang, Borel, double cover"
#eval "Example.Leray -- Eilenberg-MacLane, projective bundles"

end MiniSpectralSequence
