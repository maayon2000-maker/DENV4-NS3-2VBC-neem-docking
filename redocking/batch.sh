#!/bin/bash
for s in 2 3 4 5; do ./run.sh 2VBC ADP ADP_2VBC_s$s $s; done
for s in 1 2 3; do ./run.sh 2JLS ADP ADP_2JLS_s$s $s; done
for L in F_quercetin Nimbandiol; do for R in 2VBC 2JLS; do for s in 1 2 3; do ./run.sh $R $L ${L}_${R}_s$s $s; done; done; done
echo ALLDONE > out/DONE
