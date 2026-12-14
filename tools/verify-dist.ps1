<#
.SYNOPSIS
    Verify distribution integrity for SithasoDaisy5-Skills.
.DESCRIPTION
    Checks manifests (.claude-plugin/plugin.json, plugin.json, skills/skills-registry.json),
    UTF-8 BOM hygiene, absence of stray dev-only debug scripts in runtime verify scripts,
    and runs validate-skills.ps1, validate-doc-structure.ps1, check-discovery.ps1 (-RequireGolden),
    and check-recipe-drift.ps1. Optionally checks 1:1 framework module parity via -CheckFramework.
.PARAMETER Root
    Repository root. Defaults to the parent of tools/.
.PARAMETER CheckFramework
    Also verify 1:1 framework module parity using skills/sd5-web-verify/scripts/check-contract.ps1.
.PARAMETER FrameworkFolder
    Path to the framework checkout containing SithasoDaisy5.b4j.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [switch]$CheckFramework,
    [string]$FrameworkFolder = "C:\b4j\workspace\0SithasoDaisy5"
)

$ErrorActionPreference = "Stop"
$shell = (Get-Process -Id $PID).Path
$failures = New-Object System.Collections.Generic.List[string]

Write-Host "=== SithasoDaisy5-Skills verify-dist ===" -ForegroundColor Cyan

# 1. Manifest JSON + zero BOM check
$jsonManifests = @(
    ".claude-plugin/plugin.json",
    ".claude-plugin/marketplace.json",
    "plugin.json",
    "skills/skills-registry.json",
    "skills/sithasodaisy5/references/component-api.json",
    "skills/sithasodaisy5/references/component-events.json",
    "skills/sithasodaisy5/references/component-properties.json",
    "skills/sithasodaisy5/references/component-provenance.json"
)
foreach ($rel in $jsonManifests) {
    $full = Join-Path $Root $rel
    if (-not (Test-Path -LiteralPath $full -PathType Leaf)) {
        $failures.Add("Missing manifest/corpus file: $rel")
        continue
    }
    $bytes = [System.IO.File]::ReadAllBytes($full)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        $failures.Add("UTF-8 BOM found in $rel")
    }
    try {
        [System.IO.File]::ReadAllText($full, [System.Text.UTF8Encoding]::new($false)) | ConvertFrom-Json | Out-Null
    } catch {
        $failures.Add("Invalid JSON in ${rel}: $($_.Exception.Message)")
    }
}

# 2. Ensure dev-only one-off debug scripts are excluded from skills/sd5-web-verify/scripts
$scriptsDir = Join-Path $Root "skills\sd5-web-verify\scripts"
$disallowedPatterns = @(
    '^audit_.*', '^case.*', '^check_.*now\.py$', '^check_questionable\.py$',
    '^debug_.*', '^find_missing_.*', '^fix_case_drift_.*', '^glob_test\.py$',
    '^list_.*\.py$', '^preview_table\.py$', '^reinject_.*', '^revert_.*', '^test_specific\.py$'
)
if (Test-Path -LiteralPath $scriptsDir) {
    foreach ($file in (Get-ChildItem -LiteralPath $scriptsDir -File)) {
        foreach ($pat in $disallowedPatterns) {
            if ($file.Name -match $pat) {
                $failures.Add("Dev-only one-off script present in distribution: skills/sd5-web-verify/scripts/$($file.Name)")
            }
        }
    }
}

# 3. Core validator scripts
$checks = @(
    @{ Name = "validate-skills.ps1"; Args = @("-Root", $Root) },
    @{ Name = "validate-doc-structure.ps1"; Args = @("-Root", $Root) },
    @{ Name = "check-discovery.ps1"; Args = @("-Root", $Root, "-RequireGolden") },
    @{ Name = "check-recipe-drift.ps1"; Args = @("-Root", $Root) }
)

foreach ($chk in $checks) {
    $scriptPath = Join-Path $Root ("tools\" + $chk.Name)
    & $shell -NoProfile -ExecutionPolicy Bypass -File $scriptPath @($chk.Args)
    if ($LASTEXITCODE -ne 0) {
        $failures.Add("$($chk.Name) failed with exit code $LASTEXITCODE")
    }
}

# 4. Optional live framework parity check
if ($CheckFramework) {
    $contractScript = Join-Path $Root "skills\sd5-web-verify\scripts\check-contract.ps1"
    $skillFolder = Join-Path $Root "skills\sithasodaisy5"
    & $shell -NoProfile -ExecutionPolicy Bypass -File $contractScript -FrameworkFolder $FrameworkFolder -SkillFolder $skillFolder
    if ($LASTEXITCODE -ne 0) {
        $failures.Add("check-contract.ps1 failed with exit code $LASTEXITCODE")
    }
}

if ($failures.Count -gt 0) {
    Write-Host "`nFAIL verify-dist ($($failures.Count) issue(s)):" -ForegroundColor Red
    foreach ($f in $failures) { Write-Host "  - $f" -ForegroundColor Red }
    exit 1
}

Write-Host "`nPASS verify-dist: all distribution checks passed." -ForegroundColor Green
exit 0
