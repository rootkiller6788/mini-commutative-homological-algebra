/-
# MiniHomologicalDimensions.Theorems.Main

Pillar theorems and total axiom inventory for homological dimensions.
-/

import MiniHomologicalDimensions.Theorems.Classification
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Pillar Theorems -/

structure Pillars where
  krullPrincipalIdeal : Axiom
  auslanderBuchsbaum : Axiom
  hilbertBurch : Axiom
  hilbertSyzygy : Axiom
  bassCharacterization : Axiom
  depthExtCharacterization : Axiom
  cohenMacaulayClassification : Axiom
  gorensteinClassification : Axiom
  regularLocalClassification : Axiom
  grothendieckLocalDuality : Axiom
  bettiNumbersInvariant : Axiom
  minimalResolutionUnique : Axiom

def pillars : Pillars where
  krullPrincipalIdeal := krullPrincipalIdealTheoremFull
  auslanderBuchsbaum := auslanderBuchsbaumTheorem
  hilbertBurch := hilbertBurchTheoremFull
  hilbertSyzygy := hilbertSyzygyTheoremFull
  bassCharacterization := bassTheoremCharacterization
  depthExtCharacterization := depthUniversalExt
  cohenMacaulayClassification := cohenMacaulayClassificationTheorem
  gorensteinClassification := gorensteinClassificationTheorem
  regularLocalClassification := regularLocalClassificationTheorem
  grothendieckLocalDuality := grothendieckLocalDualityTheorem
  bettiNumbersInvariant := bettiNumbersInvariant
  minimalResolutionUnique := minimalFreeResolutionUniversal

/-! ## Pillar Descriptions -/

def pillarDescriptions : List String :=
  [ "Krull Principal Ideal: ht(P) ≤ n for P minimal over n-generated ideal",
    "Auslander-Buchsbaum: pd(M) + depth(M) = depth(R) over regular local rings",
    "Hilbert-Burch: Perfect ideals of grade 2 have n×(n-1) matrix presentations",
    "Hilbert Syzygy: k[X₁,...,Xₙ] has global dimension n",
    "Bass Characterization: R is Gorenstein iff μ^d = 1 (type = 1)",
    "Depth via Ext: depth_I(M) = min{i | Ext^i(R/I, M) ≠ 0}",
    "Cohen-Macaulay: R is CM iff depth = dim iff every SOP is regular",
    "Gorenstein: R is Gorenstein iff id(R) < ∞ iff type(R) = 1",
    "Regular Local: R is regular iff gl.dim(R) < ∞ iff gl.dim = dim",
    "Grothendieck Local Duality: H^i_m(M)^∨ ≅ Ext^{d-i}(M, ω_R)",
    "Betti Numbers: β_i(M) = dim_k Tor_i^R(M, k) are invariants",
    "Minimal Resolution: Every f.g. module over Noetherian local has unique minimal free resolution" ]

/-! ## Total Axiom Inventory -/

def dimensionsTotalAxioms : AxiomSystem :=
  AxiomSystem.empty
    |>.addAxioms homologicalDimAxioms.axioms
    |>.addAxioms #[krullPrincipalIdealTheoremFull, krullHeightTheorem, krullGeneralizedPID]
    |>.addAxioms #[auslanderBuchsbaumTheorem, auslanderBuchsbaumRegular]
    |>.addAxioms #[hilbertBurchTheoremFull, hilbertBurchPerfect]
    |>.addAxioms #[hilbertSyzygyTheoremFull, hilbertSyzygyGlobalDim]
    |>.addAxioms #[bassTheoremCharacterization, bassFinitenessTheorem]
    |>.addAxioms #[depthLemma, depthSensitivity]
    |>.addAxioms #[reesTheoremDepth, vasconcelosTheorem]
    |>.addAxioms #[minimalFreeResolutionUniversal, bettiNumbersInvariant]
    |>.addAxioms #[koszulComplexUniversal, koszulSelfDuality]
    |>.addAxioms #[depthUniversalExt, depthUniversalKoszul]
    |>.addAxioms #[hilbertBurchResolutionUniversal]
    |>.addAxioms #[gorensteinPoincareDuality, gorensteinLocalDuality]
    |>.addAxioms #[grothendieckLocalDualityTheorem, dualizingComplexCohenMacaulay]
    |>.addAxioms #[bassNumbersUniversal, bassNumbersLocalDuality]
    |>.addAxioms #[cohenMacaulayClassificationTheorem, cmModuleClassification]
    |>.addAxioms #[gorensteinClassificationTheorem, gorensteinCanonicalModule]
    |>.addAxioms #[regularLocalClassificationTheorem, regularVsPolynomialRing]
    |>.addAxioms #[ciClassificationTheorem, ciGolod]
    |>.addAxioms #[hilbertBurchClassificationTheorem, hilbertBurchDeterminantal]
    |>.addAxioms #[determinantalRingCMTheorem, determinantalResolution]
    |>.addAxioms #[intersectionTheorem, hochsterDirectSummand, bassConjecture, rigidityConjecture]

/-! ## #eval tests -/

#eval "Theorems.Main: 12 pillar theorems"
#eval s!"Pillars: {pillarDescriptions.length} theorems"
#eval s!"Total homological dimension axioms: {dimensionsTotalAxioms.length}"
