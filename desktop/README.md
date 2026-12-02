# MolDynLab — Windows Desktop launcher

This folder contains an optional Windows launcher for MolDynLab. It opens the HTML application in a dedicated Microsoft Edge or Google Chrome app window, without the usual tabs and address bar. It can also create a Windows Desktop shortcut with the MolDynLab icon.

## Download the complete project

Download the complete repository archive — not just this folder:

[Download MolDynLab source ZIP](https://github.com/jstangarlin/MolDynLab/archive/refs/heads/main.zip)

Extract the ZIP and keep the app and desktop folders together.

## Install the Desktop shortcut

1. Open the extracted desktop folder.
2. Double-click **Instalar_no_Desktop.bat**.
3. The script detects Microsoft Edge or Google Chrome, creates a **MolDynLab** shortcut on the Windows Desktop, and opens the application.
4. Later, use the Desktop shortcut to launch MolDynLab.

To open the application without creating a shortcut, run **Abrir_MolDynLab.bat**.

## Requirements and limitations

- Windows 10 or 11.
- Microsoft Edge or Google Chrome installed.
- Internet access is required to load the current Plotly and JSZip libraries from their CDNs when they are not cached.
- This is a lightweight desktop launcher for the HTML application, not a native EXE installer. The application runs using the installed browser engine.
- Keep the extracted project folder in place after creating the shortcut. If you move it, run **Instalar_no_Desktop.bat** again to update the shortcut.
- MolDynLab processes analysis files in the browser; the launcher does not install Python, Node.js, GROMACS, or a MolDynLab server.
