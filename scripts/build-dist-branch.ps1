<#
.SYNOPSIS
    Construit le contenu d'une branche de distribution (dist/claude, dist/copilot) dans un dossier neuf (AP 008, ADR 007).

.DESCRIPTION
    Copie les éléments listés dans scripts/dist-items.psd1 pour la cible demandée, en conservant leurs chemins
    relatifs (mêmes chemins que sur main-ai : hooks et skills inchangés), puis écrit la version de la release
    dans le manifeste du plugin. Ne supprime ni n'écrase rien : le dossier de sortie doit être absent ou vide.
    Utilisé par .github/workflows/dist-branches.yml ; utilisable en local pour inspecter le résultat.

.PARAMETER Target   Cible déclarée dans dist-items.psd1 (claude, copilot).
.PARAMETER Version  Version SemVer de la release, sans « v » (ex. 0.9.0).
.PARAMETER OutDir   Dossier de sortie, absent ou vide.

.EXAMPLE
    pwsh scripts/build-dist-branch.ps1 -Target claude -Version 0.9.0 -OutDir /tmp/dist-claude
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Target,
    [Parameter(Mandatory)][string]$Version,
    [Parameter(Mandatory)][string]$OutDir
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = [System.IO.Path]::GetFullPath((Split-Path $PSScriptRoot -Parent)).TrimEnd('\', '/')
Import-Module (Join-Path $PSScriptRoot 'Harness-Paths.psm1') -Force -DisableNameChecking

if ($Version -notmatch '^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$') {
    throw "Version invalide : '$Version' (attendu : SemVer sans « v », ex. 0.9.0)."
}

$config = Import-PowerShellDataFile (Join-Path $PSScriptRoot 'dist-items.psd1')
if (-not $config.ContainsKey($Target)) {
    throw "Cible inconnue : '$Target' (déclarées : $($config.Keys -join ', '))."
}
$spec = $config[$Target]

$OutDir = [System.IO.Path]::GetFullPath($OutDir)
if (Test-Path -LiteralPath $OutDir) {
    if (@(Get-ChildItem -LiteralPath $OutDir -Force).Count -gt 0) {
        throw "Dossier de sortie non vide, écrasement refusé : $OutDir"
    }
} else {
    New-Item -ItemType Directory -Path $OutDir | Out-Null
}

$count = 0
foreach ($item in $spec.Items) {
    $src = Join-Path $repoRoot $item.Path
    if (-not (Test-Path -LiteralPath $src)) {
        if ($item.ContainsKey('Optional') -and $item.Optional) { continue }
        throw "Élément de distribution introuvable : $($item.Path)"
    }
    if (Test-HarnessExcludedPath -RepoRoot $repoRoot -Path $src) {
        throw "Élément de distribution exclu (.copilotignore ou exclusion par défaut) : $($item.Path)"
    }
    $files = if (Test-Path -LiteralPath $src -PathType Container) {
        @(Get-HarnessFiles -RepoRoot $repoRoot -Path $src -Recurse)
    } else { @(Get-Item -LiteralPath $src) }
    foreach ($f in $files) {
        $skip = $false
        foreach ($pattern in $spec.Exclude) { if ($f.Name -like $pattern) { $skip = $true } }
        if ($skip) { continue }
        $rel = $f.FullName.Substring($repoRoot.Length).TrimStart('\', '/')
        if ($item.ContainsKey('Dest')) { $rel = $item.Dest }   # fichier seul copié sous un autre chemin
        $dest = Join-Path $OutDir $rel
        if (Test-Path -LiteralPath $dest) { throw "Chemin de distribution en double : $rel" }
        $destDir = Split-Path $dest -Parent
        if (-not (Test-Path -LiteralPath $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
        Copy-Item -LiteralPath $f.FullName -Destination $dest
        $count++
    }
}

# Version de la release dans le manifeste (ordre des champs conservé ; version placée après name/displayName).
$manifestPath = Join-Path $OutDir $spec.Manifest
$manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
$ordered = [ordered]@{}
foreach ($p in $manifest.PSObject.Properties) {
    if ($p.Name -eq 'version') { continue }
    $ordered[$p.Name] = $p.Value
    if ($p.Name -eq 'displayName' -or ($p.Name -eq 'name' -and -not $manifest.PSObject.Properties['displayName'])) {
        $ordered['version'] = $Version
    }
}
if (-not $ordered.Contains('version')) { $ordered['version'] = $Version }
$json = ($ordered | ConvertTo-Json -Depth 20) -replace "`r`n", "`n"
[System.IO.File]::WriteAllText($manifestPath, $json + "`n", (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Branche $($spec.Branch) construite dans $OutDir : $count fichiers, version $Version."
