<#
.SYNOPSIS
  Cài đặt hoặc cập nhật cục bộ skill asymmetric-tutor vào một thư mục môn học (KHÔNG cài global).
.EXAMPLE
  # Cài cho Antigravity ngay tại thư mục môn học hiện tại:
  .\install.ps1

  # Cài sang thư mục môn học khác cho cả Antigravity và Claude Code:
  .\install.ps1 -TargetDir "D:\python-study" -Agent all

  # Cài trực tiếp từ GitHub (Windows PowerShell):
  irm https://raw.githubusercontent.com/Phucsbinz/asymmetric-tutor/main/install.ps1 | iex
#>
param(
    [string]$TargetDir = (Get-Location).Path,
    [ValidateSet("antigravity", "claude", "cursor", "all")]
    [string]$Agent = "antigravity",
    [string]$RepoUrl = "https://github.com/Phucsbinz/asymmetric-tutor.git"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Không tìm thấy git. Hãy cài Git trước khi chạy script này."
    exit 1
}

if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}
$resolvedTarget = (Resolve-Path $TargetDir).Path

$agentSubpaths = @{
    "antigravity" = ".agents\skills\asymmetric-tutor"
    "claude"      = ".claude\skills\asymmetric-tutor"
    "cursor"      = ".cursor\skills\asymmetric-tutor"
}

$selectedAgents = if ($Agent -eq "all") { @("antigravity", "claude", "cursor") } else { @($Agent) }

foreach ($a in $selectedAgents) {
    $dest = Join-Path $resolvedTarget $agentSubpaths[$a]
    $parentDir = Split-Path -Path $dest -Parent

    if (-not (Test-Path $parentDir)) {
        New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }

    if (Test-Path (Join-Path $dest ".git")) {
        Write-Host "[$a] Đang đồng bộ bản mới nhất tại: $dest"
        git -C $dest pull --ff-only
        if ($LASTEXITCODE -ne 0) {
            Write-Error "[$a] git pull thất bại tại $dest. Kiểm tra thay đổi cục bộ trong thư mục skill."
            exit 1
        }
    }
    elseif (Test-Path $dest) {
        Write-Error "[$a] Thư mục đã tồn tại nhưng không phải repo Git: $dest. Hãy xóa hoặc đổi tên rồi chạy lại."
        exit 1
    }
    else {
        Write-Host "[$a] Đang tải skill cục bộ vào: $dest"
        git clone $RepoUrl $dest
        if ($LASTEXITCODE -ne 0) {
            Write-Error "[$a] git clone thất bại từ $RepoUrl."
            exit 1
        }
    }

    $skillMd = Join-Path $dest "SKILL.md"
    if (-not (Test-Path $skillMd)) {
        Write-Error "[$a] Không tìm thấy SKILL.md sau khi cài tại $dest."
        exit 1
    }
    Write-Host "[$a] Sẵn sàng! Skill cục bộ: $dest"
}

Write-Host ""
Write-Host "Hoàn tất cài cục bộ trong: $resolvedTarget"
Write-Host "Tiến độ & sổ tay môn này sẽ tự lưu cục bộ tại: $resolvedTarget\LEARNING_STATE.md và LEARNING_NOTES.md"
