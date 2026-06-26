import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

/-
# Spectral Sequence Laws

Structural laws governing spectral sequences:
- The differential on page r satisfies d_r ∘ d_r = 0.
- The page E_{r+1} is the cohomology of (E_r, d_r).
- Convergence and naturality constraints.
- Functoriality of spectral sequences with respect to morphisms of filtered complexes.
- The comparison theorem: a morphism of spectral sequences that is an
  isomorphism on some page induces an isomorphism on subsequent pages.
- Exact couples encode the relationship between successive pages.
- The derived couple construction (E_r, d_r) → (E_{r+1}, d_{r+1}).
- Edge homomorphisms provide natural maps from the limit to the E_2-page.
- The abutment (limit term) is independent of the chosen filtration
  up to canonical isomorphism.
- Filtration of the limit: the abutment H^* carries a decreasing
  filtration F^p H^* such that E_∞^{p,q} ≅ F^p H^{p+q} / F^{p+1} H^{p+q}.
- Multiplicative structure: a spectral sequence of algebras carries
  a compatible product structure on each page.
- Leibniz rule: d_r(x·y) = d_r(x)·y + (-1)^{|x|} x·d_r(y).
- Naturality of the transgression map.
- Zeeman comparison theorem for spectral sequences of double complexes.
- The edge homomorphism natural transformation.
- The five-term exact sequence naturality.
- Degeneration criteria: if E_r = E_∞ then the differentials vanish.
- The Moore-Smith convergence condition.
- Cartan-Eilenberg systems as an equivalent formulation.
- The mapping lemma: a morphism of filtered complexes inducing an
  isomorphism on E_2 or E_1 converges to an isomorphism on the limit.
- The spectral sequence of a double complex: column filtration vs.
  row filtration produce potentially different abutments.
- The sign convention for the transgression.
- The Boardman condition for strong convergence.
- The Eilenberg-MacLane convergence condition for exhaustive filtrations.
- Conditional convergence: when the spectral sequence is half-plane
  and the filtration is finite in each degree.
- The effect of reindexing on the spectral sequence pages.
- Naturality of the Bockstein spectral sequence.
- Functoriality under pullback and base change.
- Local-to-global spectral sequence naturality.
- The Grothendieck spectral sequence comparison theorem.
- Equivariant spectral sequences and naturality under group actions.
-)

end MiniSpectralSequence
