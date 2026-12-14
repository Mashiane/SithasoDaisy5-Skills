<#
.SYNOPSIS
    Validate SithasoDaisy5-Skills registry, manifests, dependency graph, BOMs, and API corpus completeness.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"
$fail = New-Object System.Collections.Generic.List[string]

$pluginPath = Join-Path $Root "plugin.json"
$regPath = Join-Path $Root "skills/skills-registry.json"
if (-not (Test-Path -LiteralPath $pluginPath)) { $fail.Add("plugin.json missing"); }
if (-not (Test-Path -LiteralPath $regPath)) { $fail.Add("skills/skills-registry.json missing"); }
if ($fail.Count -gt 0) {
    foreach ($f in $fail) { Write-Host "FAIL: $f" -ForegroundColor Red }
    exit 1
}

$plugin = Get-Content -LiteralPath $pluginPath -Raw -Encoding UTF8 | ConvertFrom-Json
$reg = Get-Content -LiteralPath $regPath -Raw -Encoding UTF8 | ConvertFrom-Json

$excludedDirs = @('sd5-book-to-skill')
$dirs = Get-ChildItem -LiteralPath (Join-Path $Root "skills") -Directory |
    Where-Object { $excludedDirs -notcontains $_.Name } | ForEach-Object { $_.Name }

foreach ($d in $dirs) {
    $sk = Join-Path $Root "skills/$d/SKILL.md"
    if (-not (Test-Path -LiteralPath $sk)) { $fail.Add("${d}: SKILL.md missing"); continue }
    $head = (Get-Content -LiteralPath $sk -TotalCount 10 -Encoding UTF8) -join "`n"
    if ($head -notmatch '(?m)^name:\s*\S+') { $fail.Add("${d}: frontmatter name: missing") }
    if ($head -notmatch '(?m)^description:\s*\S+') { $fail.Add("${d}: frontmatter description: missing") }
}

foreach ($s in $plugin.skills) {
    if ($dirs -notcontains $s) { $fail.Add("plugin.json lists missing skill dir: $s") }
}

# Registry schema, enums, dependency graph & cycle DFS
$validCategories = @('scaffolding','planning','implementation','domain','orchestration','verification','quality','visual-analysis','visualization')
$validStatuses = @('stable','beta','experimental','deprecated')
$validRisks = @('safe','code-generation','file-mutation','destructive')

$idGroups = $reg.skills | Group-Object -Property id
foreach ($g in @($idGroups | Where-Object { $_.Count -gt 1 })) {
    $fail.Add("duplicate registry id: $($g.Name)")
}

$byId = @{}
foreach ($s in $reg.skills) { $byId[$s.id] = $s }

foreach ($s in $reg.skills) {
    if ($s.name -ne $s.id) { $fail.Add("registry $($s.id): name != id") }
    if ($null -eq $s.authority -or $s.authority -lt 0 -or $s.authority -gt 6) { $fail.Add("registry $($s.id): invalid authority ($($s.authority))") }
    if ($validCategories -notcontains $s.category) { $fail.Add("registry $($s.id): invalid category '$($s.category)'") }
    if ($validStatuses -notcontains $s.status) { $fail.Add("registry $($s.id): invalid status '$($s.status)'") }
    if ($validRisks -notcontains $s.risk) { $fail.Add("registry $($s.id): invalid risk '$($s.risk)'") }
    if (@($s.keywords).Count -eq 0) { $fail.Add("registry $($s.id): keywords missing") }
    if (@($s.platforms).Count -eq 0) { $fail.Add("registry $($s.id): platforms missing") }
    if ($s.version -ne $plugin.version) { $fail.Add("registry $($s.id): version $($s.version) != plugin $($plugin.version)") }
    $entry = Join-Path $Root $s.entry
    if (-not (Test-Path -LiteralPath $entry)) { $fail.Add("registry $($s.id): entry missing ($($s.entry))") }
    foreach ($dep in @($s.depends)) {
        if (-not $byId.ContainsKey($dep)) { $fail.Add("registry $($s.id): unknown depends '$dep'") }
    }
    foreach ($rec in @($s.recommends)) {
        if (-not $byId.ContainsKey($rec)) { $fail.Add("registry $($s.id): unknown recommends '$rec'") }
    }
}
foreach ($s in $plugin.skills) {
    if (-not $byId.ContainsKey($s)) { $fail.Add("registry missing plugin skill: $s") }
}

# Dependency cycle detection (DFS)
$color = @{} # 0=white, 1=gray, 2=black
foreach ($id in $byId.Keys) { $color[$id] = 0 }
function Test-Cycle([string]$node, [string[]]$stack) {
    $script:color[$node] = 1
    foreach ($dep in @($byId[$node].depends)) {
        if (-not $byId.ContainsKey($dep)) { continue }
        if ($script:color[$dep] -eq 1) {
            $script:fail.Add("dependency cycle detected: $(($stack + $dep) -join ' -> ')")
        } elseif ($script:color[$dep] -eq 0) {
            Test-Cycle $dep ($stack + $dep)
        }
    }
    $script:color[$node] = 2
}
foreach ($id in @($byId.Keys)) {
    if ($color[$id] -eq 0) { Test-Cycle $id @($id) }
}

# .claude-plugin manifests
$marketPath = Join-Path $Root ".claude-plugin/marketplace.json"
$claudePath = Join-Path $Root ".claude-plugin/plugin.json"
if (Test-Path -LiteralPath $marketPath) {
    $market = Get-Content -LiteralPath $marketPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $mp = @($market.plugins | Where-Object { $_.name -eq $plugin.name } | Select-Object -First 1)
    if ($mp.Count -ne 1) { $fail.Add("marketplace.json: entry for $($plugin.name) missing") }
    elseif ($mp[0].version -ne $plugin.version) { $fail.Add("marketplace.json: version $($mp[0].version) != $($plugin.version)") }
}
if (Test-Path -LiteralPath $claudePath) {
    $claude = Get-Content -LiteralPath $claudePath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($claude.version -ne $plugin.version) { $fail.Add(".claude-plugin/plugin.json: version $($claude.version) != $($plugin.version)") }
    if ($claude.name -ne $plugin.name) { $fail.Add(".claude-plugin/plugin.json: name $($claude.name) != $($plugin.name)") }
}

# UTF-8 BOM check on JSON and .md/.ps1/.py files
foreach ($rel in @("plugin.json", ".claude-plugin/plugin.json", ".claude-plugin/marketplace.json", "skills/skills-registry.json")) {
    $p = Join-Path $Root $rel
    if (Test-Path -LiteralPath $p) {
        $bytes = [System.IO.File]::ReadAllBytes($p)
        if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
            $fail.Add("UTF-8 BOM present in $rel")
        }
    }
}

# Per-class API corpus completeness
$refsDir = Join-Path $Root "skills/sithasodaisy5/references"
$compFiles = @(Get-ChildItem -LiteralPath (Join-Path $Root "skills/sithasodaisy5/components") -Filter "*.md" -File)
foreach ($corpFile in @("component-api.json", "component-events.json", "component-properties.json")) {
    $cp = Join-Path $refsDir $corpFile
    if (-not (Test-Path -LiteralPath $cp)) { $fail.Add("missing API corpus: $corpFile"); continue }
    $cobj = Get-Content -LiteralPath $cp -Raw -Encoding UTF8 | ConvertFrom-Json
    $cnames = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::Ordinal)
    foreach ($n in $cobj.components.PSObject.Properties.Name) { [void]$cnames.Add($n) }
    foreach ($cf in $compFiles) {
        if (-not $cnames.Contains($cf.BaseName)) { $fail.Add("$corpFile missing component $($cf.BaseName)") }
    }
}

# Encoding integrity (mojibake / replacement chars)
$encTargets = @(Get-ChildItem -LiteralPath (Join-Path $Root "skills") -Recurse -File |
    Where-Object { $_.Extension -in '.md', '.json' -and $_.Name -ne "rules-enforcer.md" })
$mojibake = @($encTargets | Select-String -Pattern '\u00C3|\u00C2|\u00E2\u20AC|\u00EF\u00BF\u00BD|\uFFFD' -AllMatches -ErrorAction SilentlyContinue)
if ($mojibake.Count -gt 0) {
    foreach ($hit in @($mojibake | Select-Object -ExpandProperty Path -Unique | Select-Object -First 10)) {
        $fail.Add("mojibake/replacement character in $hit")
    }
}

if ($fail.Count -gt 0) {
    Write-Host "validate-skills: $($fail.Count) error(s):" -ForegroundColor Red
    foreach ($f in $fail) { Write-Host "  - $f" -ForegroundColor Red }
    exit 1
}
Write-Host "validate-skills: $($reg.skills.Count) skills, $($compFiles.Count) components, 0 error(s)" -ForegroundColor Green
exit 0
