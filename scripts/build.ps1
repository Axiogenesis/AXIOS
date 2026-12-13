$ErrorActionPreference = 'Stop'

$darklua = Get-Command darklua -ErrorAction SilentlyContinue
if (-not $darklua) {
	Write-Error "darklua not found in PATH. Install from https://github.com/seaofvoices/darklua/releases or via 'cargo install darklua'."
	exit 1
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$repoRoot  = Split-Path -Parent $PSScriptRoot
$tempDir   = Join-Path ([System.IO.Path]::GetTempPath()) ("axios-build-" + [Guid]::NewGuid().ToString("N"))

$chunkSpecs = @(
	@{ Id = 'util';    Source = 'lib/util.lua';               Requires = @{} }
	@{ Id = 'http';    Source = 'lib/http.lua';               Requires = @{} }
	@{ Id = 'icons';   Source = 'lib/icons.lua';              Requires = @{ './http' = 'http' } }
	@{ Id = 'manager'; Source = 'lib/manager/init.lua';       Requires = @{ '../util' = 'util' } }
	@{ Id = 'esp';     Source = 'lib/visuals/esp.lua';        Requires = @{ '../util' = 'util' } }
	@{ Id = 'chams';   Source = 'lib/visuals/chams.lua';      Requires = @{ '../util' = 'util' } }
	@{ Id = 'core';    Source = 'projects/limb-extender/core.lua'; Requires = @{
		'../../lib/util'          = 'util'
		'../../lib/http'          = 'http'
		'../../lib/manager'       = 'manager'
		'../../lib/visuals/esp'   = 'esp'
		'../../lib/visuals/chams' = 'chams'
	} }
	@{ Id = 'ui';      Source = 'projects/limb-extender/ui.lua'; Requires = @{
		'./core'          = 'core'
		'../../lib/http'  = 'http'
		'../../lib/icons' = 'icons'
	} }
)

$loaderSpecs = @(
	@{
		Name     = 'limb-extender.lua'
		Entry    = 'core'
		Prefetch = @('util', 'http', 'manager', 'core')
	}
	@{
		Name     = 'limb-extender-ui.lua'
		Entry    = 'ui'
		Prefetch = @('util', 'http', 'icons', 'manager', 'core', 'ui')
	}
)

Push-Location $repoRoot
try {
	New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
	New-Item -ItemType Directory -Force -Path 'dist' | Out-Null
	if (Test-Path 'dist/chunks') {
		Remove-Item -Recurse -Force 'dist/chunks'
	}
	New-Item -ItemType Directory -Force -Path 'dist/chunks' | Out-Null

	$manifestEntries = @()

	foreach ($spec in $chunkSpecs) {
		$id      = $spec.Id
		$srcPath = Join-Path $repoRoot $spec.Source
		$content = [System.IO.File]::ReadAllText($srcPath, $utf8NoBom)

		foreach ($rel in $spec.Requires.Keys) {
			$targetId = $spec.Requires[$rel]
			$content  = $content.Replace("require(`"$rel`")", "require(`"$targetId`")")
			$content  = $content.Replace("require('$rel')", "require(`"$targetId`")")
		}

		$stagePath = Join-Path $tempDir "$id.stage.lua"
		$outRel    = "dist/chunks/$id.lua"
		$outPath   = Join-Path $repoRoot $outRel

		[System.IO.File]::WriteAllText($stagePath, $content, $utf8NoBom)

		Write-Host "Minifying $($spec.Source) -> $outRel"
		& darklua process $stagePath $outPath
		if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

		$minified = [System.IO.File]::ReadAllText($outPath, $utf8NoBom).TrimStart([char]0xFEFF)
		if ($minified -match 'require\(["'']\.{1,2}/') {
			throw "Unresolved relative require() remained in built chunk '$id'."
		}

		$wrapped = "local require=...;" + $minified
		[System.IO.File]::WriteAllText($outPath, $wrapped, $utf8NoBom)

		$hash = (Get-FileHash -Algorithm SHA256 -Path $outPath).Hash.Substring(0, 8).ToLowerInvariant()
		$manifestEntries += "$id={p=`"$outRel`",h=`"$hash`"}"
	}

	$chunksLua    = "{" + ($manifestEntries -join ",") + "}"
	$templatePath = Join-Path $repoRoot 'scripts/loader-template.lua'
	$templateSrc  = [System.IO.File]::ReadAllText($templatePath, $utf8NoBom)

	foreach ($loader in $loaderSpecs) {
		$prefetchLua = "{" + (($loader.Prefetch | ForEach-Object { "`"$_`"" }) -join ",") + "}"
		$rendered    = $templateSrc
		$rendered    = $rendered.Replace('__AXIOS_ENTRY__', "`"$($loader.Entry)`"")
		$rendered    = $rendered.Replace('__AXIOS_PREFETCH__', $prefetchLua)
		$rendered    = $rendered.Replace('__AXIOS_CHUNKS__', $chunksLua)

		$stageLoader = Join-Path $tempDir "$($loader.Name).stage.lua"
		$outLoader   = Join-Path $repoRoot "dist/$($loader.Name)"

		[System.IO.File]::WriteAllText($stageLoader, $rendered, $utf8NoBom)

		Write-Host "Building loader -> dist/$($loader.Name)"
		& darklua process $stageLoader $outLoader
		if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

		$loaderMin = [System.IO.File]::ReadAllText($outLoader, $utf8NoBom).TrimStart([char]0xFEFF)
		[System.IO.File]::WriteAllText($outLoader, $loaderMin, $utf8NoBom)
	}

	Write-Host "`nBuild complete (loaders):"
	Get-ChildItem dist/*.lua | Format-Table Name, Length, LastWriteTime -AutoSize
	Write-Host "Build complete (chunks):"
	Get-ChildItem dist/chunks/*.lua | Format-Table Name, Length, LastWriteTime -AutoSize
} finally {
	Pop-Location
	if (Test-Path $tempDir) {
		Remove-Item -Recurse -Force $tempDir -ErrorAction SilentlyContinue
	}
}
