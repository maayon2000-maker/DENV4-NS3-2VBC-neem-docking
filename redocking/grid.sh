#!/bin/bash
for rec in 2JLS_rec 2JLS_recMn; do for box in 15 20 25; do for s in 1 2 3 4 5; do
  ./run_site2.sh $rec.pdbqt ${rec}_b${box}_e8_s$s $s 8 $box
done; done; done
echo done > out/GRID_DONE
