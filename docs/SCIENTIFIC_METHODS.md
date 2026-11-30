# Scientific methods and interpretation

## RMSD

Root-mean-square deviation (RMSD) quantifies the average positional deviation of a selected set of atoms from a reference after the specified fitting procedure. Its interpretation depends on the atom selection, reference structure, and alignment protocol.

For ligand analysis, fitting the ligand to the protein backbone evaluates ligand-pose stability relative to the receptor frame. Fitting the ligand to itself instead emphasizes internal conformational changes and does not measure positional stability in the binding site. These are different observables and should not be treated as interchangeable.

## RMSF

Root-mean-square fluctuation (RMSF) describes the positional fluctuations of selected atoms or residues over the analyzed trajectory after alignment. Per-residue RMSF is commonly used to inspect local flexibility. Comparisons require consistent atom selections, residue mapping, alignment, and time windows.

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
