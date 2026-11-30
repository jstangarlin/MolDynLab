# XTC workflow

## Overview

MolDynLab includes an optional workflow for processing prepared GROMACS XTC trajectories in the browser. Unlike the XVG workflow, which can compare multiple imported datasets, the XTC workflow loads one system/replica at a time.

## Required inputs

- A prepared `.xtc` trajectory.
- A matching `.pdb` or `.gro` structure file.

The structure file must have exactly the same atom count and atom order as the trajectory. A mismatch can cause incorrect selections or prevent processing.

## Prepare the trajectory with GROMACS first

MolDynLab does not preprocess trajectories. Prepare the trajectory externally with GROMACS before loading it. The intended input is a trajectory that has already been made whole, centered as appropriate, and fitted to the desired reference frame. For RMSD/RMSF workflows, use a consistent protein-backbone alignment protocol.

The exact preprocessing commands depend on the system, topology, periodic boundary conditions, and analysis objective. Keep a record of the GROMACS commands and selections used.

## Analysis behavior

- RMSD and RMSF alignment uses backbone N, CA, and C atoms.
- The time-window controls apply to RMSF and Contact Frequency. RMSD and radius of gyration use the full loaded trajectory.
- Contact frequency is based on minimum atom-to-atom distance. A protein residue is counted at most once per frame.
- The current contact workflow does not apply an additional minimum-image periodic-boundary correction. Therefore, trajectory preparation and periodic-boundary handling must be considered before interpreting contacts.

## Practical recommendations

1. Confirm atom count and atom order between the XTC and structure files.
2. Verify that the trajectory is whole and appropriately centered/fitted for the intended analysis.
3. Test the workflow on a short trajectory segment first.
4. Record the trajectory preprocessing and analysis selections.
5. Analyze replicas separately and compare their resulting observables using exported XVG data where appropriate.
