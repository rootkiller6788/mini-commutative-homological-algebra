import Lake
open Lake DSL
package «mini-commutative-algebra» where
@[default_target]
lean_lib «MiniCommutativeAlgebra» where
  roots := #[`MiniCommutativeAlgebra]
require «mini-ring-theory-core» from "../../4. mini-abstract-algebra-galois/mini-ring-theory-core"
