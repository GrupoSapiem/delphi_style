# Build script for PastelBlueDemo (Delphi 13 Florence)
param(
  [string]$Config = "Debug",
  [string]$Platform = "Win32"
)

$BDS = "C:\Program Files (x86)\Embarcadero\Studio\37.0"
$DCC32 = Join-Path $BDS "bin\dcc32.exe"
$BRCC32 = Join-Path $BDS "bin\brcc32.exe"
$MSBuild = "msbuild.exe"

Write-Host "Building PastelBlueDemo ($Config $Platform)..."
# Build resources if needed
Push-Location "$PSScriptRoot\Style"
if (Test-Path "PastelBlue.rc") {
  & $BRCC32 -fo PastelBlue.res PastelBlue.rc
  if ($LASTEXITCODE -ne 0) {
    Pop-Location
    Write-Host "Resource build failed with exit code $LASTEXITCODE"
    exit $LASTEXITCODE
  }
}
Pop-Location

# Try MSBuild first if available
if (Get-Command $MSBuild -ErrorAction SilentlyContinue) {
  & $MSBuild "PastelBlueDemo.dproj" /t:Rebuild /p:Config=$Config /p:Platform=$Platform /v:minimal
} else {
  & $DCC32 -B -Q "PastelBlueDemo.dpr"
}

if ($LASTEXITCODE -eq 0) {
  Write-Host "Build succeeded."
} else {
  Write-Host "Build failed with exit code $LASTEXITCODE"
  exit $LASTEXITCODE
}
