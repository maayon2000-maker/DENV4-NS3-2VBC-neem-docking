#!/bin/bash
cd "$(dirname "$0")"
V=${VINA:-vina}   # path to AutoDock Vina 1.2.5
for REC in 2VBC 2JLS; do
 for S in 1 2 3; do
  if [ $REC = 2VBC ]; then W="-6.0679 2.8496 20.8678 74.8931 57.6001 92.1773"; ST="-6.73 2.97 12.04"; else W="4.98 1.20 -0.76 60.81 67.23 55.25"; ST="8.5 8.8 18.6"; fi
  set -- $W
  $V --receptor ${REC}_rec.pdbqt --ligand ADP.pdbqt --center_x $1 --center_y $2 --center_z $3 --size_x $4 --size_y $5 --size_z $6 --exhaustiveness 8 --num_modes 9 --energy_range 3 --cpu 2 --seed $S --out out/ADP_${REC}_whole_s$S.pdbqt > out/ADP_${REC}_whole_s$S.log 2>&1
  set -- $ST
  $V --receptor ${REC}_rec.pdbqt --ligand ADP.pdbqt --center_x $1 --center_y $2 --center_z $3 --size_x 22.5 --size_y 22.5 --size_z 22.5 --exhaustiveness 8 --num_modes 9 --energy_range 3 --cpu 2 --seed $S --out out/ADP_${REC}_site_s$S.pdbqt > out/ADP_${REC}_site_s$S.log 2>&1
  echo done $REC $S >> progress.txt
 done
done
echo ALLDONE >> progress.txt
