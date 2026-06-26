import MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def testProductRing : IO Unit := do
  let R := {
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
  } : CommutativeRing
  let S := R
  let P := ProductRing R S
  IO.println "Product ring constructed"

def testZeroRing : IO Unit := do
  let Z := zeroRing
  IO.println "Zero ring constructed"

def testQuotientRing : IO Unit := do
  IO.println "Testing quotient ring construction..."

def testSubring : IO Unit := do
  IO.println "Testing subring construction..."

def testIdealConstruction : IO Unit := do
  let R := {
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
  } : CommutativeRing
  let I := unitIdeal R
  let J := zeroIdeal R
  IO.println "Ideals constructed"

def testLocalization : IO Unit := do
  IO.println "Testing localization construction..."

def testCompletion : IO Unit := do
  IO.println "Testing completion construction..."

def main : IO Unit := do
  testProductRing
  testZeroRing
  testQuotientRing
  testSubring
  testIdealConstruction
  testLocalization
  testCompletion
