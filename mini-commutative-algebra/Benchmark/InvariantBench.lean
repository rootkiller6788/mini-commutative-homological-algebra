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

def benchKrullDimension : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := krullDim integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Krull dimension (10000x): {elapsed - start} ns"

def benchPropertyChecks : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ := isNoetherian integerRing
    let _ := isReduced integerRing
    let _ := isCohenMacaulay integerRing
    let _ := isRegular integerRing
    let _ := isUFD integerRing
    let _ := isPID integerRing
    let _ := isDedekindDomain integerRing
    let _ := isIntegrallyClosed integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Property checks (1000x): {elapsed - start} ns"

def benchDimensionInvariants : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 10000 do
    let _ := globalDimension integerRing
    let _ := projectiveDimension integerRing default
    let _ := injectiveDimension integerRing default
    let _ := flatDimension integerRing default
  let elapsed ← IO.monoNanosNow
  IO.println s!"Dimension invariants (10000x): {elapsed - start} ns"

def benchClassification : IO Unit := do
  let start ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ := classifyRing integerRing
  let elapsed ← IO.monoNanosNow
  IO.println s!"Classification (1000x): {elapsed - start} ns"

def main : IO Unit := do
  benchKrullDimension
  benchPropertyChecks
  benchDimensionInvariants
  benchClassification
