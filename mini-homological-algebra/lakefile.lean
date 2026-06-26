import Lake
open Lake DSL
package «mini-homological-algebra» where
@[default_target]
lean_lib «MiniHomologicalAlgebra» where
  roots := #[`MiniHomologicalAlgebra]
require «mini-commutative-algebra» from "../mini-commutative-algebra"
