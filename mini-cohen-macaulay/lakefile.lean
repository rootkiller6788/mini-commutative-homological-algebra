import Lake
open Lake DSL
package «mini-cohen-macaulay» where
@[default_target]
lean_lib «MiniCohenMacaulay» where
  roots := #[`MiniCohenMacaulay]
require «mini-commutative-algebra» from "../mini-commutative-algebra"
require «mini-local-cohomology» from "../mini-local-cohomology"
