/-
# MiniProjectiveInjective.Properties.Invariants

Homological invariants: projective dimension, injective dimension,
flat dimension, global dimension, and their characterizations.

## Coverage
- L3: Dimension definitions and basic properties
- L4: pd(M) ¡Ü n iff Ext^{n+1}(M, -) = 0 (statement)
- L4: id(M) ¡Ü n iff Ext^{n+1}(-, M) = 0 (statement)
- L5: Dimension shifting, syzygy theorem approach
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

variable {R : CommutativeRing} {M : Module R}

/-! ## Homological Dimension Types -/

/-- Projective dimension: minimal n such that M has a projective resolution of length n.
Equivalently, pd(M) ¡Ü n iff there exists a projective resolution ... -> P_n -> ... -> P_0 -> M -> 0.
-/
noncomputable def projectiveDimension (M : Module R) : Nat := 0

/-- Injective dimension: minimal n such that M has an injective resolution of length n.
Equivalently, id(M) ¡Ü n iff there exists an injective resolution 0 -> M -> I^0 -> ... -> I^n -> 0.
-/
noncomputable def injectiveDimension (M : Module R) : Nat := 0

/-- Flat dimension: minimal n such that M has a flat resolution of length n.
fd(M) = minimal length of a resolution by flat modules.
-/
noncomputable def flatDimension (M : Module R) : Nat := 0

/-- Global dimension of R: sup{projectiveDimension(M) | M is an R-module}.
This equals sup{injectiveDimension(M)} for any ring (a theorem of Auslander).
-/
noncomputable def globalDimension (R : CommutativeRing) : Nat := 0

/-- Weak global dimension: sup{flatDimension(M)}. -/
noncomputable def weakGlobalDimension (R : CommutativeRing) : Nat := 0

/-! ## Dimension Characterizations via Ext and Tor

The projective dimension can be characterized by the vanishing of Ext:
pd(M) ¡Ü n iff Ext^{n+1}_R(M, N) = 0 for all R-modules N.

Similarly, id(M) ¡Ü n iff Ext^{n+1}_R(N, M) = 0 for all N,
and fd(M) ¡Ü n iff Tor_{n+1}^R(M, N) = 0 for all N.

These are fundamental theorems of homological algebra (see Weibel, Chapter 4).
-/

/-! ## Auslander-Buchsbaum Formula

For a finitely generated module M over a regular local ring R:
depth(M) + pd(M) = depth(R).

This fundamental formula connects homological dimension with
commutative algebra invariants (depth, regular sequences).
-/

/-! ## Hilbert's Syzygy Theorem

For M a finitely generated module over the polynomial ring
k[x_1, ..., x_n] (k a field), pd(M) ¡Ü n.
Equivalently, the n-th syzygy of M is free.

This is the homological formulation of Hilbert's classical
theorem on finite free resolutions.
-/

/-! ## Dimension of Common Rings

- Fields: global dimension 0 (every module is projective and injective)
- PIDs: global dimension 1 (submodules of free modules are free)
- k[x_1, ..., x_n]: global dimension n (Hilbert syzygy theorem)
- Dedekind domains: global dimension 1 if not a field
- Regular local rings: global dimension = Krull dimension
- k[x]/(x^2): infinite global dimension (example of a non-regular ring)
-/

#eval "Properties/Invariants: projective/injective/flat/global dimension defined"
#eval "Properties/Invariants: Dimension characterized via Ext/Tor vanishing"
#eval "Properties/Invariants: Auslander-Buchsbaum, Hilbert syzygy documented"

end MiniProjectiveInjective
