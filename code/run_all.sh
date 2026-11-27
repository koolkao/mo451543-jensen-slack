#!/bin/sh
# Reproduce every code/*.out file (exact rational arithmetic, Python 3 standard library; a few seconds).
cd "$(dirname "$0")"
for s in examples three_atom_family indep_family; do python3 -I "$s.py" > "$s.out"; done
