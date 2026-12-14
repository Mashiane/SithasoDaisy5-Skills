<#
.SYNOPSIS
    Constraint ratchet and floor guard for SithasoDaisy5-Skills.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [switch]$Strict,
    [switch]$Json
)

$ErrorActionPreference = "Stop"
$passes = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]
$failures = New-Object System.Collections.Generic.List[string]

function Add-Pass([string]$Message) { $script:passes.Add($Message) }
function Add-Warn([string]$Message) { $script:warnings.Add($Message) }
function Add-Fail([string]$Message) { $script:failures.Add($Message) }

$constraintsPath = Join-Path $Root "CONSTRAINTS.md"
if (-not (Test-Path -LiteralPath $constraintsPath -PathType Leaf)) {
    Add-Fail "CONSTRAINTS.md is missing"
    $constraintText = ""
} else {
    $constraintText = [System.IO.File]::ReadAllText($constraintsPath)
    foreach ($sec in @("## Floor (always enforced, no exception)", "## Enforced with numbers", "## Measured, not yet enforced", "## Exceptions", "## Verification")) {
        if ($constraintText -notmatch [regex]::Escape($sec)) { Add-Fail "CONSTRAINTS.md missing section: $sec" }
    }
    if ($failures.Count -eq 0) { Add-Pass "CONSTRAINTS.md has all required sections" }
}

$today = (Get-Date).Date
foreach ($line in ($constraintText -split "`n")) {
    if ($line -notmatch '^\|\s*(C-\d+)\s*\|') { continue }
    $id = $Matches[1]
    $dm = [regex]::Match($line, '\b(\d{4}-\d{2}-\d{2})\b')
    if (-not $dm.Success) { Add-Warn "Exception $id has no expiry date"; continue }
    $exp = [datetime]::ParseExact($dm.Groups[1].Value, 'yyyy-MM-dd', $null)
    if ($exp -lt $today) { Add-Fail "Exception $id expired on $($dm.Groups[1].Value)" }
    else { Add-Warn "Active exception $id (expires $($dm.Groups[1].Value))" }
}

$sd5Dir = Join-Path $Root "skills/sithasodaisy5"
$compCount = @(Get-ChildItem -LiteralPath (Join-Path $sd5Dir "components") -Filter "*.md" -File).Count
$refCount = @(Get-ChildItem -LiteralPath (Join-Path $sd5Dir "references") -Filter "*.md" -File).Count
$chapCount = @(Get-ChildItem -LiteralPath (Join-Path $sd5Dir "chapters") -Filter "*.md" -File).Count
$negText = [System.IO.File]::ReadAllText((Join-Path $sd5Dir "references/negative-knowledge.md"))
$negCount = [regex]::Matches($negText, '(?m)^###\s+NEG-\d+').Count
$regObj = Get-Content -LiteralPath (Join-Path $Root "skills/skills-registry.json") -Raw -Encoding UTF8 | ConvertFrom-Json
$skillCount = @($regObj.skills).Count

if ($compCount -ge 163) { Add-Pass "Component count ($compCount) >= 163" } else { Add-Fail "Component count ($compCount) < 163" }
if ($skillCount -ge 12) { Add-Pass "Production skills ($skillCount) >= 12" } else { Add-Fail "Production skills ($skillCount) < 12" }
if ($refCount -ge 35) { Add-Pass "Reference guides ($refCount) >= 35" } else { Add-Fail "Reference guides ($refCount) < 35" }
if ($chapCount -ge 10) { Add-Pass "Domain chapters ($chapCount) >= 10" } else { Add-Fail "Domain chapters ($chapCount) < 10" }
if ($negCount -ge 53) { Add-Pass "Formalized NEG rules ($negCount) >= 53" } else { Add-Fail "Formalized NEG rules ($negCount) < 53" }

$shell = (Get-Process -Id $PID).Path
foreach ($tool in @("validate-skills.ps1", "validate-doc-structure.ps1", "check-recipe-drift.ps1", "verify-dist.ps1")) {
    $tp = Join-Path $PSScriptRoot $tool
    if (-not (Test-Path -LiteralPath $tp)) { Add-Fail "Missing gate script: tools/$tool"; continue }
    $out = & $shell -NoProfile -ExecutionPolicy Bypass -File $tp -Root $Root 2>&1
    if ($LASTEXITCODE -ne 0) { Add-Fail "$tool failed:`n$($out | Out-String)" }
    else { Add-Pass "$tool PASS" }
}
$discScript = Join-Path $PSScriptRoot "check-discovery.ps1"
$discOut = & $shell -NoProfile -ExecutionPolicy Bypass -File $discScript -Root $Root -RequireGolden 2>&1
if ($LASTEXITCODE -ne 0) { Add-Fail "check-discovery.ps1 failed:`n$($discOut | Out-String)" }
elseif (($discOut | Out-String) -match '(\d+)\s+warning\(s\)' -and [int]$Matches[1] -gt 0) {
    Add-Warn "check-discovery.ps1 reported $($Matches[1]) warning(s)"
} else {
    Add-Pass "check-discovery.ps1 (-RequireGolden) PASS with 0 warnings"
}

# Run check-contract.ps1 when local framework checkout is available
$fwPath = "C:\b4j\workspace\0SithasoDaisy5"
$contractScript = Join-Path $Root "skills/sd5-web-verify/scripts/check-contract.ps1"
if ((Test-Path -LiteralPath $fwPath) -and (Test-Path -LiteralPath $contractScript)) {
    & $shell -NoProfile -ExecutionPolicy Bypass -File $contractScript -FrameworkFolder $fwPath -SkillFolder $sd5Dir | Out-Null
    if ($LASTEXITCODE -ne 0) { Add-Fail "check-contract.ps1 failed against $fwPath" }
    else { Add-Pass "check-contract.ps1 PASS (live framework)" }
}

if ($Strict -and $warnings.Count -gt 0) {
    foreach ($w in $warnings) { Add-Fail "Strict mode warning: $w" }
}

if ($Json) {
    @{
        status = if ($failures.Count -eq 0) { "PASS" } else { "FAIL" }
        passes = @($passes)
        warnings = @($warnings)
        failures = @($failures)
    } | ConvertTo-Json -Depth 6
} else {
    Write-Host ""
    Write-Host "=== SITHASODAISY5-SKILLS CONSTRAINT RATCHET REPORT ===" -ForegroundColor Cyan
    foreach ($p in $passes) { Write-Host "  [PASS] $p" -ForegroundColor Green }
    foreach ($w in $warnings) { Write-Host "  [WARN] $w" -ForegroundColor Yellow }
    foreach ($f in $failures) { Write-Host "  [FAIL] $f" -ForegroundColor Red }
    Write-Host ""
    if ($failures.Count -eq 0) { Write-Host "RESULT: ALL CONSTRAINTS SATISFIED" -ForegroundColor Green }
    else { Write-Host "RESULT: FAILED ($($failures.Count) failure(s))" -ForegroundColor Red }
}
if ($failures.Count -gt 0) { exit 1 } else { exit 0 }
