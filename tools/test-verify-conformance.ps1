$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$gate = Join-Path $root 'skills\sd5-web-verify\scripts\verify-conformance.ps1'
$shell = (Get-Process -Id $PID).Path
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("sd5-verify-conformance-" + [guid]::NewGuid().ToString('N'))
$appRoot = Join-Path $tempRoot 'app'
$skillRoot = Join-Path $tempRoot 'skill'
$tests = New-Object System.Collections.Generic.List[string]
$failures = New-Object System.Collections.Generic.List[string]

function Write-Fixture([string]$Path, [string]$Content) {
    $dir = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    [System.IO.File]::WriteAllText($Path, $Content, [System.Text.UTF8Encoding]::new($false))
}

function Invoke-Gate([string]$SkillDir = $skillRoot, [switch]$NoSkipFw) {
    $args = @('-NoProfile','-ExecutionPolicy','Bypass','-File',$gate,'-AppFolder',$appRoot,'-SkillFolder',$SkillDir)
    if (-not $NoSkipFw) { $args += '-SkipFrameworkCheck' }
    $out = & $shell @args 2>&1
    return @{ ExitCode = $LASTEXITCODE; Output = ($out | Out-String) }
}

function Assert-Gate([string]$Name, [string]$PageSource, [int]$ExpectedExit, [string]$ExpectedText = '') {
    Write-Fixture (Join-Path $appRoot 'pgHome.bas') $PageSource
    $res = Invoke-Gate
    $tests.Add($Name)
    if ($res.ExitCode -ne $ExpectedExit) {
        $failures.Add("${Name}: expected exit $ExpectedExit, got $($res.ExitCode).`n$($res.Output)")
        return
    }
    if ($ExpectedText -and $res.Output -notmatch [regex]::Escape($ExpectedText)) {
        $failures.Add("${Name}: expected output to contain '$ExpectedText'.`n$($res.Output)")
    }
}

try {
    New-Item -ItemType Directory -Path $appRoot -Force | Out-Null
    Write-Fixture (Join-Path $appRoot 'Files\env.json') '{"version":"1.00","api-key":"demo","api-url":"http://localhost"}'
    Write-Fixture (Join-Path $appRoot 'assets\env.json') '{"version":"1.00","api-key":"demo","api-url":"http://localhost"}'
    Write-Fixture (Join-Path $appRoot 'testapp.b4j') @'
B4J=true
NumberOfModules=1
NumberOfFiles=1
File1=env.json
FileGroup1=Default Group
Module1=pgHome
@EndOfDesignText@
Sub Process_Globals
    Public AppName As String = "testapp"
    Public AppTitle As String = "Test App"
    Public Publish As String = "C:\laragon\www"
    Public Version As String = "1.00"
End Sub
'@

    # Test 1: Real repository corpus parses & passes a clean app
    Write-Fixture (Join-Path $appRoot 'pgHome.bas') @'
B4J=true
Sub Process_Globals
    Private app As SDUI5App 'ignore
    Public btnSave As SDUI5Button 'ignore
    Dim avatarUser As SDUI5Avatar 'ignore
End Sub

Sub Show
    app = pgIndex.App
    BANano.Await(app.ClearPageView)
    btnSave.Initialize(Me, "btnSave", "btnSave")
    btnSave.ParentID = "col1"
    btnSave.Ghost = True
    BANano.Await(btnSave.AddComponent)
    avatarUser.Initialize(Me, "avatarUser", "avatarUser")
    avatarUser.Mask = "circle"
    avatarUser.Placeholder = "JD"
    BANano.Await(avatarUser.AddComponent)
    pgIndex.UpdateTitle("Home")
End Sub

Private Sub btnSave_Click(e As BANanoEvent)
End Sub
'@
    $repoRes = Invoke-Gate (Join-Path $root 'skills\sithasodaisy5')
    $tests.Add('real 163-module corpus accepts valid SDUI5Button and SDUI5Avatar usage')
    if ($repoRes.ExitCode -ne 0 -or $repoRes.Output -notmatch 'RESULT: PASS') {
        $failures.Add("real corpus test failed:`n$($repoRes.Output)")
    }

    # Build minimal synthetic skill corpus for negative tests
    Write-Fixture (Join-Path $skillRoot 'components\SDUI5App.md') '# SDUI5App'
    Write-Fixture (Join-Path $skillRoot 'components\SDUI5Button.md') '# SDUI5Button'
    Write-Fixture (Join-Path $skillRoot 'components\SDUI5Avatar.md') '# SDUI5Avatar'
    Write-Fixture (Join-Path $skillRoot 'references\component-api.json') (@{
        generated = 'fixture'
        components = @{
            SDUI5App = @(@{ signature = 'ClearPageView' })
            SDUI5Button = @(
                @{ signature = 'Initialize(Callback As Object, Name As String, EventName As String)' }
                @{ signature = 'AddComponent' }
                @{ signature = 'setGhost(Value As Boolean)' }
                @{ signature = 'SetText(Text As String)' }
            )
            SDUI5Avatar = @(
                @{ signature = 'Initialize(Callback As Object, Name As String, EventName As String)' }
                @{ signature = 'AddComponent' }
                @{ signature = 'setMask(Value As String)' }
                @{ signature = 'setPlaceholder(Value As String)' }
            )
        }
    } | ConvertTo-Json -Depth 10)
    Write-Fixture (Join-Path $skillRoot 'references\component-events.json') (@{
        generated = 'fixture'
        components = @{
            SDUI5App = @()
            SDUI5Button = @(@{ signature = 'Click(e As BANanoEvent)' })
            SDUI5Avatar = @()
        }
    } | ConvertTo-Json -Depth 10)
    Write-Fixture (Join-Path $skillRoot 'references\component-properties.json') (@{
        generated = 'fixture'
        components = @{
            SDUI5App = @{ designer = @(); fields = @(); types = @() }
            SDUI5Button = @{ designer = @(@{ key = 'ParentID' }, @{ key = 'Ghost' }); fields = @(); types = @() }
            SDUI5Avatar = @{ designer = @(@{ key = 'Mask' }, @{ key = 'Placeholder' }); fields = @(); types = @() }
        }
    } | ConvertTo-Json -Depth 10)

    $clean = @'
B4J=true
Sub Process_Globals
    Private app As SDUI5App 'ignore
    Public btnSave As SDUI5Button 'ignore
    Dim avatarUser As SDUI5Avatar 'ignore
End Sub

Sub Show
    app = pgIndex.App
    BANano.Await(app.ClearPageView)
    btnSave.Initialize(Me, "btnSave", "btnSave")
    btnSave.ParentID = "col1"
    btnSave.Ghost = True
    btnSave.SetText("Save")
    BANano.Await(btnSave.AddComponent)
    avatarUser.Initialize(Me, "avatarUser", "avatarUser")
    avatarUser.Mask = "circle"
    avatarUser.Placeholder = "JD"
    BANano.Await(avatarUser.AddComponent)
    pgIndex.UpdateTitle("Home")
End Sub

Private Sub btnSave_Click(e As BANanoEvent)
End Sub
'@

    Assert-Gate 'clean fixture passes' $clean 0 'RESULT: PASS'
    Assert-Gate 'unknown SDUI5 class fails' ($clean.Replace('Dim avatarUser As SDUI5Avatar', 'Dim avatarUser As SDUI5Bogus')) 1 'SDUI5Bogus'
    Assert-Gate 'invented property Style fails' ($clean.Replace('btnSave.Ghost = True', 'btnSave.Style = "ghost"')) 1 "'Style'"
    Assert-Gate 'invented property Rounded on Avatar fails' ($clean.Replace('avatarUser.Mask = "circle"', 'avatarUser.Rounded = "full"')) 1 "'Rounded'"
    Assert-Gate 'invented method fails' ($clean.Replace('btnSave.SetText("Save")', 'btnSave.FlyToMoon("now")')) 1 'is not a public method'
    Assert-Gate 'wrong method argument count fails' ($clean.Replace('btnSave.SetText("Save")', 'btnSave.SetText("Save", "extra")')) 1 'expects 1 argument(s), got 2'
    Assert-Gate 'unknown event fails' ($clean.Replace('Sub btnSave_Click(e As BANanoEvent)', 'Sub btnSave_Imaginary(e As BANanoEvent)')) 1 'is not declared'
    Assert-Gate 'wrong event argument count fails' ($clean.Replace('Sub btnSave_Click(e As BANanoEvent)', 'Sub btnSave_Click()')) 1 'declares 1 argument(s), handler has 0'

    Write-Output "verify-conformance tests: $($tests.Count) case(s), $($failures.Count) failure(s)"
    foreach ($f in $failures) { Write-Output "FAIL: $f" }
    if ($failures.Count -gt 0) { exit 1 }
} finally {
    if (Test-Path -LiteralPath $tempRoot) { Remove-Item -LiteralPath $tempRoot -Recurse -Force }
}
