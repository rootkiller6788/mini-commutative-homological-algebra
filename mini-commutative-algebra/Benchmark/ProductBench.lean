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

def benchProductCreation : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ := ProductRing integerRing integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Product creation (1000x): {elapsed - start} ns"

def benchProductOperations : IO Unit := do
  let P := ProductRing integerRing integerRing
  let a : P.carrier := (3, 5)
  let b : P.carrier := (7, 11)
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := P.add a b
  let elapsed ← IO.monoNanosNow
  IO.println s!"Product addition (10000x): {elapsed - start} ns"

def benchProjectionMaps : IO Unit := do
  let f := productProj₁ integerRing integerRing
  let g := productProj₂ integerRing integerRing
  let x : (ProductRing integerRing integerRing).carrier := (3, 5)
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := f.map x
    let _ := g.map x
  let elapsed ← IO.monoNanosNow
  IO.println s!"Projection maps (10000x): {elapsed - start} ns"

def main : IO Unit := do
  benchProductCreation
  benchProductOperations
  benchProjectionMaps
