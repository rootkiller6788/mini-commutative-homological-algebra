import Lake
open Lake DSL
package «mini-projective-injective» where
@[default_target]
lean_lib «MiniProjectiveInjective» where
  roots := #[`MiniProjectiveInjective]
require «mini-commutative-algebra» from "../mini-commutative-algebra"
require «mini-homological-algebra» from "../mini-homological-algebra"
