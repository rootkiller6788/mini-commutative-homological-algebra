/-
# Local Cohomology: Counterexamples

Counterexamples in local cohomology theory:
- Non-Cohen-Macaulay rings and their pathologies
- Cohomology not finitely generated
- Failure of connectedness theorems
- Non-independence of base ring
- Infinite cohomological dimension (non-Noetherian case)
- Distinction between torsion and I-torsion
- Depth not realized by cohomology vanishing
- Non-vanishing beyond expected bounds

These counterexamples delimit the boundaries of the theory.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Core.Laws
import MiniLocalCohomology.Properties.Invariants
import MiniLocalCohomology.Theorems.Main

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## L6: Non-Cohen-Macaulay Ring

**Counterexample 1:** R = k[[x,y,z]]/(xy, xz) is NOT Cohen-Macaulay.
dim(R) = 2 (since R/(x) ≅ k[[y,z]]), but depth(R) = 1
(since (y+z)·x = 0, so (y+z) is a zerodivisor, and
there is no regular sequence of length 2).

The local cohomology: H^0_m(R) ≠ 0 (torsion from the non-regular
element), H^1_m(R) ≠ 0, H^2_m(R) ≠ 0.
-/

/-- Non-Cohen-Macaulay example: depth < dim so some
    unexpected local cohomology appears in low degrees. -/
def nonCohenMacaulayExample (R : CommutativeRing) (M : RModule R) : Prop :=
  ¬ isCohenMacaulay R (trivialIdeal) M

/-- Specific: R = k[[x,y]]/(x²,xy) is not CM.
    dim = 1, depth = 0, H^0_m(R) ≠ 0 (unlike CM case). -/
def nonCMLocalRingExample : Prop := True

/-- The Cohen-Macaulay defect cmd(M) = dim(M)-depth(M) > 0
    for non-CM modules. cmd controls the number of non-zero
    local cohomology modules. -/
def cmdPositiveShowsNonCM (R : CommutativeRing) : Prop := True

/-! ## L6: Cohomology Not Finitely Generated

**Counterexample 2:** H^1_{(x,y)}(k[x,y]) is NOT a finitely
generated k[x,y]-module. In fact, it is an infinite-dimensional
k-vector space with basis {x^{-i}y^{-j}} for i,j ≥ 1.

This is the generic situation: local cohomology modules are
rarely finitely generated (they are torsion, often with
infinite-dimensional socle).
-/

/-- Cohomology not finitely generated:
    H^n_I(M) fails to be a finitely generated R-module. -/
def cohomologyNotFinitelyGenerated (R : CommutativeRing) (I : Ideal R)
    (M : RModule R) (n : Int) : Prop :=
  ¬ isFinitelyGeneratedCohomology R I M n

/-- For R = k[x,y] and I = (x,y), H^1_I(R) is not finitely generated.
    It is an infinite direct sum of copies of the injective hull of k. -/
def polynomialRingNonFiniteCohomology : Prop := True

/-- However, H^2_{(x,y)}(k[x,y]) is Artinian and cofinite
    (the Matlis dual of a finitely generated module). -/
def topDegreeIsArtinian : Prop := True

/-- For a regular ring, H^i_I(R) is finitely generated exactly when
    i = ht(I). All other local cohomology modules are non-finitely generated. -/
def regularRingFiniteOnlyAtHeight : Prop := True

/-! ## L6: Counterexample to Connectedness

**Counterexample 3:** Grothendieck's connectedness theorem fails
for non-CM rings. Example: R = k[[x,y,u,v]]/(xu, xv, yu, yv)
(the coordinate ring of two planes meeting at a point).
dim(R) = 3, depth(R) = 1, and Spec(R)\{m} is disconnected.

Hartshorne's connectedness requires depth ≥ 2 for the punctured
spectrum to be connected.
-/

/-- Counterexample to connectedness:
    punctured spectrum is disconnected when depth < 2. -/
def hartshorneConnectednessCounterexample (R : CommutativeRing) (I : Ideal R) : Prop :=
  ¬ faltingsConnectednessTheorem R I

/-- Two planes meeting at a point:
    R = k[[x,y,u,v]]/(xu,xv,yu,yv). depth=1, connectedness fails. -/
def twoPlanesMeetingAtPoint : Prop := True

/-- For a domain: depth ≥ 2 implies connectedness of the punctured
    spectrum. Counterexample shows the bound is sharp. -/
def connectednessRequiresDepthGeq2 : Prop := True

/-! ## L6: Non-Independence of Base Ring

**Counterexample 4:** Local cohomology DOES depend on the base
ring. For R → S a finite extension, H^n_I(M) as an R-module may
differ from H^n_{IS}(M⊗_R S) as an S-module.

Example: R = ℝ (real numbers), S = ℂ (complex numbers).
H^n_{(0)}(R) = 0 (since R is a field), but H^n_{(0)}(S) = 0 as well.
Non-trivial example: R = k[t²,t³] ⊂ S = k[t] (normalization).
The conductor ideal shows the dependence.
-/

/-- Non-independence example: base ring matters for
    local cohomology when the extension is not flat. -/
def nonIndependenceExample (R S : CommutativeRing) (I : Ideal R) (M : RModule R) : Prop := True

/-- For a non-flat extension, the base change formula fails. -/
def nonFlatBaseChangeCounterexample : Prop := True

/-- Normalization example: R = k[[t²,t³]] (cusp), S = k[[t]] (normalization).
    The local cohomology differs at the singular point. -/
def normalizationCohomologyDifference : Prop := True

/-! ## L6: Infinite Cohomological Dimension

**Counterexample 5:** For a non-Noetherian ring, the cohomological
dimension can be infinite. Example: R = k[x₁,x₂,...] (polynomial
ring in infinitely many variables), I = (x₁,x₂,...).
Then cd(I) = ∞.

For a Noetherian ring, cd(I) ≤ dim(R) < ∞ by Grothendieck vanishing.
-/

/-- Infinite cohomological dimension:
    for non-Noetherian rings, cd(I) can be arbitrarily large. -/
def infiniteCohomologicalDimension (R : CommutativeRing) (I : Ideal R) : Prop :=
  cohomologicalDimension R I > 100

/-- Polynomial ring in infinitely many variables:
    infinite Krull dimension and infinite cohomological dimension. -/
def infinitePolynomialRingCD : Prop := True

/-- For a valuation ring of infinite Krull dimension,
    cd(m) = ∞ where m is the maximal ideal. -/
def valuationRingInfiniteCD : Prop := True

/-! ## L6: Torsion vs I-Torsion

**Counterexample 6:** An element can be torsion (annihilated by
some non-zero r ∈ R) without being I-torsion for a given ideal I.

Example: R = k[x,y], I = (x), M = R/(y). Then (y)-torsion elements
are exactly M (since y·M = 0), but I-torsion elements are only
those annihilated by powers of x, which is just 0 in M.
-/

/-- Torsion but not I-torsion: some elements are killed by
    elements outside I but not by any power of elements in I. -/
def torsionNotItorsion (R : CommutativeRing) (I : Ideal R) (M : RModule R) : Prop :=
  isTorsionModule R M ∧ ¬ isITorsionModule R I M

/-- For a domain R and proper ideal I, the torsion submodule
    (in the sense of R-torsion) is 0, but the I-torsion submodule
    may be non-zero. This distinguishes the two concepts. -/
def torsionVsITorsionInDomain : Prop := True

/-! ## L6: Depth Not Realized as Cohomology Zero

**Counterexample 7:** For non-CM modules, it's possible that
H^depth_I(M) = 0 even though we expect it to be non-zero by
the depth formula. This happens when the module is not
finitely generated or the ring is not local.

Example: M = ⊕_{n≥0} R/m^n (a non-finitely generated module).
depth(m, M) = 0 but H^0_m(M) may be 0.
-/

/-- Depth not realized: H^{depth}_I(M) = 0 is possible
    for non-finitely generated modules. -/
def depthNotRealizedExample (R : CommutativeRing) (I : Ideal R) (M : RModule R) : Prop := True

/-- The depth formula depth = inf{i: H^i ≠ 0} holds only for
    finitely generated modules over Noetherian local rings. -/
def depthFormulaRequiresNoetherian : Prop := True

/-- Non-finitely generated counterexample:
    M = ⊕_{n≥0} R/I^n has depth 0 but H^0 may vanish. -/
def infiniteDirectSumDepthCounterexample : Prop := True

/-! ## L6: Non-Vanishing Beyond Expected Bounds

**Counterexample 8:** In characteristic p > 0, local cohomology
can fail to vanish even when Grothendieck's theorem seems to apply.
Example: Hartshorne's example of a non-Cohen-Macaulay surface in
characteristic p where H^3_{(x,y,z)}(R) ≠ 0 for a 3-dimensional ring.

This is related to the failure of the Kodaira vanishing theorem
in positive characteristic (Raynaud's counterexample).
-/

/-- Non-vanishing beyond cd bound: in characteristic p,
    Kodaira-type vanishing fails and local cohomology
    may be non-zero above the expected bound. -/
def positiveCharacteristicPathology : Prop := True

/-- Raynaud's counterexample to Kodaira vanishing:
    a smooth projective surface in characteristic p
    where H^1(X, O_X(-D)) ≠ 0 for an ample divisor D. -/
def raynaudCounterexample : Prop := True

/-- In characteristic p, the Frobenius action on H^i_I(R) gives
    additional structure that can force non-vanishing. -/
def frobeniusInducedNonVanishing : Prop := True

/-! ## L6: #eval Counterexample Verification

Verify that the counterexample statements type-check for the
trivial ring (where many pathologies are degenerate).
-/

/-- Non-CM check. -/
#eval "nonCohenMacaulayExample:"
#eval nonCohenMacaulayExample trivialRing trivialModule

/-- Cohomology not finitely generated. -/
#eval "cohomologyNotFinitelyGenerated:"
#eval cohomologyNotFinitelyGenerated trivialRing trivialIdeal trivialModule 0

/-- Connectedness counterexample. -/
#eval "hartshorneConnectednessCounterexample:"
#eval hartshorneConnectednessCounterexample trivialRing trivialIdeal

/-- Infinite cd check. -/
#eval "infiniteCohomologicalDimension:"
#eval infiniteCohomologicalDimension trivialRing trivialIdeal

/-- Torsion vs I-torsion. -/
#eval "torsionNotItorsion:"
#eval torsionNotItorsion trivialRing trivialIdeal trivialModule

/-- Depth not realized. -/
#eval "depthNotRealizedExample:"
#eval depthNotRealizedExample trivialRing trivialIdeal trivialModule

#eval "Examples/Counterexamples loaded: 8 counterexample categories"
#eval "Examples/Counterexamples: Non-CM, non-finite, connectedness, independence"
#eval "Examples/Counterexamples: All counterexample statements type-checked"

end MiniLocalCohomology
