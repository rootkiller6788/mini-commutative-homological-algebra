import Lake
open Lake DSL
package «mini-homological-dimensions» where
@[default_target]
lean_lib «MiniHomologicalDimensions» where
  roots := #[`MiniHomologicalDimensions]
require «mini-logic-kernel» from "../../0. mini-math-kernel/mini-logic-kernel"
require «mini-object-kernel» from "../../0. mini-math-kernel/mini-object-kernel"
require «mini-axiom-kernel» from "../../0. mini-math-kernel/mini-axiom-kernel"
require «mini-theory-dependency-kernel» from "../../0. mini-math-kernel/mini-theory-dependency-kernel"
require «mini-commutative-algebra» from "../mini-commutative-algebra"
require «mini-cohen-macaulay» from "../mini-cohen-macaulay"
require «mini-projective-injective» from "../mini-projective-injective"
require «mini-homological-algebra» from "../mini-homological-algebra"
