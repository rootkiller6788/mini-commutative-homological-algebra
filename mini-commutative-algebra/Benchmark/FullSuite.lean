import MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def runAllBenchmarks : IO Unit := do
  IO.println "=== Full Benchmark Suite ==="
  IO.println ""

  IO.println "--- Ring Operations ---"
  let start ← IO.monoNanosNow
  for _ in List.range 5000 do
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
  let t1 ← IO.monoNanosNow
  IO.println s!"  Ring creation (5000x): {t1 - start} ns"

  IO.println "--- Morphisms ---"
  let f : RingHom integerRing integerRing := RingHom.id integerRing
  let start' ← IO.monoNanosNow
  for _ in List.range 20000 do
    let _ := f.map 123
  let t2 ← IO.monoNanosNow
  IO.println s!"  Hom application (20000x): {t2 - start'} ns"

  IO.println "--- Constructions ---"
  let start'' ← IO.monoNanosNow
  for _ in List.range 1000 do
    let _ := ProductRing integerRing integerRing
  let t3 ← IO.monoNanosNow
  IO.println s!"  Product creation (1000x): {t3 - start''} ns"

  IO.println "--- Invariants ---"
  let start''' ← IO.monoNanosNow
  for _ in List.range 50000 do
    let _ := krullDim integerRing
  let t4 ← IO.monoNanosNow
  IO.println s!"  Krull dimension (50000x): {t4 - start'''} ns"

  IO.println ""
  IO.println s!"Total elapsed: {t4 - start} ns"
where
  integerRing : CommutativeRing := {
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

def main : IO Unit :=
  runAllBenchmarks
