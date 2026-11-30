# Installation and launch

## Requirements

- A modern desktop browser with JavaScript enabled.
- An internet connection when using the current standalone HTML build, because Plotly and JSZip are loaded from public CDNs.

No Python environment, GROMACS installation, or backend server is required to open the graphical application. GROMACS is still needed separately to generate the analysis files commonly imported into MolDynLab.

## Launch

1. Open the repository's `app/` directory.
2. Download `MolDynLab_v2.0.html`.
3. Open the downloaded file in a supported desktop browser.
4. Import the XVG files you want to analyze, or open the XTC workflow if you have a prepared trajectory and matching structure file.

## Local use

The application runs in the browser and does not require sending simulation files to a MolDynLab server. The current build loads third-party JavaScript libraries from CDNs, so those libraries must be reachable when the page is opened.

For reproducible work, keep an untouched copy of the original input files and record the simulation and analysis settings used to generate them.
