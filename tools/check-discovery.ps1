<#
.SYNOPSIS
    Discovery consistency: intent-to-skill table <-> skills-registry.json <-> optional eval/golden tasks.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [switch]$RequireGolden
)

$ErrorActionPreference = 'Stop'
$reg = Get-Content -LiteralPath (Join-Path $Root 'skills/skills-registry.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$byId = @{}; foreach ($s in $reg.skills) { $byId[$s.id] = $s }
$errors = New-Object System.Collections.Generic.List[string]
$warns = New-Object System.Collections.Generic.List[string]

$tablePath = Join-Path $Root 'skills/sithasodaisy5/references/intent-to-skill.md'
$rows = @()
foreach ($line in (Get-Content -LiteralPath $tablePath -Encoding UTF8)) {
    if ($line -match '^\|(.+)\|$') {
        $cells = ($line.Trim('|') -split '\|').ForEach({ $_.Trim() })
        if ($cells[0] -eq 'Task keywords' -or $cells[0] -match '^-+$') { continue }
        if ($cells.Count -ge 4) { $rows += [pscustomobject]@{ Terms = $cells[0]; Selected = $cells[1]; Rejected = $cells[3] } }
    }
}

$knownIds = @($byId.Keys | Sort-Object { $_.Length } -Descending | ForEach-Object { [regex]::Escape($_) })
$knownPattern = $knownIds -join '|'
$idPattern = "(?<![a-z0-9-])(?:$knownPattern|(?:sd5|sithasodaisy5)[a-z0-9-]*)(?![a-z0-9-])"

foreach ($r in $rows) {
    $clean = $r.Selected -replace '\([^)]*\)', ''
    $ids = @()
    foreach ($match in [regex]::Matches($clean, $idPattern)) {
        $id = $match.Value
        $ids += $id
        if (-not $byId.ContainsKey($id)) { $errors.Add("intent table selects unknown id: $id") }
    }
    foreach ($term in ($r.Terms -split ',')) {
        $t = $term.Trim().ToLowerInvariant()
        if (-not $t) { continue }
        $hit = $false
        foreach ($id in $ids) {
            if (-not $byId.ContainsKey($id)) { continue }
            foreach ($kw in $byId[$id].keywords) {
                $k = ([string]$kw).ToLowerInvariant()
                if ($k.Contains($t) -or $t.Contains($k)) { $hit = $true; break }
            }
            if ($hit) { break }
        }
        if (-not $hit) {
            $warns.Add("term '$($term.Trim())' has no direct substring match in selected skills' keywords")
        }
    }
    $rej = $r.Rejected.Trim()
    if ($rej -and $rej -ne '—' -and $rej -notmatch '\S+\s+\S+') {
        $warns.Add("rejected entry without reason: $rej")
    }
}

$goldenPath = Join-Path $Root 'eval/golden'
$goldenCount = 0
if (Test-Path -LiteralPath $goldenPath) {
    $goldenCount = @(Get-ChildItem -LiteralPath $goldenPath -Filter '*.md' -File).Count
} else {
    $msg = "eval/golden directory absent; golden-task discovery check skipped (pass -RequireGolden in authoring repo)."
    if ($RequireGolden) { $errors.Add($msg) } else { Write-Host "NOTICE: $msg" }
}

Write-Host "discovery-check: $($rows.Count) table rows, $goldenCount golden tasks, $($errors.Count) error(s), $($warns.Count) warning(s)"
foreach ($w in $warns) { Write-Host "WARN: $w" }
foreach ($e in $errors) { Write-Host "ERROR: $e" }
if ($errors.Count -gt 0) { exit 1 } else { exit 0 }
