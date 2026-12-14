<#
.SYNOPSIS
    Verify hand-authored SithasoDaisy5 chapters and recipes against component-api/events/properties.json.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"
$refsDir = Join-Path $Root "skills/sithasodaisy5/references"
$apiData = Get-Content -LiteralPath (Join-Path $refsDir "component-api.json") -Raw -Encoding UTF8 | ConvertFrom-Json
$propData = Get-Content -LiteralPath (Join-Path $refsDir "component-properties.json") -Raw -Encoding UTF8 | ConvertFrom-Json

$knownClasses = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
$membersByClass = @{}
foreach ($c in $apiData.components.PSObject.Properties) {
    $ck = $c.Name.ToLowerInvariant()
    [void]$knownClasses.Add($c.Name)
    $set = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($m in @($c.Value)) {
        if ($m.signature -match '^\s*([A-Za-z_][A-Za-z0-9_]*)') {
            $mn = $Matches[1].ToLowerInvariant()
            [void]$set.Add($mn)
            if ($mn.StartsWith('set') -or $mn.StartsWith('get')) { [void]$set.Add($mn.Substring(3)) }
        }
    }
    $membersByClass[$ck] = $set
}
foreach ($c in $propData.components.PSObject.Properties) {
    $ck = $c.Name.ToLowerInvariant()
    if (-not $membersByClass.ContainsKey($ck)) { continue }
    foreach ($p in @($c.Value.designer)) { if ($p.key) { [void]$membersByClass[$ck].Add(([string]$p.key).ToLowerInvariant()) } }
    foreach ($f in @($c.Value.fields)) { if ($f.name) { [void]$membersByClass[$ck].Add(([string]$f.name).ToLowerInvariant()) } }
}

$errors = New-Object System.Collections.Generic.List[string]
$chaptersDir = Join-Path $Root "skills/sithasodaisy5/chapters"
$tokensSeen = 0

foreach ($ch in (Get-ChildItem -LiteralPath $chaptersDir -Filter "*.md" -File)) {
    $text = [System.IO.File]::ReadAllText($ch.FullName)
    $varTypes = @{}
    foreach ($dm in [regex]::Matches($text, '(?im)\b(?:Private|Public|Dim)\s+([A-Za-z0-9_]+)\s+As\s+(SDUI5[A-Za-z0-9_]+)\b')) {
        $cls = $dm.Groups[2].Value
        $tokensSeen++
        if (-not $knownClasses.Contains($cls)) {
            $errors.Add("chapters/$($ch.Name): unknown class '$cls'")
            continue
        }
        $varTypes[$dm.Groups[1].Value.ToLowerInvariant()] = $cls.ToLowerInvariant()
    }
    foreach ($blk in [regex]::Matches($text, '(?s)```(?:b4j|b4x|vb)?\r?\n(.*?)```')) {
        foreach ($line in ($blk.Groups[1].Value -split "`r?`n")) {
            $code = ($line -split "'", 2)[0]
            foreach ($am in [regex]::Matches($code, '(?i)(?<![A-Za-z0-9_\.])([a-z_][a-z0-9_]*)\.([a-z_][a-z0-9_]*)')) {
                $v = $am.Groups[1].Value.ToLowerInvariant()
                if (-not $varTypes.ContainsKey($v)) { continue }
                $mem = $am.Groups[2].Value.ToLowerInvariant()
                $cls = $varTypes[$v]
                if ($membersByClass.ContainsKey($cls) -and -not $membersByClass[$cls].Contains($mem)) {
                    $errors.Add("chapters/$($ch.Name): unknown member '$($am.Groups[2].Value)' on $cls ($v)")
                }
            }
        }
    }
}

if ($errors.Count -gt 0) {
    Write-Host "drift-check: $($errors.Count) error(s):" -ForegroundColor Red
    foreach ($e in $errors) { Write-Host "  - $e" -ForegroundColor Red }
    exit 1
}
Write-Host "drift-check: $tokensSeen typed chapter declarations checked against $($knownClasses.Count) classes, 0 unknown member(s)" -ForegroundColor Green
exit 0
