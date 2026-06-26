#!/bin/bash
# Smoke check script for mini-local-cohomology
echo "mini-local-cohomology check..."
lake build 2>&1 && echo "BUILD OK" || echo "BUILD FAILED"
