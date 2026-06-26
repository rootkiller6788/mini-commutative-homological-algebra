import MiniCommutativeAlgebra
open MiniCommutativeAlgebra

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

def benchIdealCreation : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ : Ideal integerRing := unitIdeal integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Ideal creation (1000x): {elapsed - start} ns"

def benchIdealMembership : IO Unit := do
  let I := unitIdeal integerRing
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := 5 ∈ I.subset
  let elapsed ← IO.monoNanosNow
  IO.println s!"Ideal membership (10000x): {elapsed - start} ns"

def benchSubringCreation : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 100 do
    let _ := imageIsSubring integerRing integerRing (RingHom.id integerRing)
  let elapsed ← IO.monoNanosNow
  IO.println s!"Subring creation (100x): {elapsed - start} ns"

def main : IO Unit := do
  benchIdealCreation
  benchIdealMembership
  benchSubringCreation
