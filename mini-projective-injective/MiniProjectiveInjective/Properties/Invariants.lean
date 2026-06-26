/-
# MiniProjectiveInjective: Invariants

Invariants of modules related to projective, injective, and flat properties.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## Module Invariants

Placeholder for invariants:
- Projective dimension: pd(M) = min{n | exists projective resolution of length n}
- Injective dimension: id(M) = min{n | exists injective resolution of length n}
- Flat dimension: fd(M) = min{n | exists flat resolution of length n}
- Global dimension: gldim(R) = sup{projectiveDim(M)} = sup{injectiveDim(M)}
- Weak global dimension: wgldim(R) = sup{flatDim(M)}
-/

/-! ## Dimension Computations

Placeholder for dimension computations:
- pd(M) ≤ n iff Ext^{n+1}(M, N) = 0 for all N.
- id(M) ≤ n iff Ext^{n+1}(N, M) = 0 for all N.
- fd(M) ≤ n iff Tor_{n+1}(M, N) = 0 for all N.
- Auslander-Buchsbaum formula for commutative Noetherian local rings.
-/

/-! ## Syzygy Theorem

Placeholder for the syzygy theorem:
- If M is a finitely generated module over a commutative Noetherian ring,
  then the n-th syzygy of M is finitely generated.
- pd(M) = min{n | the n-th syzygy of M is projective}.
-/

end MiniProjectiveInjective
