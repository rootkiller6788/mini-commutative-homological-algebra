/-
# Benchmark: Core Coverage for Homological Dimensions
Coverage report: counts of definitions, structures, axioms, and theorems.
-/

import MiniHomologicalDimensions

open MiniHomologicalDimensions

def coreDefinitions : List String :=
  [ "krullDim", "projectiveDimension", "injectiveDimension", "flatDimension",
    "weakDimension", "globalDimension", "finitisticDimension",
    "depth", "hilbertFunction", "hilbertPolynomial",
    "bassNumbers", "type", "cohenMacaulayType",
    "RegularSequence", "KoszulComplex", "MinimalFreeResolution",
    "Syzygy", "poincareSeries", "BassInvariants",
    "HilbertSeries", "HilbertBurchResolution" ]

def totalCoverageReport : String :=
  s!"Definitions: {coreDefinitions.length} | " ++
  "KrullDim axioms: 3 | Dimension axioms: 5 | Depth axioms: 3 | " ++
  "Hilbert axioms: 3 | Koszul axioms: 2 | HilbertBurch axioms: 1 | " ++
  "Bass axioms: 2 | CM/Gorenstein axioms: 2 | Serre axioms: 2 | " ++
  s!"Total base axioms: {homologicalDimAxioms.length}" ++ " | " ++
  s!"Total all axioms: {dimensionsTotalAxioms.length}"

#eval s!"Core Coverage: {totalCoverageReport}"
