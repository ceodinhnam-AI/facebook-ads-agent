param([string]$Destination = (Join-Path ([Environment]::GetFolderPath('UserProfile')) '.codex/skills'))
$ErrorActionPreference = 'Stop'

$source = Join-Path (Split-Path -Parent $PSScriptRoot) 'skills'
if (!(Test-Path -LiteralPath $source -PathType Container)) { throw 'Không tìm thấy thư mục skills.' }
[void][IO.Directory]::CreateDirectory($Destination)
foreach ($skill in Get-ChildItem -LiteralPath $source -Directory) {
    $target = Join-Path $Destination $skill.Name
    if (Test-Path -LiteralPath $target) {
        Write-Output "Giữ bản hiện có: $target"
        continue
    }
    Copy-Item -LiteralPath $skill.FullName -Destination $target -Recurse
    Write-Output "Đã cài: $target"
}
