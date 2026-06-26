import Lake
open Lake DSL
package «mini-local-cohomology» where
@[default_target]
lean_lib «MiniLocalCohomology» where
  roots := #[`MiniLocalCohomology]
require «mini-commutative-algebra» from "../mini-commutative-algebra"
require «mini-derived-functor» from "../mini-derived-functor"
