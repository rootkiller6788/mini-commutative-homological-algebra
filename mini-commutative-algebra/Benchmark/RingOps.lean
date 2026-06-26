import MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def benchRingCreation : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ : CommutativeRing := {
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
  let elapsed ← IO.monoNanosNow
  IO.println s!"Ring creation (1000x): {elapsed - start} ns"

def benchRingAddition : IO Unit := do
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
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := R.add 1 2
  let elapsed ← IO.monoNanosNow
  IO.println s!"Ring addition (10000x): {elapsed - start} ns"

def benchRingMultiplication : IO Unit := do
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
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := R.mul 2 3
  let elapsed ← IO.monoNanosNow
  IO.println s!"Ring multiplication (10000x): {elapsed - start} ns"

def benchLawVerification : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 100 do
    let _ := add_comm_of { carrier := Int; add := λ x y => x + y; mul := λ x y => x * y; zero := 0; one := 1; neg := λ x => -x; add_assoc := λ x y z => by ring; add_comm := λ x y => by ring; add_zero := λ x => by ring; add_neg := λ x => by ring; mul_assoc := λ x y z => by ring; mul_comm := λ x y => by ring; mul_one := λ x => by ring; mul_add := λ x y z => by ring; one_mul := λ x => by ring } (1 : Int) (2 : Int)
  let elapsed ← IO.monoNanosNow
  IO.println s!"Law verification (100x): {elapsed - start} ns"

def main : IO Unit := do
  benchRingCreation
  benchRingAddition
  benchRingMultiplication
  benchLawVerification
