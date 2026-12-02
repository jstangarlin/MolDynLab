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


## Windows Desktop launcher

A Windows Desktop launcher is included in the desktop folder. To use it:

1. Download the complete repository using **Code → Download ZIP** (or [this direct ZIP link](https://github.com/jstangarlin/MolDynLab/archive/refs/heads/main.zip)).
2. Extract the archive and keep the app and desktop folders together.
3. Open the desktop folder and run **Instalar_no_Desktop.bat**.
4. The script creates a **MolDynLab** shortcut on the Windows Desktop and opens the application in a dedicated Edge or Chrome app window.

Run **Abrir_MolDynLab.bat** to open the application without creating a shortcut. The launcher requires Windows 10/11 and Microsoft Edge or Google Chrome. It is not a native executable; it uses the installed browser engine. The current HTML build still loads Plotly and JSZip from CDNs, so an internet connection is required when those libraries are not cached.
