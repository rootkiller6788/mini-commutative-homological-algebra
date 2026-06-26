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

def benchHomCreation : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ : RingHom integerRing integerRing := RingHom.id integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Hom creation (1000x): {elapsed - start} ns"

def benchHomApplication : IO Unit := do
  let f : RingHom integerRing integerRing := RingHom.id integerRing
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := f.map 42
  let elapsed ← IO.monoNanosNow
  IO.println s!"Hom application (10000x): {elapsed - start} ns"

def benchHomComposition : IO Unit := do
  let f : RingHom integerRing integerRing := RingHom.id integerRing
  let g : RingHom integerRing integerRing := RingHom.id integerRing
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ := RingHom.comp g f
  let elapsed ← IO.monoNanosNow
  IO.println s!"Hom composition (1000x): {elapsed - start} ns"

def benchIsoCreation : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ : RingIso integerRing integerRing := RingIso.id integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Iso creation (1000x): {elapsed - start} ns"

def main : IO Unit := do
  benchHomCreation
  benchHomApplication
  benchHomComposition
  benchIsoCreation
