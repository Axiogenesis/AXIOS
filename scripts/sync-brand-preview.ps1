<#
.SYNOPSIS
    Embeds all SVG sources under assets/logos/ into assets/logos/preview.html
    so SVG clipboard copy and multi-scale PNG export work identically offline
    over file:// (no CORS / canvas tainting) and over HTTP.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$repoRoot    = Split-Path -Parent $PSScriptRoot
$logosRoot   = Join-Path $repoRoot "assets\logos"
$previewPath = Join-Path $logosRoot "preview.html"

if (-not (Test-Path $previewPath)) {
    throw "preview.html not found at $previewPath"
}

$svgFiles = Get-ChildItem -Path $logosRoot -Filter "*.svg" -Recurse | Sort-Object FullName
if ($svgFiles.Count -eq 0) {
    throw "No SVG files found under $logosRoot"
}

$map = [ordered]@{}
$baseLen = $logosRoot.TrimEnd('\', '/').Length + 1
foreach ($f in $svgFiles) {
    $rel = $f.FullName.Substring($baseLen) -replace '\\', '/'
    $raw = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8).Trim()
    $map[$rel] = $raw
}

$json = ($map | ConvertTo-Json -Depth 3 -Compress) -replace '</script', '<\/script'

$html = [System.IO.File]::ReadAllText($previewPath, [System.Text.Encoding]::UTF8)
$startMarker = "/* __AXIOS_SVG_MAP_START__ */"
$endMarker   = "/* __AXIOS_SVG_MAP_END__ */"

$startIdx = $html.IndexOf($startMarker, [System.StringComparison]::Ordinal)
$endIdx   = $html.IndexOf($endMarker,   [System.StringComparison]::Ordinal)

if ($startIdx -lt 0 -or $endIdx -lt 0 -or $endIdx -le $startIdx) {
    throw "Sync markers ($startMarker .. $endMarker) not found in $previewPath"
}

$replacement = "$startMarker`n    window.__AXIOS_SVG_MAP__ = $json;`n    $endMarker"
$updated = $html.Substring(0, $startIdx) + $replacement + $html.Substring($endIdx + $endMarker.Length)

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($previewPath, $updated, $utf8NoBom)

Write-Output "Synced $($svgFiles.Count) SVGs into assets/logos/preview.html"
