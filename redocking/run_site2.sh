#!/bin/bash
# run_site2.sh receptor_pdbqt tag seed exh boxsize
/tmp/rd/vina --receptor $1 --ligand ADP.pdbqt --center_x 8.5 --center_y 8.8 --center_z 18.6 --size_x $5 --size_y $5 --size_z $5 --exhaustiveness $4 --num_modes 9 --energy_range 3 --cpu 2 --seed $3 --out out/V_$2.pdbqt > out/V_$2.log 2>&1
