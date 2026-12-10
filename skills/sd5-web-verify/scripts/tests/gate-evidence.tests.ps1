$ErrorActionPreference = 'Stop'
$modulePath = Join-Path $PSScriptRoot '..\lib\Evidence.psm1'
Import-Module $modulePath -Force

function Assert-Passed {
    param([string]$Name, $Result)
    if (-not $Result.Passed) {
        throw "$Name expected PASS; got: $($Result.Problems -join '; ')"
    }
    Write-Host "PASS $Name"
}

function Assert-FailedWith {
    param([string]$Name, $Result, [string]$Expected)
    if ($Result.Passed -or -not (($Result.Problems -join "`n").Contains($Expected))) {
        throw "$Name expected failure containing '$Expected'; got: $($Result.Problems -join '; ')"
    }
    Write-Host "PASS $Name"
}

function Write-JsonFile {
    param([string]$Path, $Value)
    $json = ConvertTo-Json -InputObject $Value -Depth 12
    [System.IO.File]::WriteAllText($Path, $json, (New-Object System.Text.UTF8Encoding($false)))
}

$fixture = Join-Path ([System.IO.Path]::GetTempPath()) ("sd5-gate-evidence-tests-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $fixture | Out-Null
try {
    $null = New-Item -ItemType Directory -Path (Join-Path $fixture 'contract')
    $null = New-Item -ItemType Directory -Path (Join-Path $fixture '.agent')
    $null = New-Item -ItemType Directory -Path (Join-Path $fixture 'ux-review\screens')
    $null = New-Item -ItemType Directory -Path (Join-Path $fixture 'evidence')
    $docs = Join-Path $fixture 'component-docs'
    $null = New-Item -ItemType Directory -Path $docs
    Set-Content -LiteralPath (Join-Path $docs 'SDUI5Card.md') -Value 'API reference' -Encoding UTF8

    $source = Join-Path $fixture 'pgExample.bas'
    Set-Content -LiteralPath $source -Value @(
        'Sub BuildPage'
        '    Dim card As SDUI5Card'
        'End Sub'
    ) -Encoding UTF8
    $index = [ordered]@{
        status = 'PASS'
        screens = @([ordered]@{ id = 'SCREEN-001'; components = @('SDUI5Card') })
    }
    $indexPath = Join-Path $fixture 'contract\contract.index.json'
    Write-JsonFile $indexPath $index
    $digest = Get-SourceDigest -AppPath $fixture

    $implementation = [ordered]@{
        schemaVersion = 1
        status = 'PASS'
        sourceDigest = [ordered]@{ algorithm = 'sha256'; hash = $digest.hash }
        screens = @([ordered]@{
            id = 'SCREEN-001'
            file = 'pgExample.bas'
            components = @([ordered]@{
                name = 'SDUI5Card'
                memberListChecked = $true
                checkedAt = (Get-Date -Format 'yyyy-MM-dd')
                codeEvidence = @([ordered]@{ file = 'pgExample.bas'; lineStart = 2; lineEnd = 2 })
            })
        })
    }
    $manifestPath = Join-Path $fixture '.agent\IMPLEMENTATION-MANIFEST.json'
    Write-JsonFile $manifestPath $implementation
    Assert-Passed 'G2 accepts current manifest with component-specific source lines' (Test-ImplementationEvidence -AppPath $fixture -ComponentDocs $docs)

    $implementation.screens[0].components[0].codeEvidence[0].lineStart = 1
    $implementation.screens[0].components[0].codeEvidence[0].lineEnd = 1
    Write-JsonFile $manifestPath $implementation
    Assert-FailedWith 'G2 rejects source ranges that do not reference the component' (Test-ImplementationEvidence -AppPath $fixture -ComponentDocs $docs) 'not present in cited lines'
    $implementation.screens[0].components[0].codeEvidence[0].file = '..\outside.bas'
    Write-JsonFile $manifestPath $implementation
    Assert-FailedWith 'G2 rejects evidence paths that escape the app' (Test-ImplementationEvidence -AppPath $fixture -ComponentDocs $docs) 'escapes the application folder'
    $implementation.screens[0].components[0].codeEvidence[0] = [ordered]@{ file = 'pgExample.bas'; lineStart = 2; lineEnd = 2 }
    Write-JsonFile $manifestPath $implementation

    $desktop = Join-Path $fixture 'ux-review\screens\desktop.png'
    $phone = Join-Path $fixture 'ux-review\screens\phone.png'
    [System.IO.File]::WriteAllBytes($desktop, [byte[]](1, 2, 3, 4))
    [System.IO.File]::WriteAllBytes($phone, [byte[]](5, 6, 7, 8))
    $ux = [ordered]@{
        schemaVersion = 1
        status = 'PASS'
        sourceDigest = [ordered]@{ algorithm = 'sha256'; hash = $digest.hash }
        verdict = 'APPROVED'
        review = [ordered]@{
            reviewer = 'Reviewer One'
            role = 'human'
            approvedAt = (Get-Date -Format 'yyyy-MM-dd')
        }
        screens = @(
            [ordered]@{ id = 'SCREEN-001'; viewport = 'desktop'; width = 1280; height = 900; file = 'ux-review/screens/desktop.png'; sha256 = (Get-FileHash $desktop -Algorithm SHA256).Hash.ToLowerInvariant() },
            [ordered]@{ id = 'SCREEN-001'; viewport = 'phone'; width = 390; height = 844; file = 'ux-review/screens/phone.png'; sha256 = (Get-FileHash $phone -Algorithm SHA256).Hash.ToLowerInvariant() }
        )
    }
    $uxPath = Join-Path $fixture 'ux-review\UX-EVIDENCE.json'
    Write-JsonFile $uxPath $ux
    Assert-Passed 'G6 accepts human-approved, hash-matched screen captures' (Test-UXEvidence -AppPath $fixture)
    $ux.review.role = 'agent'
    Write-JsonFile $uxPath $ux
    Assert-FailedWith 'G6 rejects non-human approval' (Test-UXEvidence -AppPath $fixture) 'role must be human'
    $ux.review.role = 'human'
    $ux.screens[0].sha256 = ('0' * 64)
    Write-JsonFile $uxPath $ux
    Assert-FailedWith 'G6 rejects incorrect screenshot hashes' (Test-UXEvidence -AppPath $fixture) 'hash mismatch'
    $ux.screens[0].sha256 = (Get-FileHash $desktop -Algorithm SHA256).Hash.ToLowerInvariant()
    $ux.screens = @($ux.screens[0])
    Write-JsonFile $uxPath $ux
    Assert-FailedWith 'G6 requires both viewport captures for each contracted screen' (Test-UXEvidence -AppPath $fixture) 'lacks phone screenshot'

    $journeyEvidence = Join-Path $fixture 'evidence\journey.md'
    Set-Content -LiteralPath $journeyEvidence -Value 'Observed successful journey' -Encoding UTF8
    $regression = [ordered]@{
        schemaVersion = 1
        status = 'PASS'
        sourceDigest = [ordered]@{ algorithm = 'sha256'; hash = $digest.hash }
        baseline = 'GREENFIELD'
        scope = @('DIRECT:pgExample.bas')
        journeys = @([ordered]@{ id = 'JRN-001'; status = 'PASS'; classification = 'unchanged'; evidence = @('evidence/journey.md') })
        failures = [ordered]@{ introduced = @(); fixed = @(); pre_existing = @(); unverified = @() }
        verdict = 'PASS'
    }
    $regressionPath = Join-Path $fixture '.agent\REGRESSION.json'
    $reportPath = Join-Path $fixture '.agent\REGRESSION.md'
    Write-JsonFile $regressionPath $regression
    $summary = Get-RegressionSummaryBlock -Receipt $regression
    Set-Content -LiteralPath $reportPath -Value ("# Regression report`n`n" + $summary) -Encoding UTF8
    Assert-Passed 'G7 accepts a current receipt with existing journey evidence and matching report' (Test-RegressionEvidence -AppPath $fixture)
    Set-Content -LiteralPath $reportPath -Value ("# Regression report`n`n" + $summary.Replace('Decision: PASS', 'Decision: FAIL')) -Encoding UTF8
    Assert-FailedWith 'G7 rejects a Markdown summary inconsistent with JSON' (Test-RegressionEvidence -AppPath $fixture) 'does not match the JSON receipt'
    Set-Content -LiteralPath $reportPath -Value ("# Regression report`n`n" + $summary) -Encoding UTF8
    $regression.journeys[0].evidence = @('evidence/missing.md')
    Write-JsonFile $regressionPath $regression
    Assert-FailedWith 'G7 rejects missing journey evidence files' (Test-RegressionEvidence -AppPath $fixture) 'evidence file missing'
} finally {
    Remove-Item -LiteralPath $fixture -Recurse -Force
}
