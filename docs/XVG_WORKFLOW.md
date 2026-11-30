# XVG workflow

## Overview

The XVG workflow is intended for users who have already generated analysis data, for example with GROMACS tools. It allows multiple XVG datasets to be loaded and compared, including datasets from different systems or simulation replicas.

This is the most suitable workflow when the goal is to compare several systems or replicas without loading full trajectories into the application.

## Typical procedure

1. Generate the desired analysis data with the appropriate GROMACS tools.
2. Keep the XVG files and their associated analysis protocol together.
3. Open MolDynLab and import the XVG datasets.
4. Check that each dataset represents the intended observable, selection, units, and time range.
5. Use the dataset-management and plotting controls to compare the selected datasets.
6. Export figures or session information as needed.

## Input quality

Before comparing datasets, verify that they represent equivalent observables. In particular, check:

- atom or residue selections used to generate each file;
- units and time units;
- simulation time range and sampling interval;
- chain or molecule definitions, where relevant;
- whether trajectories were aligned or otherwise processed before analysis.

Files should not be compared solely because they share a similar filename. Differences in selections or preprocessing can make apparently similar curves scientifically incomparable.

Consult the GROMACS documentation for the exact command-line options used to generate each XVG observable.
