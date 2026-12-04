# Scientific methods and interpretation

## RMSD

Root-mean-square deviation (RMSD) quantifies the average positional deviation of a selected set of atoms from a reference after the specified fitting procedure. Its interpretation depends on the atom selection, reference structure, and alignment protocol.

For ligand analysis, fitting the ligand to the protein backbone evaluates ligand-pose stability relative to the receptor frame. Fitting the ligand to itself instead emphasizes internal conformational changes and does not measure positional stability in the binding site. These are different observables and should not be treated as interchangeable.

## RMSD 2D (Backbone)

RMSD 2D is a symmetric all-against-all matrix in which each selected trajectory frame is compared with every other selected frame. Both matrix axes represent trajectory time; each cell reports the backbone RMSD between the corresponding pair of frames. The diagonal is zero by definition.

The XTC workflow selects backbone N, Cα, and C atoms automatically. Each sampled frame is aligned once to the same reference used for the conventional backbone RMSD (the supplied structure or the first processed frame). Pairwise values are then calculated directly between coordinates in this common reference frame, with mass weighting. No additional independent least-squares fit is performed for each frame pair. Consequently, this matrix retains differences in relative orientation/position within the common fitted frame and is not equivalent to a matrix in which every pair is independently re-fitted.

The general XTC stride determines which frames enter the matrix. The matrix is exported as a numerical CSV; heatmap axes are in ns and the RMSD color scale uses the selected length unit. The workload grows approximately as the square of the number of sampled frames and also depends on the number of selected backbone atoms. To protect browser memory and responsiveness, the implementation limits the matrix to 600 frames and 80 million estimated atom-pair comparisons. If either limit is exceeded, RMSD 2D is skipped with a warning while other selected analyses can still complete. Increase the general stride for larger trajectories.

Low-RMSD blocks indicate pairs of times with similar structures in the common reference frame. Blocks away from the diagonal can suggest revisitation of a previously sampled conformation. High-RMSD regions indicate more different conformations. These patterns help describe conformational sampling but do not by themselves establish equilibrium, convergence, or biological function.

## RMSF

Root-mean-square fluctuation (RMSF) describes the positional fluctuations of selected atoms or residues over the analyzed trajectory after alignment. Per-residue RMSF is commonly used to inspect local flexibility. Comparisons require consistent atom selections, residue mapping, alignment, and time windows.

## Mean Cα-lDDT

Mean Cα-lDDT is a Cα-based adaptation of local distance-difference testing. It evaluates whether distances between pairs of Cα atoms are preserved relative to a selected reference. Candidate residue pairs are defined from the reference structure using a 15 Å Cα–Cα distance cutoff. For each pair, the absolute difference between its reference distance and its distance in a trajectory frame is evaluated against thresholds of 0.5, 1, 2, and 4 Å. The four threshold indicators are averaged, and pair contributions are assigned to the participating residues.

The per-residue score is averaged across all trajectory frames selected by the general XTC stride and is reported on a 0–100 scale. The reference can be the supplied PDB/GRO structure or the first processed trajectory frame. The heatmap provides total, intra-chain, aggregate inter-chain, and individual chain-pair interface views, with chain selection where applicable. The CSV contains per-residue scores, and the PDB output stores the total Mean Cα-lDDT in the B-factor field. This is not AlphaFold pLDDT.

The lDDT calculation compares local distances and does not require global superposition. It is not a direct measure of positional mobility, conformational stability, binding affinity, or biological function. Intra-chain and inter-chain scores answer different questions and depend on the chain identities and reference arrangement. For display, the heatmap can downsample its time axis and visually summarize long runs of high-scoring residues; these display optimizations do not change the underlying per-residue CSV/PDB mean values.

## Radius of gyration

The radius of gyration (Rg) describes the spatial distribution of a selected set of atoms around its center of mass. It is often used as a global compactness descriptor. Rg alone does not establish whether a protein is correctly folded, stable, or biologically functional.

## Contact frequency

Contact frequency reports how often the specified residue-level contact criterion is satisfied over the analyzed frames. In the XTC workflow, contacts are based on minimum atom-to-atom distance, and each protein residue is counted no more than once per frame.

Contact results depend on the distance criterion, atom selections, trajectory sampling, periodic-boundary treatment, and frame window. The current XTC implementation does not apply an additional minimum-image periodic-boundary correction; users should prepare trajectories appropriately and account for this limitation when interpreting results.

## Comparing systems and replicas

Meaningful comparisons require consistent simulation protocols and analysis definitions. Check that systems use compatible:

- force fields, protonation states, cofactors, ligands, and solvent models;
- equilibration and production protocols;
- atom selections, alignment references, and residue mappings;
- analysis windows, sampling intervals, and units.

Replicas provide information about reproducibility and sampling variability. A single trajectory, a visually smooth curve, or a low RMSD value is not by itself evidence of convergence or binding affinity.

## Scope and limitations

MolDynLab is an analysis and visualization tool. It does not independently validate force-field parameters, metal coordination, ligand parameterization, simulation convergence, statistical significance, or biological relevance. These require domain-specific assessment and, where appropriate, independent validation methods.

Always report the software version, input preparation, selections, analysis parameters, and sampling window used to obtain results.
