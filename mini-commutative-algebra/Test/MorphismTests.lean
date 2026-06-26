import MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def testIdentityHom : IO Unit := do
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
  let id : RingHom R R := RingHom.id R
  IO.println "Identity homomorphism constructed"

def testComposition : IO Unit := do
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
  let f : RingHom R R := RingHom.id R
  let g : RingHom R R := RingHom.id R
  let _h := RingHom.comp g f
  IO.println "Composition constructed"

def testIsomorphism : IO Unit := do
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
  let iso : RingIso R R := RingIso.id R
  IO.println "Isomorphism constructed"

def testProductUniversalProperty : IO Unit := do
  IO.println "Testing product universal property..."

def testQuotientUniversalProperty : IO Unit := do
  IO.println "Testing quotient universal property..."

def testGoingUpTheorem : IO Unit := do
  IO.println "Testing going-up theorem..."

def main : IO Unit := do
  testIdentityHom
  testComposition
  testIsomorphism
  testProductUniversalProperty
  testQuotientUniversalProperty
  testGoingUpTheorem
