<#
.SYNOPSIS
    Tests of scripts/build-dist-branch.ps1 (branches de distribution, AP 008).
    No dependency (Pester not required). Exit code = number of failed assertions.

.EXAMPLE
    pwsh -NoProfile -File scripts/tests/dist.tests.ps1
#>
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$build    = Join-Path $repoRoot 'scripts/build-dist-branch.ps1'
$psExe    = (Get-Process -Id $PID).Path
$work     = Join-Path ([System.IO.Path]::GetTempPath()) ("dist-tests-" + [guid]::NewGuid().ToString('N'))

$script:pass = 0
$script:fail = 0
function Assert-Equal {
    param([string]$Label, $Expected, $Actual)
    if ("$Expected" -ceq "$Actual") { $script:pass++; Write-Host "  ok   $Label" }
    else { $script:fail++; Write-Host "  FAIL $Label`n       expected: [$Expected]`n       actual:   [$Actual]" -ForegroundColor Red }
}
function Assert-True { param([string]$Label, [bool]$Condition) Assert-Equal $Label $true $Condition }
function Invoke-Build {
    # Runs the build in a separate process; returns its exit code (0 = success).
    param([string]$Target, [string]$Version, [string]$OutDir)
    & $psExe -NoProfile -File $build -Target $Target -Version $Version -OutDir $OutDir *> $null
    return $LASTEXITCODE
}

Write-Host '== dist/claude : nominal'
$out = Join-Path $work 'claude'
Assert-Equal 'build exit code' 0 (Invoke-Build 'claude' '0.9.0' $out)
$files = @(Get-ChildItem -LiteralPath $out -Recurse -File -Force | ForEach-Object {
    $_.FullName.Substring($out.Length).TrimStart('\', '/').Replace('\', '/') })
Assert-True 'fichiers produits' ($files.Count -gt 20)
foreach ($forbidden in @('.github/', 'scripts/', 'tests/', 'docs/plans/', 'docs/audits/')) {
    Assert-True "aucun fichier sous $forbidden" (-not ($files | Where-Object { $_.StartsWith($forbidden) }))
}
foreach ($forbidden in @('.claude/CLAUDE.md', '.claude/settings.json', 'docs/ARCHITECTURE.md', 'docs/ARCHITECTURE.copilot.template.md', '.claude-plugin/marketplace.json')) {
    Assert-True "absent : $forbidden" (-not ($files -contains $forbidden))
}
Assert-True 'aucun SKILL.copilot.md' (-not ($files | Where-Object { $_ -like '*SKILL.copilot.md' }))
foreach ($required in @('.claude/hooks/guard.sh', '.claude/hooks/role-boundaries.conf', 'docs/ARCHITECTURE.template.md', 'docs/adr/ADR-TEMPLATE.md', '.claude/CLAUDE.template.md', '.claude/PLANS.md')) {
    Assert-True "présent : $required (modèle ou garde-fou utilisé par le plugin)" ($files -contains $required)
}

$manifest = Get-Content -LiteralPath (Join-Path $out '.claude-plugin/plugin.json') -Raw | ConvertFrom-Json
Assert-Equal 'version injectée' '0.9.0' $manifest.version
Assert-Equal 'nom conservé' 'prisme' $manifest.name
$names = @($manifest.PSObject.Properties.Name)
Assert-Equal 'version placée après displayName' ([array]::IndexOf($names, 'displayName') + 1) ([array]::IndexOf($names, 'version'))
$paths = @($manifest.agents) + @($manifest.skills) + @($manifest.hooks)
foreach ($p in $paths) { Assert-True "chemin du manifeste présent : $p" (Test-Path -LiteralPath (Join-Path $out $p)) }
$hooks = Get-Content -LiteralPath (Join-Path $out '.claude/hooks/hooks.json') -Raw
Assert-True 'hooks.json pointe sur guard.sh présent' ($hooks -match [regex]::Escape('${CLAUDE_PLUGIN_ROOT}/.claude/hooks/guard.sh'))

$src = Get-Content -LiteralPath (Join-Path $repoRoot '.claude-plugin/plugin.json') -Raw | ConvertFrom-Json
Assert-True 'source main-ai non modifiée (pas de version)' (-not $src.PSObject.Properties['version'])

Write-Host '== dist/claude : version pré-release'
$out2 = Join-Path $work 'claude-pre'
Assert-Equal 'build pré-release' 0 (Invoke-Build 'claude' '1.0.0-rc.1' $out2)
Assert-Equal 'version pré-release' '1.0.0-rc.1' ((Get-Content -LiteralPath (Join-Path $out2 '.claude-plugin/plugin.json') -Raw | ConvertFrom-Json).version)

Write-Host '== erreurs'
Assert-True 'version avec « v » refusée' ((Invoke-Build 'claude' 'v0.9.0' (Join-Path $work 'e1')) -ne 0)
Assert-True 'version incomplète refusée' ((Invoke-Build 'claude' '0.9' (Join-Path $work 'e2')) -ne 0)
Assert-True 'cible inconnue refusée' ((Invoke-Build 'inconnue' '0.9.0' (Join-Path $work 'e3')) -ne 0)
Assert-True 'dossier non vide refusé' ((Invoke-Build 'claude' '0.9.0' $out) -ne 0)
Assert-True 'dossier non vide intact' ((Get-Content -LiteralPath (Join-Path $out '.claude-plugin/plugin.json') -Raw | ConvertFrom-Json).version -eq '0.9.0')

Write-Host '== marketplace'
$config = Import-PowerShellDataFile (Join-Path $repoRoot 'scripts/dist-items.psd1')
$market = Get-Content -LiteralPath (Join-Path $repoRoot '.claude-plugin/marketplace.json') -Raw | ConvertFrom-Json
$entry  = $market.plugins | Where-Object { $_.name -eq 'prisme' }
Assert-Equal 'source github' 'github' $entry.source.source
Assert-Equal 'ref = branche dist/claude' $config.claude.Branch $entry.source.ref
Assert-Equal 'nom entrée = nom manifeste' $src.name $entry.name

Write-Host "`n$($script:pass) ok, $($script:fail) échec(s). Dossier de test conservé : $work"
exit $script:fail
