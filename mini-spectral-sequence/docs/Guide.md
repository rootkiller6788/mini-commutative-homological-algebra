# MiniSpectralSequence User Guide

## Overview

MiniSpectralSequence provides the `SpectralSequence` type and associated
constructions for spectral sequences in homological algebra. It is part
of the mini-everything-math ecosystem.

## Quick Start

```lean
import MiniSpectralSequence

open MiniSpectralSequence

-- Access the Grothendieck spectral sequence
def grSeq (R : CommutativeRing) : Prop := grothendieckSpectralSequence (R := R)
```
