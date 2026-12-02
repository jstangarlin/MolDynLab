# MolDynLab

**MolDynLab v2.0** is a browser-based tool for analyzing and visualizing molecular dynamics (MD) simulation data, with workflows designed for structural biology research.

The application brings together analysis of precomputed GROMACS `.xvg` data and optional processing of prepared GROMACS `.xtc` trajectories. It is distributed as a single HTML application and does not require a dedicated backend server.

> **Version:** 2.0  
> **Repository:** https://github.com/jstangarlin/MolDynLab

## Main capabilities

- **RMSD** analysis and visualization.
- **RMSF** analysis, including per-chain workflows where supported by the selected input.
- **Radius of gyration (Rg)** analysis.
- **Contact frequency** analysis.
- Import and compare multiple XVG datasets, including datasets from different systems or replicas.
- Optional XTC trajectory processing in the browser. The XTC workflow processes one system/replica at a time.
- Dataset management, scientific data validation, analysis metadata, session export, and figure export tools.

The available analyses and controls depend on the input format. See the workflow documentation before preparing data.

## Windows Desktop option

MolDynLab can also be launched in a dedicated application window on Windows using Microsoft Edge or Google Chrome. This is a lightweight desktop launcher for the same HTML application — it is **not** a native EXE installer.

**[Download the complete repository ZIP](https://github.com/jstangarlin/MolDynLab/archive/refs/heads/main.zip)**, extract it, then run **desktop/Instalar_no_Desktop.bat**. The script creates a **MolDynLab** shortcut on the Windows Desktop and opens the application. For details, see [the Windows Desktop instructions](desktop/README.md).

Requirements: Windows 10/11, Microsoft Edge or Google Chrome, and internet access for the current CDN-hosted Plotly and JSZip libraries. Keep the extracted project folder in place after installing the shortcut.

## Getting started

1. Download `app/MolDynLab_v2.0.html` from this repository.
2. Open the HTML file in a modern desktop browser.
3. Load your XVG analysis files, or use the XTC workflow with a prepared trajectory and its matching structure file.

The current HTML version loads Plotly and JSZip from public CDNs. An internet connection is therefore required when opening the application unless these dependencies are made available locally. The application itself does not require a hosted backend.

## Data handling and privacy

Analysis is performed in the browser. The application does not require users to upload trajectory or analysis files to a MolDynLab server. The current HTML references external CDN-hosted JavaScript libraries (Plotly and JSZip); this means the browser contacts those providers to load the libraries. Do not interpret this as a formal security audit or a guarantee about browser extensions, network monitoring, or the user's environment.

## Documentation

- [Installation and launch](docs/INSTALLATION.md)
- [XVG workflow](docs/XVG_WORKFLOW.md)
- [XTC workflow](docs/XTC_WORKFLOW.md)
- [Scientific methods and interpretation](docs/SCIENTIFIC_METHODS.md)

## Important scientific notes

MolDynLab visualizes and analyzes the data supplied by the user. It does not replace validation of the simulation setup, trajectory preparation, atom selections, topology, equilibration, sampling adequacy, or statistical treatment. Results should be interpreted in the context of the underlying simulation protocol.

For XTC analysis, the trajectory must already be prepared and must match the accompanying structure in atom count and atom order. MolDynLab does not perform GROMACS trajectory preprocessing.

## Project status

This repository contains the v2.0 application and its initial documentation. The software is under active development. Please report reproducible bugs and feature requests through the GitHub issue tracker.

## License

MolDynLab is released under the [MIT License](LICENSE). You are free to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the software, subject to preserving the copyright and permission notices. The license does not require publication of modifications.
