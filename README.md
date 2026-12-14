# Data and scripts: fluorinated neem phytochemicals vs DENV4 NS3 protease-helicase (PDB 2VBC)

Supporting data for the manuscript "Fluorinated neem (Azadirachta indica) phytochemicals as predicted ligands of the dengue virus serotype 4 NS3 helicase: a docking, density functional theory, molecular dynamics and MM-GBSA study" (submitted to Access Microbiology).

All results here are **computational predictions** (docking, molecular dynamics, MM-GBSA, DFT).
No experimental activity was measured.

## Folder guide

| Folder | What it holds | Used for |
|---|---|---|
| `docked_complexes_fluorinated/` | Docked protein-ligand complexes (PDB), seven fluorinated analogues (F quercetin and F ellagic acid are the two carried forward) | Docking results, Table 1 |
| `redocking/rerun_v2/` | **Independent re-docking of ADP (final set):** inputs, `run_redocking.sh` (Vina 1.2.5, seeds 1-3, whole-protein and 22.5 A site boxes, 2VBC and 2JLS), all outputs, `analyze.py` and `redock_results.json` | Supplement 1, Tables S11, S12 |
| `redocking/` (other files) | Earlier trial runs and scripts of the redocking checks, kept for transparency; the final results are in `rerun_v2/` | - |
| `md_setup_F_quercetin/` | GROMACS topology, SwissParam ligand files, em/ions `.mdp`, `em.log` | Methods 2.6 |
| `md_protocol/` | `newbox.gro` (the solute in the simulation box, before solvation), `nvt.mdp` (taken from one of the runs; the authors state the same settings were used for all systems), `npt.mdp` and `production.mdp` (supplied by the authors as text; the original file names were not recorded) | Methods 2.6, Supplement 5 |
| `md_analysis/` | GROMACS `.xvg` analyses of the three reported complexes (`F_quercetin/`, `F_ellagic_acid/`, `Nimbandiol/`: RMSD, Rg, H-bonds, total and per-residue SASA, RMSF), 100 ns, 10,001 frames. In `rmsd.xvg` (used in the paper) and `rmsd_ligand.xvg` the ligand RMSD was calculated with different groups; the paper uses `rmsd.xvg`. | Results, Table 4, Tables S14, S16 |
| `mmgbsa/` | gmx_MMPBSA v1.6.5 results (CSV) and per-residue decomposition (`.dat`) for the three complexes | Results Section 3.7, Tables S15, S17 |
| `dft_gaussian_logs/` | Gaussian output files (B3LYP/6-311G, optimisation + frequencies) | DFT section |
| `scripts/` | `block_analysis_and_contact_check.py` (MM-GBSA block analysis, contact check), `verify_md_summaries.py` (recomputes the SASA, RMSF, RMSD-continuity and H-bond numbers), `decomp_deltas_total.json` (per-residue MM-GBSA terms, complex - receptor - ligand, three complexes), `block_analysis_results.json` (block-analysis output for the three complexes) | Tables S14-S17 |
| `supplementary_information/` | The five Supplementary Information files (Word) and the combined PDF submitted with the article | Supplement |

## Software (versions as reported in the manuscript)
AutoDock Vina 1.2.5 (via PyRx for the main screen), GROMACS (pdb2gmx, minimisation, ion addition and NVT: 2023.3-Ubuntu; NPT, production and trajectory analyses: 2024.4), CHARMM27 force field with TIP3P water, SwissParam for ligand parameters, gmx_MMPBSA 1.6.5, Gaussian 09W.
Python scripts need Python 3 with NumPy only (see the header of each script).

## Known limitations of this deposit (stated openly)
1. **Single MD run per complex.** No replicates. No positive or negative control simulations.
2. **Periodic-boundary artefact (Nimbandiol and F ellagic acid).** The ligand-RMSD series of both trajectories contains jumps > 1 nm between consecutive 10 ps frames (Nimbandiol 164, F ellagic acid 913), and the protein RMSD trace also jumps (294 and 427; Table S16). For F ellagic acid, 25 of the 50 MM-GBSA frames show no ligand contact (Nimbandiol: 15 of 50). Their RMSD, hydrogen-bond, MM-GBSA and per-residue results are therefore provisional, and the F ellagic acid simulation is reported as a limitation in the manuscript. The F quercetin trajectory has no such jump. The trajectories were not re-processed.
3. **Not included:** the Nimbandiol and F ellagic acid topology/box files, raw trajectories (`.xtc`) and run input files (`.tpr`). The solute–box distance (2.0 nm) is derived from the box file `newbox.gro`, not from a recorded command. The MM-GBSA input given in Supplementary Information 5 (Table S19) was supplied by the authors; the program version of the reported run should be confirmed from its `_GMXMMPBSA_info` file.
4. The Gaussian log files are named by the original job labels; the formula inside each log should be checked against the file name before reuse.
5. `topol.top` in `md_setup_F_quercetin/` has its `[ molecules ]` entries for the ligand and water on one line (`JZ4  1SOL  ...`). GROMACS reads this as JZ4 x1 followed by the water count on the next line. Re-type it on two lines before reuse.
6. Files in `md_setup_F_quercetin/` are named `3HTB_*` / `jz4.*` for historical reasons; the receptor is PDB 2VBC.
7. Ligand parameters (SwissParam) were generated for neutral molecules; phenolic hydroxyls may ionise near physiological pH and this was not tested.

## How to reuse
1. Open a `docked_complexes_fluorinated/*.pdb` file in PyMOL or UCSF ChimeraX to inspect a pose.
2. To repeat redocking, see `redocking/rerun_v2/run_redocking.sh` (Vina 1.2.5 must be installed).
3. To repeat the MM-GBSA block analysis and contact check: `python scripts/block_analysis_and_contact_check.py .` from the repository root (Python 3 + NumPy). It reproduces the mean, SD over frames and block SEM reported in Table S15. `python scripts/verify_md_summaries.py` recomputes the numbers of Tables S14 and S16.

## Licence
Data: CC BY 4.0. Scripts: MIT. See `LICENSE`.

## Citation
See `CITATION.cff`.

## Contact
Mohammad Motahar Hossain Ayon, ma.ayon2000@gmail.com
