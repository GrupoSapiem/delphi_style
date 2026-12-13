# Delphi 13 Florence VCL Pastel Blue Style Demo

This sample demonstrates a soft pastel blue VCL style applied to common controls in Delphi 13 Florence.

## Contents
- `PastelBlueDemo.dpr` / `PastelBlueDemo.dproj` - main application
- `Main.pas` / `Main.dfm` - demo form with buttons, inputs, lists, grids, toolbar, menu, status bar
- `Style/AquaLightSlate_Source.vsf` - built-in Aqua Light Slate base style
- `Style/PastelBlue.vsf` - generated pastel blue style
- `Style/PastelBlue.rc/.res` - embedded `VCLSTYLE` resource
- `Tools/MakePastelStyle.dpr` - style generator (palette plus bitmap recoloring)
- `build.ps1` - build script

## Features
- Embedded VCL style loaded via `TStyleManager.LoadFromResource`
- Demonstrates `TButton`, `TBitBtn`, `TEdit`, `TMemo`, `TComboBox`, `TSpinEdit`, `TCheckBox`, `TRadioButton`
- `TListBox`, `TListView`, `TTreeView`, `TStringGrid`, `TScrollBar`
- `TProgressBar`, `TTrackBar`, `TToolBar`, `TMainMenu`, `TStatusBar`, `TPanel`, `TGroupBox`, `TPageControl`

## Building
Requires Delphi 13 Florence (Studio 37.0).

```powershell
# From the project directory
.\build.ps1
```

The script compiles `Style\PastelBlue.res`, then builds `PastelBlueDemo.dpr` with MSBuild when available or `dcc32` otherwise.

Or open `PastelBlueDemo.dproj` in the IDE and build/run.

## Regenerating the style
The base Aqua Light Slate style is bitmap-based: changing only style colors leaves the gray sprite surfaces unchanged. The generator recolors the sprite, updates object colors, and applies the pastel palette.

```powershell
cd Tools
.\MakePastelStyle.exe ..\Style\AquaLightSlate_Source.vsf ..\Style\PastelBlue.vsf
cd ..\Style
& "C:\Program Files (x86)\Embarcadero\Studio\37.0\bin\brcc32.exe" PastelBlue.rc
cd ..
.\build.ps1
```

## Notes
- Style name: `Pastel Blue`; resource name: `PASTELBLUE`; resource type: `VCLSTYLE`.
- Palette: canvas `#F5FAFF`, surfaces `#EAF4FD`, buttons `#DCEEFC/#CBE5FA/#B7D9F4`, borders `#A9CCE8`, selection `#9FCDF2`, text `#22384A`.
- The app disables style auto-discovery before loading the embedded resource, then calls `TStyleManager.TrySetStyle('Pastel Blue', False)`.
- If the embedded style cannot be loaded, the app falls back to `Aqua Light Slate`.
