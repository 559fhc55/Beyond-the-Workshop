$ErrorActionPreference = "Stop"

$ServerDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$NeoForgeVersion = "21.1.247"
$InstallerName = "neoforge-$NeoForgeVersion-installer.jar"
$InstallerUrl = "https://maven.neoforged.net/releases/net/neoforged/neoforge/$NeoForgeVersion/$InstallerName"
$BootstrapName = "packwiz-installer-bootstrap.jar"
$BootstrapUrl = "https://github.com/packwiz/packwiz-installer-bootstrap/releases/download/v0.0.3/$BootstrapName"
$PackUrl = "https://raw.githubusercontent.com/559fhc55/Beyond-the-Workshop/030622f44a12f25c0a1c845ba8758c3cc8941889/pack/pack.toml"

if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    throw "Java 21 (64-bit) was not found. Install Java 21 and reopen PowerShell."
}

$JavaVersion = (& java -version 2>&1 | Out-String)
if ($JavaVersion -notmatch 'version "21\.') {
    throw "Java 21 is required. Detected: $JavaVersion"
}

Set-Location $ServerDir

Write-Host "Downloading official NeoForge $NeoForgeVersion installer..."
Invoke-WebRequest -Uri $InstallerUrl -OutFile (Join-Path $ServerDir $InstallerName)

Write-Host "Installing NeoForge dedicated server..."
& java -jar (Join-Path $ServerDir $InstallerName) --installServer
if ($LASTEXITCODE -ne 0) {
    throw "NeoForge installer failed with exit code $LASTEXITCODE"
}

Write-Host "Downloading official Packwiz Installer Bootstrap v0.0.3..."
Invoke-WebRequest -Uri $BootstrapUrl -OutFile (Join-Path $ServerDir $BootstrapName)

Write-Host "Installing pinned server/common mod list from the project..."
& java -jar (Join-Path $ServerDir $BootstrapName) -g -s server $PackUrl
if ($LASTEXITCODE -ne 0) {
    throw "Packwiz mod installation failed with exit code $LASTEXITCODE"
}

Write-Host ""
Write-Host "Alpha server installation completed."
Write-Host "Next: run run.bat once, read eula.txt, and only set eula=true if you agree to the Minecraft EULA."
Write-Host "Then copy server.properties.example to server.properties and use start-windows.bat."
