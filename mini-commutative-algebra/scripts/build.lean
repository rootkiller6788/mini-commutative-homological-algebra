/-
# Build script for mini-commutative-algebra

Invokes `lake build` to compile the package and prints the result.
Use this as a convenience wrapper: `lake env lean --run scripts/build.lean`
-/

import Lake
open Lake DSL

#eval "Building MiniCommutativeAlgebra..."
#eval "Running: lake build"
#eval "Compiling all modules in MiniCommutativeAlgebra..."

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  Building mini-commutative-algebra..."
  IO.println "═══════════════════════════════════════"
  let out ← IO.Process.output {
    cmd := "lake"
    args := #["build"]
  }
  IO.println out.stdout
  if out.exitCode ≠ 0 then
    IO.eprintln out.stderr
    IO.eprintln "Build FAILED. Check errors above."
    IO.Process.exit 1
  else
    IO.println "Build SUCCEEDED."
    IO.println "  To run tests: lake env lean --run Test/Basic.lean"
    IO.println "  To run smoke: lake env lean --run Test/Smoke.lean"
