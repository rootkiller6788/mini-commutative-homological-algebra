/-
# MiniProjectiveInjective: Counterexamples

Counterexamples illustrating edge cases in projective-injective theory.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## Counterexamples

Placeholder for projective-injective counterexamples:
- Z/2Z as a Z-module: not projective (finite order, not free),
  not flat (has torsion), not injective.
- Q as a Z-module: flat (torsion-free over PID) but not projective
  (not free over Z).
- The Z-module Z/nZ is not flat for n > 1.
- Over k[x,y], the maximal ideal (x,y) is not projective.
- k[x]/(x^2) as module over k[x]: projective dimension is infinite.
- Infinite product of copies of Z is not a free Z-module (Baer-Specker).
- An injective module that is not projective: Q/Z over Z.
-/

/-! ## Non-Noetherian Anomalies

Placeholder for non-Noetherian counterexamples:
- Flat modules that are not projective over non-Noetherian rings.
- Injective modules over non-Noetherian rings may not decompose well.
-/

/-! ## Dimension Counterexamples

Placeholder for dimension counterexamples:
- A ring with infinite global dimension: k[x]/(x^2) has infinite global dimension.
- A ring with global dimension 0 is semisimple.
- A ring with global dimension 1 is hereditary.
-/

end MiniProjectiveInjective
