#!/bin/bash
set -e
echo "=== mini-homological-algebra ==="

echo ""
echo "[1/4] lake build ..."
lake build

echo ""
echo "[2/4] Smoke tests ..."
lake env lean --run Test/Smoke.lean

echo ""
echo "[3/4] Core tests ..."
lake env lean --run Test/Core/Basic.lean
lake env lean --run Test/Core/Laws.lean
lake env lean --run Test/Core/Objects.lean

echo ""
echo "[4/4] Property and theorem tests ..."
lake env lean --run Test/Properties.lean
lake env lean --run Test/Theorems.lean

echo ""
echo "=== All checks passed ==="
