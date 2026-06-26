import MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def testRingConstruction : IO Unit := do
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
  IO.println "Ring constructed successfully"

def testZeroIdeal : IO Unit := do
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
  IO.println "Ideal constructed"

def testKrullDimension : IO Unit := do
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
  let d := krullDim R
  IO.println s!"Krull dimension = {d}"

def main : IO Unit := do
  testRingConstruction
  testZeroIdeal
  testKrullDimension
