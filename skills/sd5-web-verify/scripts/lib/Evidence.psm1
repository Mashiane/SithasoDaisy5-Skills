<#
.SYNOPSIS
    Delivery evidence helpers for the SithasoDaisy5 gate pipeline (G0-G8).
.DESCRIPTION
    Single implementation of the DELIVERY.json contract, shared by
    run-pipeline.ps1 (writer) and check-delivery.ps1 (gate).

    Evidence lives at <AppFolder>/.agent/DELIVERY.json and is written only by
    the pipeline runner. A handwritten or model-authored file is not evidence.

    Digest scope is source-only. Generated output (Objects/, assets/,
    ux-review/, .agent/) is excluded so the pipeline cannot invalidate its own
    evidence by building.
#>

$script:GateOrder = @('G0', 'G1', 'G2', 'G3', 'G4', 'G5', 'G6', 'G7', 'G8')

$script:GateNames = [ordered]@{
    G0 = 'Contract'
    G1 = 'Bootstrap'
    G2 = 'Feature Slice'
    G3 = 'Static Integrity'
    G4 = 'Build'
    G5 = 'Runtime'
    G6 = 'UX Review'
    G7 = 'Regression'
    G8 = 'Hardening'
}

function Get-GateOrder {
    return $script:GateOrder
}

function Resolve-AppRoot {
    param([Parameter(Mandatory = $true)][string]$AppPath)
    return (Resolve-Path -LiteralPath $AppPath).Path.TrimEnd('\', '/')
}

function Get-DeliveryPath {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [string]$EvidencePath = ""
    )
    $root = Resolve-AppRoot -AppPath $AppPath
    if ($EvidencePath) { return $EvidencePath }
    return (Join-Path $root ".agent\DELIVERY.json")
}

function Get-SourceManifest {
    param([Parameter(Mandatory = $true)][string]$AppPath)

    $root = Resolve-AppRoot -AppPath $AppPath
    $excludeDirs = @('objects', 'assets', 'ux-review', '.agent', '__pycache__')
    $includeRoots = @('contract', 'files', 'jsonlayouts')
    $items = New-Object System.Collections.Generic.List[string]

    Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object {
        $rel = $_.FullName.Substring($root.Length + 1)
        $parts = $rel -split '\\'
        if ($parts.Length -gt 1) {
            $dirParts = $parts[0..($parts.Length - 2)]
            foreach ($d in $dirParts) {
                if ($excludeDirs -contains $d.ToLower()) { return }
            }
        }
        # G0 regenerates the contract index with a timestamp; it is derived, not source.
        if ($rel -ieq 'contract\contract.index.json') { return }

        $ext = $_.Extension.ToLower()
        $top = $parts[0].ToLower()
        if ($ext -eq '.b4j' -or $ext -eq '.bas') { $items.Add($rel) }
        elseif ($includeRoots -contains $top) { $items.Add($rel) }
    }

    return @($items | Sort-Object { $_.ToLower() })
}

function Get-SourceDigest {
    param([Parameter(Mandatory = $true)][string]$AppPath)

    $root = Resolve-AppRoot -AppPath $AppPath
    $manifest = Get-SourceManifest -AppPath $root
    $sb = New-Object System.Text.StringBuilder

    foreach ($rel in $manifest) {
        $full = Join-Path $root $rel
        $fileHash = (Get-FileHash -LiteralPath $full -Algorithm SHA256).Hash
        [void]$sb.Append($rel.ToLower()).Append(':').Append($fileHash).Append("`n")
    }

    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        $bytes = [System.Text.Encoding]::UTF8.GetBytes($sb.ToString())
        $hash = ($sha.ComputeHash($bytes) | ForEach-Object { $_.ToString('x2') }) -join ''
    } finally {
        $sha.Dispose()
    }

    return [pscustomobject]@{
        algorithm      = 'sha256'
        sourceManifest = $manifest
        hash           = $hash
    }
}

function Resolve-SafeEvidencePath {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [Parameter(Mandatory = $true)][string]$RelativePath,
        [Parameter(Mandatory = $true)][string]$Label,
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[string]]$Problems
    )

    if ([string]::IsNullOrWhiteSpace($RelativePath) -or [System.IO.Path]::IsPathRooted($RelativePath)) {
        $Problems.Add("$Label must be a non-empty relative path")
        return $null
    }

    $root = Resolve-AppRoot -AppPath $AppPath
    $candidate = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($root, ($RelativePath -replace '/', '\')))
    $prefix = $root.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
    if (-not $candidate.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        $Problems.Add("$Label escapes the application folder: $RelativePath")
        return $null
    }
    return $candidate
}

function Test-ReceiptDigest {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        $ReceiptDigest,
        [Parameter(Mandatory = $true)][AllowEmptyCollection()][System.Collections.Generic.List[string]]$Problems,
        [Parameter(Mandatory = $true)][string]$Label
    )

    if (-not $ReceiptDigest -or $ReceiptDigest.algorithm -ne 'sha256' -or
        [string]$ReceiptDigest.hash -notmatch '^[a-fA-F0-9]{64}$') {
        $Problems.Add("$Label source digest must contain a SHA-256 hash")
        return
    }
    $current = Get-SourceDigest -AppPath $AppPath
    if ($ReceiptDigest.hash -ine $current.hash) {
        $Problems.Add("$Label source digest is stale")
    }
}

function Test-ImplementationEvidence {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [string]$ContractIndex = 'contract\contract.index.json',
        [string]$ManifestPath = '.agent\IMPLEMENTATION-MANIFEST.json',
        [string]$ComponentDocs = ''
    )

    $problems = New-Object 'System.Collections.Generic.List[string]'
    try {
        $indexPath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath $ContractIndex -Label 'Contract index' -Problems $problems
        $manifestFilePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath $ManifestPath -Label 'Implementation manifest' -Problems $problems
        if ($indexPath -and -not (Test-Path -LiteralPath $indexPath -PathType Leaf)) { $problems.Add("contract index missing: $ContractIndex") }
        if ($manifestFilePath -and -not (Test-Path -LiteralPath $manifestFilePath -PathType Leaf)) { $problems.Add("implementation manifest missing: $ManifestPath") }
        if ($problems.Count -gt 0) { return [pscustomobject]@{ Passed = $false; Problems = $problems.ToArray() } }

        $index = Get-Content -LiteralPath $indexPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $manifestData = Get-Content -LiteralPath $manifestFilePath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($index.status -ne 'PASS') { $problems.Add("contract index status=$($index.status)") }
        if ($manifestData.schemaVersion -ne 1) { $problems.Add('implementation manifest schemaVersion must be 1') }
        if ($manifestData.status -ne 'PASS') { $problems.Add("implementation manifest status=$($manifestData.status)") }
        Test-ReceiptDigest -AppPath $AppPath -ReceiptDigest $manifestData.sourceDigest -Problems $problems -Label 'Implementation manifest'

        $contractScreens = @($index.screens)
        $manifestScreens = @($manifestData.screens)
        if ($contractScreens.Count -eq 0) { $problems.Add('contract index contains no screens') }
        if ($manifestScreens.Count -ne $contractScreens.Count) { $problems.Add('implementation manifest screen count does not match the contract') }
        $contractIds = @{}
        foreach ($screen in $contractScreens) {
            $id = [string]$screen.id
            if ([string]::IsNullOrWhiteSpace($id)) {
                $problems.Add('contract index contains a screen without an id')
            } elseif ($contractIds.ContainsKey($id)) {
                $problems.Add("contract index contains duplicate screen $id")
            } else {
                $contractIds[$id] = $true
            }
        }

        $manifestById = @{}
        foreach ($record in $manifestScreens) {
            if ([string]::IsNullOrWhiteSpace([string]$record.id)) {
                $problems.Add('implementation manifest contains a screen without an id')
            } elseif ($manifestById.ContainsKey([string]$record.id)) {
                $problems.Add("implementation manifest contains duplicate screen $($record.id)")
            } else {
                $manifestById[[string]$record.id] = $record
            }
        }

        $docsRoot = $ComponentDocs
        if ([string]::IsNullOrWhiteSpace($docsRoot)) {
            $docsRoot = Join-Path (Split-Path -Parent $PSScriptRoot) '..\..\..\sithasodaisy5\components'
            $docsRoot = [System.IO.Path]::GetFullPath($docsRoot)
        }
        foreach ($screen in $contractScreens) {
            $screenId = [string]$screen.id
            if ([string]::IsNullOrWhiteSpace($screenId) -or -not $manifestById.ContainsKey($screenId)) {
                $problems.Add("$screenId missing from implementation manifest")
                continue
            }
            $record = $manifestById[$screenId]
            $codePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath ([string]$record.file) -Label "$screenId source file" -Problems $problems
            if (-not $codePath -or -not (Test-Path -LiteralPath $codePath -PathType Leaf)) {
                $problems.Add("$screenId code file missing: $($record.file)")
                continue
            }
            $codeLines = @(Get-Content -LiteralPath $codePath -Encoding UTF8)
            $codeText = $codeLines -join "`n"
            foreach ($component in @($screen.components)) {
                if ([string]::IsNullOrWhiteSpace([string]$component)) { continue }
                if ($component -like 'SDUI5*' -and -not (Test-Path -LiteralPath (Join-Path $docsRoot "$component.md") -PathType Leaf)) {
                    $problems.Add("$screenId references undocumented component $component")
                }
                $componentRecords = @($record.components | Where-Object { $_.name -eq $component })
                if ($componentRecords.Count -ne 1) {
                    $problems.Add("$screenId must have exactly one implementation record for $component")
                    continue
                }
                $componentRecord = $componentRecords[0]
                if ($componentRecord.memberListChecked -ne $true) {
                    $problems.Add("$screenId component $component lacks provenance member-list verification")
                }
                $checkedAt = [string]$componentRecord.checkedAt
                $parsedDate = [datetime]::MinValue
                if (-not [datetime]::TryParseExact($checkedAt, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$parsedDate)) {
                    $problems.Add("$screenId component $component checkedAt must use yyyy-MM-dd")
                }
                $codeEvidence = @($componentRecord.codeEvidence)
                if ($codeEvidence.Count -eq 0) {
                    $problems.Add("$screenId component $component lacks line-specific code evidence")
                    continue
                }
                $foundReference = $false
                foreach ($item in $codeEvidence) {
                    $evidencePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath ([string]$item.file) -Label "$screenId $component code evidence" -Problems $problems
                    if (-not $evidencePath -or -not (Test-Path -LiteralPath $evidencePath -PathType Leaf)) {
                        $problems.Add("$screenId $component evidence file missing: $($item.file)")
                        continue
                    }
                    $evidenceLines = @(Get-Content -LiteralPath $evidencePath -Encoding UTF8)
                    $lineStart = 0
                    $lineEnd = 0
                    if (-not [int]::TryParse([string]$item.lineStart, [ref]$lineStart) -or
                        -not [int]::TryParse([string]$item.lineEnd, [ref]$lineEnd) -or
                        $lineStart -lt 1 -or $lineEnd -lt $lineStart -or $lineEnd -gt $evidenceLines.Count) {
                        $problems.Add("$screenId $component evidence has an invalid line range in $($item.file)")
                        continue
                    }
                    $citedLines = $evidenceLines[($lineStart - 1)..($lineEnd - 1)] -join "`n"
                    if ($citedLines.IndexOf([string]$component, [System.StringComparison]::Ordinal) -ge 0) {
                        $foundReference = $true
                    } else {
                        $problems.Add("$screenId $component is not present in cited lines $lineStart-$lineEnd of $($item.file)")
                    }
                }
                if (-not $foundReference) { $problems.Add("$screenId component $component has no verified line-level source reference") }
                if ($codeText.IndexOf([string]$component, [System.StringComparison]::Ordinal) -lt 0) {
                    $problems.Add("$screenId code file does not reference component $component")
                }
            }
        }
    } catch {
        $problems.Add("implementation evidence unreadable: $($_.Exception.Message)")
    }
    return [pscustomobject]@{ Passed = ($problems.Count -eq 0); Problems = $problems.ToArray() }
}

function Test-UXEvidence {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [string]$ContractIndex = 'contract\contract.index.json',
        [string]$ReceiptPath = 'ux-review\UX-EVIDENCE.json'
    )

    $problems = New-Object 'System.Collections.Generic.List[string]'
    try {
        $indexPath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath $ContractIndex -Label 'Contract index' -Problems $problems
        $receiptFilePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath $ReceiptPath -Label 'UX receipt' -Problems $problems
        if ($indexPath -and -not (Test-Path -LiteralPath $indexPath -PathType Leaf)) { $problems.Add("contract index missing: $ContractIndex") }
        if ($receiptFilePath -and -not (Test-Path -LiteralPath $receiptFilePath -PathType Leaf)) { $problems.Add("UX receipt missing: $ReceiptPath") }
        if ($problems.Count -gt 0) { return [pscustomobject]@{ Passed = $false; Problems = $problems.ToArray() } }

        $index = Get-Content -LiteralPath $indexPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $receipt = Get-Content -LiteralPath $receiptFilePath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($index.status -ne 'PASS') { $problems.Add("contract index status=$($index.status)") }
        if ($receipt.schemaVersion -ne 1) { $problems.Add('UX receipt schemaVersion must be 1') }
        if ($receipt.status -ne 'PASS') { $problems.Add("UX receipt status=$($receipt.status)") }
        if ($receipt.verdict -ne 'APPROVED') { $problems.Add("UX receipt verdict=$($receipt.verdict)") }
        if ([string]::IsNullOrWhiteSpace([string]$receipt.review.reviewer)) { $problems.Add('UX receipt lacks reviewer identity') }
        if ([string]$receipt.review.role -cne 'human') { $problems.Add('UX receipt reviewer role must be human') }
        $approvedAt = [datetime]::MinValue
        if (-not [datetime]::TryParseExact([string]$receipt.review.approvedAt, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$approvedAt)) {
            $problems.Add('UX receipt approvedAt must use yyyy-MM-dd')
        }
        Test-ReceiptDigest -AppPath $AppPath -ReceiptDigest $receipt.sourceDigest -Problems $problems -Label 'UX receipt'

        $contractScreens = @($index.screens)
        $contractIds = @($contractScreens | ForEach-Object { [string]$_.id })
        if ($contractIds.Count -eq 0) { $problems.Add('contract index contains no screens') }
        $uniqueContractIds = @{}
        foreach ($id in $contractIds) {
            if ([string]::IsNullOrWhiteSpace($id)) {
                $problems.Add('contract index contains a screen without an id')
            } elseif ($uniqueContractIds.ContainsKey($id)) {
                $problems.Add("contract index contains duplicate screen $id")
            } else {
                $uniqueContractIds[$id] = $true
            }
        }
        $screens = @($receipt.screens)
        $coverage = @{}
        foreach ($screen in $screens) {
            $id = [string]$screen.id
            $viewport = [string]$screen.viewport
            if ($contractIds -notcontains $id) { $problems.Add("UX screenshot references uncontracted screen: $id") }
            $kind = if ($viewport -eq 'desktop') { 'desktop' } elseif ($viewport -in @('phone', 'mobile')) { 'phone' } else { '' }
            if (-not $kind) {
                $problems.Add("UX screenshot has unsupported viewport '$viewport'")
                continue
            }
            $key = "$id|$kind"
            if ($coverage.ContainsKey($key)) { $problems.Add("duplicate $kind screenshot record for $id") }
            $coverage[$key] = $true

            $imagePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath ([string]$screen.file) -Label "UX screenshot for $id" -Problems $problems
            if (-not $imagePath -or -not (Test-Path -LiteralPath $imagePath -PathType Leaf)) {
                $problems.Add("UX screenshot missing: $($screen.file)")
                continue
            }
            if ([string]$screen.sha256 -notmatch '^[a-fA-F0-9]{64}$') {
                $problems.Add("UX screenshot SHA-256 is missing or invalid: $($screen.file)")
            } elseif ((Get-FileHash -LiteralPath $imagePath -Algorithm SHA256).Hash -ine [string]$screen.sha256) {
                $problems.Add("UX screenshot hash mismatch: $($screen.file)")
            }
            $width = 0
            $height = 0
            if (-not [int]::TryParse([string]$screen.width, [ref]$width) -or
                -not [int]::TryParse([string]$screen.height, [ref]$height) -or $width -le 0 -or $height -le 0) {
                $problems.Add("UX screenshot dimensions must be positive integers: $($screen.file)")
            } elseif (($kind -eq 'desktop' -and $width -lt 1024) -or ($kind -eq 'phone' -and $width -gt 600)) {
                $problems.Add("UX screenshot width does not match its $kind viewport: $($screen.file)")
            }
        }
        foreach ($id in $contractIds) {
            foreach ($kind in @('desktop', 'phone')) {
                if (-not $coverage.ContainsKey("$id|$kind")) { $problems.Add("UX receipt lacks $kind screenshot for contracted screen $id") }
            }
        }
        if ($screens.Count -ne ($contractIds.Count * 2)) { $problems.Add('UX screenshot record count must be exactly two per contracted screen') }
    } catch {
        $problems.Add("UX receipt unreadable: $($_.Exception.Message)")
    }
    return [pscustomobject]@{ Passed = ($problems.Count -eq 0); Problems = $problems.ToArray() }
}

function Get-RegressionSummaryBlock {
    param([Parameter(Mandatory = $true)]$Receipt)

    $journeys = @($Receipt.journeys | Sort-Object { [string]$_.id } | ForEach-Object {
        "$([string]$_.id)=$([string]$_.status):$([string]$_.classification)"
    }) -join '; '
    $failureCounts = @('introduced', 'fixed', 'pre_existing', 'unverified' | ForEach-Object {
        "$_=$(@($Receipt.failures.$_).Count)"
    }) -join '; '
    return @(
        '<!-- regression-evidence-summary:v1 -->'
        "Decision: $([string]$Receipt.verdict)"
        "Baseline: $([string]$Receipt.baseline)"
        "Journeys: $journeys"
        "Failures: $failureCounts"
        '<!-- /regression-evidence-summary -->'
    ) -join "`n"
}

function Test-RegressionEvidence {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [string]$ReceiptPath = '.agent\REGRESSION.json',
        [string]$Report = '.agent\REGRESSION.md'
    )

    $problems = New-Object 'System.Collections.Generic.List[string]'
    try {
        $receiptFilePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath $ReceiptPath -Label 'Regression receipt' -Problems $problems
        $reportPath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath $Report -Label 'Regression report' -Problems $problems
        if ($receiptFilePath -and -not (Test-Path -LiteralPath $receiptFilePath -PathType Leaf)) { $problems.Add("regression receipt missing: $ReceiptPath") }
        if ($reportPath -and -not (Test-Path -LiteralPath $reportPath -PathType Leaf)) { $problems.Add("regression report missing: $Report") }
        if ($problems.Count -gt 0) { return [pscustomobject]@{ Passed = $false; Problems = $problems.ToArray() } }

        $receiptObject = Get-Content -LiteralPath $receiptFilePath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($receiptObject.schemaVersion -ne 1) { $problems.Add('regression receipt schemaVersion must be 1') }
        if ($receiptObject.status -ne 'PASS') { $problems.Add("regression receipt status=$($receiptObject.status)") }
        if ($receiptObject.verdict -ne 'PASS') { $problems.Add("regression receipt verdict=$($receiptObject.verdict)") }
        if ([string]::IsNullOrWhiteSpace([string]$receiptObject.baseline)) { $problems.Add('regression receipt baseline is missing') }
        if (@($receiptObject.scope).Count -eq 0) { $problems.Add('regression receipt scope is empty') }
        Test-ReceiptDigest -AppPath $AppPath -ReceiptDigest $receiptObject.sourceDigest -Problems $problems -Label 'Regression receipt'

        $journeys = @($receiptObject.journeys)
        if ($journeys.Count -eq 0) { $problems.Add('regression receipt contains no journeys') }
        $journeyIds = @{}
        foreach ($journey in $journeys) {
            $id = [string]$journey.id
            if ([string]::IsNullOrWhiteSpace($id)) {
                $problems.Add('regression journey is missing an id')
            } elseif ($journeyIds.ContainsKey($id)) {
                $problems.Add("duplicate regression journey id: $id")
            } else {
                $journeyIds[$id] = $true
            }
            if ($journey.status -ne 'PASS') { $problems.Add("$id status=$($journey.status)") }
            if ([string]::IsNullOrWhiteSpace([string]$journey.classification)) { $problems.Add("$id lacks a failure classification") }
            $evidence = @($journey.evidence)
            if ($evidence.Count -eq 0) { $problems.Add("$id lacks evidence") }
            foreach ($path in $evidence) {
                $evidencePath = Resolve-SafeEvidencePath -AppPath $AppPath -RelativePath ([string]$path) -Label "$id evidence" -Problems $problems
                if ($evidencePath -and -not (Test-Path -LiteralPath $evidencePath -PathType Leaf)) { $problems.Add("$id evidence file missing: $path") }
            }
        }

        foreach ($category in @('introduced', 'fixed', 'pre_existing', 'unverified')) {
            if (-not ($receiptObject.failures.PSObject.Properties.Name -contains $category)) {
                $problems.Add("regression receipt failures.$category is missing")
            }
        }
        if (@($receiptObject.failures.introduced).Count -gt 0) { $problems.Add('introduced failures remain') }
        if (@($receiptObject.failures.unverified).Count -gt 0) { $problems.Add('unverified failures remain') }

        $markdown = Get-Content -LiteralPath $reportPath -Raw -Encoding UTF8
        if ([string]::IsNullOrWhiteSpace($markdown)) {
            $problems.Add('regression report is empty')
        } else {
            $expectedBlock = Get-RegressionSummaryBlock -Receipt $receiptObject
            $startMarker = '<!-- regression-evidence-summary:v1 -->'
            $endMarker = '<!-- /regression-evidence-summary -->'
            if ([regex]::Matches($markdown, [regex]::Escape($startMarker)).Count -ne 1 -or
                [regex]::Matches($markdown, [regex]::Escape($endMarker)).Count -ne 1) {
                $problems.Add('regression Markdown must contain exactly one evidence summary block')
            } elseif (-not $markdown.Contains($expectedBlock)) {
                $problems.Add('regression Markdown summary does not match the JSON receipt')
            }
        }
    } catch {
        $problems.Add("regression evidence unreadable: $($_.Exception.Message)")
    }
    return [pscustomobject]@{ Passed = ($problems.Count -eq 0); Problems = $problems.ToArray() }
}

function Write-DeliveryJson {
    param(
        [Parameter(Mandatory = $true)]$Delivery,
        [Parameter(Mandatory = $true)][string]$Path
    )
    $dir = Split-Path -Parent $Path
    if ($dir -and -not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    $json = $Delivery | ConvertTo-Json -Depth 8
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $json, $utf8)
}

function Initialize-Delivery {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [string]$SuiteVersion = 'unknown',
        [string]$EvidencePath = ""
    )

    $root = Resolve-AppRoot -AppPath $AppPath
    $path = Get-DeliveryPath -AppPath $root -EvidencePath $EvidencePath

    $gates = @()
    foreach ($g in $script:GateOrder) {
        $gates += [ordered]@{
            id       = $g
            name     = $script:GateNames[$g]
            status   = 'NOT RUN'
            script   = $null
            exitCode = $null
            evidence = @()
        }
    }

    $delivery = [ordered]@{
        schemaVersion = 1
        app           = [ordered]@{
            name   = (Split-Path -Leaf $root)
            folder = $root
        }
        pipeline      = [ordered]@{
            suiteVersion = $SuiteVersion
            host         = "$($PSVersionTable.PSEdition) $($PSVersionTable.PSVersion) / $([System.Environment]::OSVersion.VersionString)"
            startedAt    = (Get-Date).ToUniversalTime().ToString('o')
            endedAt      = $null
        }
        gates         = $gates
        overall       = 'PARTIAL'
        digest        = $null
    }

    Write-DeliveryJson -Delivery $delivery -Path $path
    return $path
}

function Update-DeliveryGate {
    param(
        [Parameter(Mandatory = $true)][string]$EvidencePath,
        [Parameter(Mandatory = $true)][string]$Id,
        [Parameter(Mandatory = $true)][string]$Status,
        [string]$Script,
        $ExitCode,
        [string[]]$Evidence = @()
    )

    if (-not (Test-Path -LiteralPath $EvidencePath)) { return }
    $delivery = Get-Content -LiteralPath $EvidencePath -Raw | ConvertFrom-Json
    $gate = @($delivery.gates) | Where-Object { $_.id -eq $Id } | Select-Object -First 1
    if (-not $gate) { return }

    $gate.status = $Status
    if ($PSBoundParameters.ContainsKey('Script')) { $gate.script = $Script }
    if ($PSBoundParameters.ContainsKey('ExitCode')) { $gate.exitCode = $ExitCode }
    if ($PSBoundParameters.ContainsKey('Evidence')) { $gate.evidence = @($Evidence) }

    Write-DeliveryJson -Delivery $delivery -Path $EvidencePath
}

function Complete-Delivery {
    param(
        [Parameter(Mandatory = $true)][string]$EvidencePath,
        $Digest
    )

    if (-not (Test-Path -LiteralPath $EvidencePath)) { return 'ABSENT' }
    $delivery = Get-Content -LiteralPath $EvidencePath -Raw | ConvertFrom-Json
    $delivery.pipeline.endedAt = (Get-Date).ToUniversalTime().ToString('o')
    if ($Digest) { $delivery.digest = $Digest }

    $gates = @($delivery.gates)
    if (@($gates | Where-Object { $_.status -eq 'FAIL' -or $_.status -eq 'BLOCKED' }).Count -gt 0) {
        $delivery.overall = 'FAIL'
    } elseif (@($gates | Where-Object { $_.status -ne 'PASS' }).Count -gt 0) {
        $delivery.overall = 'PARTIAL'
    } else {
        $delivery.overall = 'PASS'
    }

    Write-DeliveryJson -Delivery $delivery -Path $EvidencePath
    return $delivery.overall
}

function Test-DeliveryValidity {
    param(
        [Parameter(Mandatory = $true)][string]$AppPath,
        [string]$EvidencePath = ""
    )

    $root = Resolve-AppRoot -AppPath $AppPath
    $path = Get-DeliveryPath -AppPath $root -EvidencePath $EvidencePath
    $result = [ordered]@{
        verdict  = 'ABSENT'
        exitCode = 1
        reasons  = @()
        digest   = $null
    }

    if (-not (Test-Path -LiteralPath $path)) {
        $result.reasons += "no evidence at $path"
        return [pscustomobject]$result
    }

    try {
        $delivery = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
    } catch {
        $result.reasons += 'evidence file is unparseable'
        return [pscustomobject]$result
    }

    $gates = @($delivery.gates)
    $missing = @($script:GateOrder | Where-Object {
            $id = $_
            -not ($gates | Where-Object { $_.id -eq $id })
        })
    if ($missing.Count -gt 0) {
        $result.reasons += "gates missing from evidence: $($missing -join ', ')"
    }

    $failed = @($gates | Where-Object { $_.status -eq 'FAIL' -or $_.status -eq 'BLOCKED' })
    $open = @($gates | Where-Object { $_.status -eq 'NOT RUN' -or $_.status -eq 'NOT APPLICABLE' })

    foreach ($gate in @($gates | Where-Object { $_.status -eq 'PASS' })) {
        if ($null -ne $gate.exitCode -and [int]$gate.exitCode -ne 0) {
            $result.reasons += "$($gate.id) marked PASS with exitCode $($gate.exitCode)"
        }
        foreach ($item in @($gate.evidence)) {
            if ($item -and -not (Test-Path -LiteralPath (Join-Path $root $item))) {
                $result.reasons += "$($gate.id) evidence missing: $item"
            }
        }
    }

    if ($delivery.digest -and $delivery.digest.hash) {
        $current = Get-SourceDigest -AppPath $root
        $result.digest = $delivery.digest.hash
        if ($current.hash -ne $delivery.digest.hash) {
            $result.verdict = 'STALE'
            $result.reasons += 'source changed since the pipeline ran (digest mismatch)'
            return [pscustomobject]$result
        }
    } else {
        $result.reasons += 'evidence has no source digest'
    }

    $isDeliverable = ($delivery.overall -eq 'PASS') -and
        ($failed.Count -eq 0) -and
        ($open.Count -eq 0) -and
        ($missing.Count -eq 0) -and
        ($result.reasons.Count -eq 0)

    if ($isDeliverable) {
        $result.verdict = 'DELIVERABLE'
        $result.exitCode = 0
    } elseif ($failed.Count -gt 0 -or $delivery.overall -eq 'FAIL') {
        $result.verdict = 'FAILED'
    } elseif ($open.Count -gt 0 -or $delivery.overall -eq 'PARTIAL') {
        $result.verdict = 'PARTIAL'
    } else {
        $result.verdict = 'INCONSISTENT'
    }

    return [pscustomobject]$result
}

Export-ModuleMember -Function `
    Get-GateOrder, Get-SourceManifest, Get-SourceDigest, `
    Test-ImplementationEvidence, Test-UXEvidence, Test-RegressionEvidence, Get-RegressionSummaryBlock, `
    Initialize-Delivery, Update-DeliveryGate, Complete-Delivery, Test-DeliveryValidity
