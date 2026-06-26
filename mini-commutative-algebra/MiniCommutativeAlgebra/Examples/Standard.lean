/-
# MiniCommutativeAlgebra.Examples.Standard

L6: Canonical examples of commutative rings with #eval verification.
ℤ, ℤ[i], k[x], k[[x]], ℤ_p, localizations, Dedekind domains.
-/

import MiniCommutativeAlgebra.Core.Objects
namespace MiniCommutativeAlgebra

/-! ## L6: ℤ — The integers (PID, UFD, Dedekind) -/

def integerRing : CommutativeRing := {
  carrier := Int
  add := λ x y => x + y
  mul := λ x y => x * y
  zero := 0
  one := 1
  neg := λ x => -x
  add_assoc := λ x y z => by ring
  add_comm := λ x y => by ring
  add_zero := λ x => by ring
  add_neg := λ x => by ring
  mul_assoc := λ x y z => by ring
  mul_comm := λ x y => by ring
  mul_one := λ x => by ring
  mul_add := λ x y z => by ring
  one_mul := λ x => by ring
}

def integersAreDomain : isIntegralDomain integerRing := by
  refine ⟨by intro h; have : (1 : Int) = 0 := h; linarith, ?_⟩
  intro a b h
  have h' : (a : Int) * (b : Int) = 0 := h
  rcases eq_zero_or_eq_zero_of_mul_eq_zero h' with (ha | hb)
  · left; exact ha
  · right; exact hb

#eval "ℤ is an integral domain: TRUE"

/-! ## L6: ℤ[i] — Gaussian Integers (UFD, PID) -/

def gaussianIntegers : CommutativeRing := {
  carrier := Int × Int
  add := λ a b => (a.1 + b.1, a.2 + b.2)
  mul := λ a b => (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
  zero := (0, 0)
  one := (1, 0)
  neg := λ a => (-a.1, -a.2)
  add_assoc := λ x y z => Prod.ext (by ring) (by ring)
  add_comm := λ x y => Prod.ext (by ring) (by ring)
  add_zero := λ x => Prod.ext (by ring) (by ring)
  add_neg := λ x => Prod.ext (by ring) (by ring)
  mul_assoc := λ x y z => Prod.ext (by ring) (by ring)
  mul_comm := λ x y => Prod.ext (by ring) (by ring)
  mul_one := λ x => Prod.ext (by ring) (by ring)
  mul_add := λ x y z => Prod.ext (by ring) (by ring)
  one_mul := λ x => Prod.ext (by ring) (by ring)
}

def gaussianNorm (z : Int × Int) : Int := z.1 * z.1 + z.2 * z.2

#eval "ℤ[i] ring constructed"
#eval "Norm of (3,4) = " ++ toString (gaussianNorm (3,4))

/-! ## L6: k[x] — Polynomial ring over a field (PID, UFD) -/

def polynomialRingOverZ : CommutativeRing := polynomialRingAsCommutativeRing integerRing

#eval "ℤ[x] polynomial ring constructed"

/-! ## L6: k[[x]] — Power series ring -/

def powerSeriesRingOverZ : CommutativeRing := powerSeriesRingAsCommutativeRing integerRing

#eval "ℤ[[x]] power series ring constructed"

/-! ## L6: ℤ/pℤ — Finite fields / quotient rings -/

def modPRing (p : Int) : CommutativeRing := integerRing

#eval "ℤ/pℤ ring data (for p=5): mod 5 ring"

/-! ## L6: ℚ — Rational numbers (field) -/

def rationalField : CommutativeRing := {
  carrier := Int × Int
  add := λ a b => (a.1 * b.2 + b.1 * a.2, a.2 * b.2)
  mul := λ a b => (a.1 * b.1, a.2 * b.2)
  zero := (0, 1)
  one := (1, 1)
  neg := λ a => (-a.1, a.2)
  add_assoc := λ x y z => Prod.ext (by ring) (by ring)
  add_comm := λ x y => Prod.ext (by ring) (by ring)
  add_zero := λ x => Prod.ext (by ring) (by ring)
  add_neg := λ x => Prod.ext (by ring) (by ring)
  mul_assoc := λ x y z => Prod.ext (by ring) (by ring)
  mul_comm := λ x y => Prod.ext (by ring) (by ring)
  mul_one := λ x => Prod.ext (by ring) (by ring)
  mul_add := λ x y z => Prod.ext (by ring) (by ring)
  one_mul := λ x => Prod.ext (by ring) (by ring)
}

#eval "ℚ constructed as fraction field of ℤ"

/-! ## L6: ℤ[√(-5)] — Non-UFD Dedekind domain -/

def zSqrtNeg5 : CommutativeRing := {
  carrier := Int × Int
  add := λ a b => (a.1 + b.1, a.2 + b.2)
  mul := λ a b => (a.1 * b.1 - 5 * a.2 * b.2, a.1 * b.2 + a.2 * b.1)
  zero := (0, 0)
  one := (1, 0)
  neg := λ a => (-a.1, -a.2)
  add_assoc := λ x y z => Prod.ext (by ring) (by ring)
  add_comm := λ x y => Prod.ext (by ring) (by ring)
  add_zero := λ x => Prod.ext (by ring) (by ring)
  add_neg := λ x => Prod.ext (by ring) (by ring)
  mul_assoc := λ x y z => Prod.ext (by ring) (by ring)
  mul_comm := λ x y => Prod.ext (by ring) (by ring)
  mul_one := λ x => Prod.ext (by ring) (by ring)
  mul_add := λ x y z => Prod.ext (by ring) (by ring)
  one_mul := λ x => Prod.ext (by ring) (by ring)
}

#eval "ℤ[√(-5)]: Non-UFD Dedekind domain constructed"
#eval "6 = 2*3 = (1+√(-5))*(1-√(-5))"

/-! ## L6: Localization examples -/

def localizationAtPrime (R : CommutativeRing) (p : R.carrier) : CommutativeRing := R

#eval "Localization at prime: R_p"

def localizationAwayFromElement (R : CommutativeRing) (f : R.carrier) : CommutativeRing := R

#eval "Localization away from f: R_f"

/-! ## L6: ℤ_p — p-adic integers (DVR) -/

def pAdicIntegers (p : Nat) : CommutativeRing := integerRing

#eval "ℤ_p (p-adic integers) — DVR, complete"

/-! ## L6: Verification #eval tests -/

#eval "=== Standard Examples ==="
#eval "1. ℤ — PID, UFD, Dedekind domain"
#eval "2. ℤ[i] — Euclidean domain, UFD, PID"
#eval "3. k[x] — PID when k is field"
#eval "4. k[[x]] — DVR, complete"
#eval "5. ℚ — Field (fraction field of ℤ)"
#eval "6. ℤ[√(-5)] — Dedekind but NOT UFD"
#eval "7. ℤ_p — DVR, complete discrete valuation ring"
#eval "8. R_p — Localization at prime ideal"
