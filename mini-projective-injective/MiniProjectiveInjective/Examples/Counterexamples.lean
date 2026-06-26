/-
# MiniProjectiveInjective.Examples.Counterexamples

Counterexamples illustrating edge cases and pathologies in
projective-injective theory.

## Coverage
- L6: Z/2Z as Z-module: not projective, not flat, not injective
- L6: Q as Z-module: flat but not projective
- L6: k[x]/(x^2) over k[x]: infinite projective dimension
- L6: Infinite product of Z: not free (Baer-Specker)
- L6: Q/Z: injective but not projective
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

/-! ## Z/2Z as a Z-module

Z/2Z (the cyclic group of order 2) as a Z-module is:
- Not projective: finite abelian groups are not free Z-modules
- Not flat: has torsion elements (1 （ Z/2Z has 2，1 = 0)
- Not injective: not divisible (can't divide 1 by 2 in Z/2Z)

This is the simplest example of a module with none of the
homological properties.
-/

/-! ## Q as a Z-module: Flat but not Projective

Q is:
- Flat (torsion-free over a PID => flat)
- NOT projective (not a free Z-module; Q is not a direct sum of
  copies of Z, as proved by Baer)

This shows that flat 』 projective in general. Over a PID,
flat = torsion-free, but projective = free. Since there exist
torsion-free non-free modules (like Q), flat 』 projective.
-/

/-! ## k[x]/(x^2) over k[x]

As a k[x]-module, k[x]/(x^2) has a minimal projective resolution:
  ... -> k[x] -> k[x] -> k[x]/(x^2) -> 0
where each differential is multiplication by x.

This resolution is infinite and periodic, so the projective
dimension of k[x]/(x^2) over k[x] is INFINITE.

This shows that not every module over a Noetherian ring has
finite projective dimension (unlike the case for regular rings).
-/

/-! ## Baer-Specker Group: Infinite Product of Z

The direct product Z^N = ’_{n（N} Z is NOT a free Z-module.
Consequently, an infinite product of projective modules
(Z is projective over Z) is NOT necessarily projective.

This is a famous counterexample due to Baer (1937) and Specker (1950).
It shows that the category of Z-modules does not satisfy AB4*
(the infinite product of projectives need not be projective).
-/

/-! ## Q/Z: Injective but Not Projective

Q/Z is:
- Injective: it is a divisible Z-module, and over Z,
  divisible <=> injective (Baer's criterion)
- NOT projective: it is a torsion group, hence not free,
  and not a direct summand of a free module

This is the standard example of an injective module that is
not projective, illustrating the asymmetry between the two
dual notions.
-/

#eval "Examples/Counterexamples: Z/2Z neither projective, flat, nor injective"
#eval "Examples/Counterexamples: Q flat not projective"
#eval "Examples/Counterexamples: k[x]/(x^2) infinite projective dimension"
#eval "Examples/Counterexamples: Baer-Specker infinite product not free"
#eval "Examples/Counterexamples: Q/Z injective not projective"

end MiniProjectiveInjective
