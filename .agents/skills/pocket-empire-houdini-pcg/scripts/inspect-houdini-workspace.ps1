param(
    [string]$Workspace = "F:\Art\HoudiniTools"
)

$ErrorActionPreference = "Stop"

function Show-Directory {
    param(
        [string]$Label,
        [string]$Path
    )

    Write-Host ""
    Write-Host "${Label}:"
    Get-ChildItem -Force -LiteralPath $Path |
        Select-Object Mode,Length,LastWriteTime,Name |
        Format-Table -AutoSize |
        Out-String |
        Write-Host
}

Write-Host "Workspace: $Workspace"
if (-not (Test-Path -LiteralPath $Workspace)) {
    throw "Workspace path does not exist: $Workspace"
}

Write-Host ""
Write-Host "Git status:"
$previousPreference = $ErrorActionPreference
$ErrorActionPreference = "Continue"
$gitOutput = git -C $Workspace status --short --branch 2>&1
$gitExitCode = $LASTEXITCODE
$ErrorActionPreference = $previousPreference
if ($gitExitCode -ne 0) {
    Write-Host "Git status unavailable. The .git directory may be missing or invalid."
    $gitOutput | ForEach-Object { Write-Host $_ }
} else {
    $gitOutput | ForEach-Object { Write-Host $_ }
}

Show-Directory -Label "Top-level" -Path $Workspace

foreach ($child in @("hda", "tools", "unity", "exports")) {
    $path = Join-Path $Workspace $child
    if (Test-Path -LiteralPath $path) {
        Show-Directory -Label $child -Path $path
    }
}
