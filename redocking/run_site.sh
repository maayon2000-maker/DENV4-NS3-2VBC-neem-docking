#!/bin/bash
# usage: run_site.sh receptor ligand tag seed exhaustiveness  (box centred on crystal ADP, 22.5 A cube)
REC=$1; LIG=$2; TAG=$3; SEED=$4; EX=$5
if [ "$REC" = "2VBC" ]; then CX=-6.73; CY=2.97; CZ=12.04; else CX=8.5; CY=8.8; CZ=18.6; fi
SZB=${6:-22.5}
/tmp/rd/vina --receptor ${REC}_rec.pdbqt --ligand $LIG.pdbqt --center_x $CX --center_y $CY --center_z $CZ --size_x $SZB --size_y $SZB --size_z $SZB --exhaustiveness $EX --num_modes 9 --energy_range 3 --cpu 2 --seed $SEED --out out/${TAG}.pdbqt > out/${TAG}.log 2>&1
