#!/bin/bash
# usage: run.sh receptor ligand tag seed
REC=$1; LIG=$2; TAG=$3; SEED=$4
if [ "$REC" = "2VBC" ]; then CX=-6.0679; CY=2.8496; CZ=20.8678; SX=74.8931; SY=57.6001; SZ=92.1773;
else CX=4.98; CY=1.20; CZ=-0.76; SX=60.81; SY=67.23; SZ=55.25; fi
/tmp/rd/vina --receptor ${REC}_rec.pdbqt --ligand $LIG.pdbqt --center_x $CX --center_y $CY --center_z $CZ --size_x $SX --size_y $SY --size_z $SZ --exhaustiveness 8 --num_modes 9 --energy_range 3 --cpu 2 --seed $SEED --out out/${TAG}.pdbqt > out/${TAG}.log 2>&1
