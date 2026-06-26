/-
# Clean script for mini-commutative-algebra

Invokes `lake clean` to remove build artifacts.
Use: `lake env lean --run scripts/clean.lean`
-/

import Lake
open Lake DSL

#eval "Cleaning MiniCommutativeAlgebra build artifacts..."
#eval "Running: lake clean"
#eval "Removing compiled .olean files and build directory..."

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  Cleaning mini-commutative-algebra..."
  IO.println "═══════════════════════════════════════"
  let out ← IO.Process.output {
    cmd := "lake"
    args := #["clean"]
  }
  IO.println out.stdout
  if out.exitCode ≠ 0 then
    IO.eprintln out.stderr
    IO.eprintln "Clean encountered issues. Check errors above."
    IO.Process.exit 1
  else
    IO.println "Clean SUCCEEDED. Build artifacts removed."
    IO.println "  Rebuild with: lake env lean --run scripts/build.lean"
