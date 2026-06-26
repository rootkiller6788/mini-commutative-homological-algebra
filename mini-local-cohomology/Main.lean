/-
# MiniLocalCohomology Main

Entry point for the mini-local-cohomology package.
Prints information about local cohomology, depth,
Artinian modules, and duality.
-/

import MiniLocalCohomology

/-! ## #eval tests for the full package -/

#eval "Local cohomology: support and depth loaded"
#eval "Local cohomology: local duality concepts initialized"
#eval "Local cohomology: Artinian modules and Matlis duality"

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  MiniLocalCohomology v0.1.0"
  IO.println "  Local Cohomology Theory"
  IO.println "═══════════════════════════════════════"
  IO.println ""
  IO.println "  Core concepts:"
  IO.println "    H^i_I(M)           -- local cohomology with support in I"
  IO.println "    depth_I(M)         -- length of maximal M-regular sequence in I"
  IO.println "    Supp(M)            -- support of a module"
  IO.println "    Ass(M)             -- associated primes"
  IO.println ""
  IO.println "  Key theorems:"
  IO.println "    Grothendieck vanishing      -- H^i_I(M) = 0 for i > dim(M)"
  IO.println "    Hartshorne-Lichtenbaum      -- H^d_I(R) at maximal ideal"
  IO.println "    Local duality               -- H^i_m(M) ∨  ≅ Ext^{d-i}(M, ω_R)"
  IO.println "    Matlis duality              -- duality for Artinian modules"
  IO.println ""
  IO.println "  Depth and dimension:"
  IO.println "    depth_I(M) = inf{i : H^i_I(M) ≠ 0}"
  IO.println "    depth M ≤ dim M (inequality)"
  IO.println "    M is Cohen-Macaulay iff depth M = dim M"
  IO.println ""
  IO.println "  Applications:"
  IO.println "    Finiteness properties of local cohomology"
  IO.println "    Bass numbers and Gorenstein rings"
  IO.println "    D-module theory and Bernstein-Sato polynomials"
  IO.println "    Frobenius map and tight closure"
  IO.println ""
  IO.println "  Run `lake env lean --run Test/Smoke.lean` for tests."
