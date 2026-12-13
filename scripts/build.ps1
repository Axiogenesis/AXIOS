$ErrorActionPreference = 'Stop'

$darklua = Get-Command darklua -ErrorAction SilentlyContinue
if (-not $darklua) {
	Write-Error "darklua not found in PATH. Install from https://github.com/seaofvoices/darklua/releases or via 'cargo install darklua'."
	exit 1
}

$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repoRoot
try {
	New-Item -ItemType Directory -Force -Path 'dist' | Out-Null

	Write-Host "Bundling projects/limb-extender/core.lua -> dist/limb-extender.lua"
	& darklua process projects/limb-extender/core.lua dist/limb-extender.lua
	if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

	Write-Host "Bundling projects/limb-extender/ui.lua -> dist/limb-extender-ui.lua"
	& darklua process projects/limb-extender/ui.lua dist/limb-extender-ui.lua
	if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

	Write-Host "Build complete:"
	Get-ChildItem dist\*.lua | Format-Table Name, Length, LastWriteTime -AutoSize
} finally {
	Pop-Location
}
