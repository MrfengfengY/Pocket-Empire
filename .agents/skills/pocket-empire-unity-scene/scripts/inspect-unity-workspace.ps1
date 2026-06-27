param(
    [string]$Project = "F:\unity\2.5D_Scene"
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

Write-Host "Unity project: $Project"
if (-not (Test-Path -LiteralPath $Project)) {
    throw "Unity project path does not exist: $Project"
}

Write-Host ""
Write-Host "Git status:"
$gitOutput = git -C $Project status --short --branch 2>&1
$gitOutput | ForEach-Object { Write-Host $_ }

Write-Host ""
Write-Host "Unity version:"
Get-Content -Raw -LiteralPath (Join-Path $Project "ProjectSettings\ProjectVersion.txt") | Write-Host

Show-Directory -Label "Assets" -Path (Join-Path $Project "Assets")
Show-Directory -Label "Scripts" -Path (Join-Path $Project "Assets\Scripts")
Show-Directory -Label "Tools" -Path (Join-Path $Project "Tools")
