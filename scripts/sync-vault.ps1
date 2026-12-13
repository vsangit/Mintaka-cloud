# sync-vault.ps1 - Dong bo vault markdown tu may SAS_GROUP len repo Mintaka-cloud.
# Chay moi 10 phut bang Task Scheduler (xem scripts/README.md).
# Ghi chu: file nay chi dung ky tu ASCII de tranh loi ma hoa tren Windows PowerShell 5.1.

param(
    [string]$VaultPath    = "H:\Mintaka\vault",          # TODO: sua thanh duong dan vault that
    [string]$RepoPath     = "C:\MintakaCloud",           # clone local cua repo Mintaka-cloud
    [string[]]$ExcludeDirs = @("GiaDinh"),               # TODO: ten thu muc gia dinh, khong dong bo
    [string]$LogPath      = "C:\MintakaCloud\sync.log"
)

$ErrorActionPreference = "Stop"
function Write-Log($msg) { "$(Get-Date -Format s) $msg" | Add-Content -Path $LogPath -Encoding UTF8 }

try {
    Set-Location $RepoPath
    git pull --rebase --quiet

    # Neu cloud dang giu quyen ghi (may da tat trong luc mat dien), dung lai de anh xem hang doi.
    $lock = Get-Content lock.json -Raw | ConvertFrom-Json
    if ($lock.owner -eq "cloud") {
        Write-Log "Lock dang o cloud. Dung dong bo, can xem queue/pending.md truoc khi tiep tuc."
        exit 0
    }

    # 1. Chep markdown tu vault sang repo, bo qua thu muc gia dinh.
    $copied = @{}
    Get-ChildItem -Path $VaultPath -Recurse -Filter *.md | ForEach-Object {
        $rel = $_.FullName.Substring($VaultPath.Length).TrimStart('\')
        $skip = $false
        foreach ($d in $ExcludeDirs) { if ($rel.StartsWith("$d\")) { $skip = $true } }
        if ($skip) { return }
        $dest = Join-Path $RepoPath ("vault\" + $rel)
        New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
        Copy-Item $_.FullName $dest -Force
        $copied[$dest] = $true
    }

    # 2. Xoa trong repo cac file .md da bi xoa khoi vault (git van giu lich su, nen xoa mem).
    $repoVault = Join-Path $RepoPath "vault"
    if (Test-Path $repoVault) {
        Get-ChildItem -Path $repoVault -Recurse -Filter *.md | Where-Object { -not $copied[$_.FullName] } |
            Remove-Item -Force
    }

    # 3. Cap nhat lock la may dang hoat dong (cung la nhip tim cho cloud kiem tra).
    @{ owner = "machine"; updated_at = (Get-Date).ToUniversalTime().ToString("o") } |
        ConvertTo-Json | Set-Content lock.json -Encoding UTF8

    # 4. Commit va day neu co thay doi.
    git add -A
    if (git status --porcelain) {
        git commit -q -m "Dong bo vault $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        git push -q
    }
    Write-Log "Dong bo xong."
}
catch {
    Write-Log "LOI: $_"
    exit 1
}
