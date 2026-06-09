param(
    [Parameter(Mandatory=$true)]
    [string]$ProblemId,

    [Parameter(Mandatory=$true)]
    [string]$RepoPath
)

if (-not (Test-Path $RepoPath)) {
    Write-Error "仓库路径不存在: $RepoPath"
    exit 1
}

$files = Get-ChildItem -Path $RepoPath -Recurse -Filter "$ProblemId.cpp" -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName

if (-not $files) {
    Write-Output ""
    exit 0
}

# 优先取非 _ans、非 _1 后缀的文件（最原始的学生提交）
$primary = $files | Where-Object { $_ -notmatch '[_]ans\d*\.cpp$' -and $_ -notmatch '[_]\d+\.cpp$' } | Select-Object -First 1

if ($primary) {
    Write-Output $primary
} else {
    Write-Output ($files | Select-Object -First 1)
}
