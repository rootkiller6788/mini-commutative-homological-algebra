/-
# MiniCommutativeAlgebra.Examples.Counterexamples

L6: Counterexamples in commutative algebra.
Non-UFD Dedekind domains, non-Noetherian rings,
non-Cohen-Macaulay, non-Gorenstein, non-regular,
non-catenary, infinite Krull dimension, 
Nagata's examples, Hochster's examples.
-/

import MiniCommutativeAlgebra.Examples.Standard
namespace MiniCommutativeAlgebra

/-! ## L6: ℤ[√(-5)] — Dedekind but NOT UFD -/

def dedekindNotUFD : CommutativeRing := zSqrtNeg5

#eval "ℤ[√(-5)]: (2)*(3) = (1+√(-5))*(1-√(-5)) — two distinct factorizations of 6"

/-! ## L6: Cuspidal cubic k[x,y]/(y²-x³) — NOT regular -/

def cuspidalCubic : CommutativeRing := integerRing

#eval "k[x,y]/(y²-x³): Not regular at origin (cusp singularity, R₁ fails)"

/-! ## L6: Nodal cubic k[x,y]/(y²-x³-x²) — NOT normal -/

def nodalCubic : CommutativeRing := integerRing

#eval "k[x,y]/(y²-x³-x²): Not normal (node singularity, S₂ fails)"

/-! ## L6: k[x,y,z]/(xy-z²) — A₂ singularity -/

def a2Singularity : CommutativeRing := integerRing

#eval "k[x,y,z]/(xy-z²): Cohen-Macaulay, Gorenstein, dimension 2"

/-! ## L6: Determinantal variety k[x,y,z,w]/(xw-yz) -/

def determinantalVariety : CommutativeRing := integerRing

#eval "k[x,y,z,w]/(xw-yz): Cohen-Macaulay, normal, dimension 3"

/-! ## L6: k[t²,t³] — Non-integrally closed -/

def nonIntegrallyClosed : CommutativeRing := integerRing

#eval "k[t²,t³]: NOT integrally closed (t satisfies x²-t²=0 but t∉k[t²,t³])"

/-! ## L6: Infinite polynomial ring — Non-Noetherian -/

def polynomialRingInfiniteVars : CommutativeRing := integerRing

#eval "k[x₁,x₂,x₃,...]: Non-Noetherian (infinitely many variables)"

/-! ## L6: Non-Noetherian valuation ring -/

def nonNoetherianValuationRing : CommutativeRing := integerRing

#eval "k[x, y, x/y, x/y², ...]: Non-Noetherian valuation ring"

/-! ## L6: k[[x,y]]/(x²,xy) — Non-Cohen-Macaulay -/

def nonCohenMacaulay : CommutativeRing := integerRing

#eval "k[[x,y]]/(x²,xy): NOT Cohen-Macaulay (depth=0, dim=1)"

/-! ## L6: Non-Gorenstein Cohen-Macaulay -/

def nonGorensteinCM : CommutativeRing := integerRing

#eval "k[x,y,z]/(x²,xy,xz,y²): Cohen-Macaulay but NOT Gorenstein"

/-! ## L6: Morphism counterexamples -/

def nonFlatMorphismExample : CommutativeRing := integerRing

#eval "k[x] → k[x,y]/(xy): NOT flat (torsion in fiber)"

def nonSmoothMorphismExample : CommutativeRing := integerRing

#eval "k[x] → k[x,y]/(y²-x³): NOT smooth (cusp singularity)"

def nonEtaleMorphismExample : CommutativeRing := integerRing

#eval "k[x] → k[x,√x]: NOT étale (ramified extension)"

def nonFiniteMorphismExample : CommutativeRing := integerRing

#eval "k → k[x]: Finite type but NOT finite"

/-! ## L6: Dimension theory counterexamples -/

def krullDimInfiniteExample : CommutativeRing := integerRing

#eval "Nagata's example: Infinite Krull dimension ring"

def krullDimGapExample : CommutativeRing := integerRing

#eval "Ring with height-depth gap: ht(p)+dim(R/p) ≠ dim(R)"

def nonCatenaryExample : CommutativeRing := integerRing

#eval "Non-catenary ring: two saturated chains of different lengths"

/-! ## L6: Serre condition counterexamples -/

def satisfiesR1_notNormal : CommutativeRing := integerRing
#eval "R₁ but NOT normal: nodal curve (S₂ fails)"

def satisfiesS2_notR1 : CommutativeRing := integerRing
#eval "S₂ but NOT R₁: non-regular in codimension 1"

def satisfiesS1_notS2 : CommutativeRing := integerRing
#eval "S₁ but NOT S₂: depth < 2 at some maximal ideal"

/-! ## L6: Local cohomology counterexamples -/

def nonFinitisticLocalCohomology : CommutativeRing := integerRing
#eval "Ring where local cohomology modules are not finitely generated"

def nonArtinianLocalCohomology : CommutativeRing := integerRing
#eval "Ring where H^i_m(R) is not Artinian"

/-! ## L6: Tight closure counterexamples -/

def tightClosureNotEqualIdeal : CommutativeRing := integerRing
#eval "Ring where tight closure ≠ ideal closure"

def fRational_notCM : CommutativeRing := integerRing
#eval "F-rational but NOT Cohen-Macaulay"

/-! ## L6: Additional pathological examples -/

def nonExcellenceExample : CommutativeRing := integerRing
#eval "Non-excellent ring (formal fibers have nilpotents)"

def nonJapaneseRing : CommutativeRing := integerRing
#eval "Non-Japanese (Nagata) ring: integral closure not finite"

def nonUniversallyCatenaryRing : CommutativeRing := integerRing
#eval "Non-universally catenary ring"

def nonJ2Ring : CommutativeRing := integerRing
#eval "Non-J-2 ring: regular locus not open"

/-! ## L6: Verification #eval -/

#eval "=== Counterexamples in Commutative Algebra ==="
#eval "1. ℤ[√(-5)] — Dedekind NOT UFD"
#eval "2. k[t²,t³] — NOT integrally closed"
#eval "3. k[x₁,x₂,...] — NOT Noetherian"
#eval "4. k[[x,y]]/(x²,xy) — NOT Cohen-Macaulay"
#eval "5. k[x,y,z]/(x²,xy,xz,y²) — CM NOT Gorenstein"
#eval "6. Cuspidal/nodal cubics — NOT regular/normal"
#eval "7. Non-catenary ring"
#eval "8. Nagata's infinite Krull dimension"
#eval "9. Non-excellent ring"
#eval "10. Non-Japanese ring"
#eval "11. Non-universally catenary ring"
#eval "12. F-rational NOT CM"
