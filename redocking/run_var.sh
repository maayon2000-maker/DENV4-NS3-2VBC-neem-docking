#!/bin/bash
# usage: run_var.sh receptor_pdbqt_basename tag seed exhaustiveness boxsize
/tmp/rd/vina --receptor $1.pdbqt --ligand ADP.pdbqt --center_x 8.5 --center_y 8.8 --center_z 18.6 --size_x $5 --size_y $5 --size_z $5 --exhaustiveness $4 --num_modes 9 --energy_range 4 --cpu 2 --seed $3 --out out/$2.pdbqt > out/$2.log 2>&1
