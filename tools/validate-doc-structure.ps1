<#
.SYNOPSIS
    Validate markdown structure, canonical RULE-*/NEG-* IDs, and relative links/anchors.
#>
param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"
$Root = [System.IO.Path]::GetFullPath($Root)
$skillsRoot = Join-Path $Root "skills"
$errors = New-Object System.Collections.Generic.List[string]

$ruleFile = Join-Path $skillsRoot "sithasodaisy5/references/rules-enforcer.md"
$negFile = Join-Path $skillsRoot "sithasodaisy5/references/negative-knowledge.md"

$ruleDefs = New-Object 'System.Collections.Generic.HashSet[string]'
if (Test-Path -LiteralPath $ruleFile) {
    $rt = [System.IO.File]::ReadAllText($ruleFile)
    foreach ($m in [regex]::Matches($rt, "(?m)^###\s+(RULE-[A-Z0-9-]+)\b")) {
        [void]$ruleDefs.Add($m.Groups[1].Value.ToUpperInvariant())
    }
}

$negDefs = New-Object 'System.Collections.Generic.HashSet[string]'
if (Test-Path -LiteralPath $negFile) {
    $nt = [System.IO.File]::ReadAllText($negFile)
    foreach ($m in [regex]::Matches($nt, "(?m)^###\s+(NEG-\d+)\b")) {
        [void]$negDefs.Add($m.Groups[1].Value.ToUpperInvariant())
    }
}

function Get-Anchors([string]$Path) {
    $set = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    $text = [System.IO.File]::ReadAllText($Path)
    foreach ($m in [regex]::Matches($text, '<a\s+id="([^"]+)"')) { [void]$set.Add($m.Groups[1].Value) }
    foreach ($m in [regex]::Matches($text, '(?m)^#{1,6}\s+(.+)$')) {
        $slug = $m.Groups[1].Value.Trim().ToLowerInvariant()
        $slug = $slug -replace '[`*_~\[\]\(\)\{\}:;,.!?"“”‘’]', ''
        $slug = $slug -replace '[^a-z0-9\- ]', ''
        $slug = $slug -replace ' ', '-'
        $slug = $slug.Trim('-')
        if ($slug) { [void]$set.Add($slug) }
    }
    return $set
}

$anchorCache = @{}
$mdFiles = @()
$mdFiles += Get-ChildItem -LiteralPath $skillsRoot -Recurse -Filter "*.md" -File
foreach ($extra in @("README.md", "CONSTRAINTS.md")) {
    $ep = Join-Path $Root $extra
    if (Test-Path -LiteralPath $ep) { $mdFiles += Get-Item -LiteralPath $ep }
}
$docsDir = Join-Path $Root "docs"
if (Test-Path -LiteralPath $docsDir) {
    $mdFiles += Get-ChildItem -LiteralPath $docsDir -Recurse -Filter "*.md" -File
}
$ghDir = Join-Path $Root ".github"
if (Test-Path -LiteralPath $ghDir) {
    $mdFiles += Get-ChildItem -LiteralPath $ghDir -Recurse -Filter "*.md" -File
}

foreach ($f in $mdFiles) {
    $text = [System.IO.File]::ReadAllText($f.FullName)
    $rel = $f.FullName.Substring($Root.Length + 1)

    # Cited RULE-* and NEG-* IDs must exist in canonical references (skip historical changelog prose in README.md)
    if ($rel -ne "README.md") {
        foreach ($m in [regex]::Matches($text, '\b(RULE-[A-Z]+-\d+)\b')) {
            $id = $m.Groups[1].Value.ToUpperInvariant()
            if (-not $ruleDefs.Contains($id)) { $errors.Add("${rel}: undefined rule ID $id") }
        }
        foreach ($m in [regex]::Matches($text, '\b(NEG-\d+)\b')) {
            $id = $m.Groups[1].Value.ToUpperInvariant()
            if (-not $negDefs.Contains($id)) { $errors.Add("${rel}: undefined negative rule $id") }
        }
    }

    # Check relative markdown links (outside code fences)
    $inFence = $false
    foreach ($line in ($text -split "`r?`n")) {
        if ($line.Trim() -match '^```') { $inFence = -not $inFence; continue }
        if ($inFence) { continue }
        foreach ($lm in [regex]::Matches($line, '(?<!!)\[[^\]]+\]\(([^)]+)\)')) {
            $rawTarget = $lm.Groups[1].Value.Trim()
            if ($rawTarget -match '^(?:https?|mailto|conversation|file):' -or $rawTarget.StartsWith('#')) { continue }
            $parts = $rawTarget -split '#', 2
            $pathPart = $parts[0]
            if (-not $pathPart) { continue }
            $resolved = [System.IO.Path]::GetFullPath((Join-Path $f.DirectoryName $pathPart))
            if (-not (Test-Path -LiteralPath $resolved)) {
                $errors.Add("${rel}: broken link '$rawTarget'")
                continue
            }
            if ($parts.Count -eq 2 -and $parts[1] -and (Test-Path -LiteralPath $resolved -PathType Leaf)) {
                if (-not $anchorCache.ContainsKey($resolved)) { $anchorCache[$resolved] = Get-Anchors $resolved }
                if (-not $anchorCache[$resolved].Contains($parts[1])) {
                    $errors.Add("${rel}: broken anchor '$rawTarget'")
                }
            }
        }
    }
}

# Verify all sithasodaisy5/references/*.md are reachable from sithasodaisy5/SKILL.md
$domainSkill = Join-Path $skillsRoot "sithasodaisy5/SKILL.md"
$domainText = [System.IO.File]::ReadAllText($domainSkill)
foreach ($ref in (Get-ChildItem -LiteralPath (Join-Path $skillsRoot "sithasodaisy5/references") -Filter "*.md" -File)) {
    if ($domainText -notmatch [regex]::Escape($ref.Name)) {
        $errors.Add("skills/sithasodaisy5/SKILL.md does not link reference $($ref.Name)")
    }
}

if ($errors.Count -gt 0) {
    Write-Host "validate-doc-structure: $($errors.Count) error(s):" -ForegroundColor Red
    foreach ($e in ($errors | Select-Object -Unique)) { Write-Host "  - $e" -ForegroundColor Red }
    exit 1
}
Write-Host "validate-doc-structure: $($mdFiles.Count) files, $($ruleDefs.Count) RULE-* defs, $($negDefs.Count) NEG-* defs, 0 error(s)" -ForegroundColor Green
exit 0
