import Lake
open Lake DSL

package «mini-spectral-sequence» where

@[default_target]
lean_lib «MiniSpectralSequence» where
  roots := #[`MiniSpectralSequence]

require «mini-homological-algebra» from "../mini-homological-algebra"
require «mini-derived-functor» from "../mini-derived-functor"
