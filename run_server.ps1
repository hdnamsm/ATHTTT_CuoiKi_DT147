[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Dt147Server = Join-Path $ScriptDir "dt147\run_server.ps1"

if (Test-Path $Dt147Server) {
    & $Dt147Server
} else {
    Write-Host "[LỖI] Không tìm thấy thư mục dt147!" -ForegroundColor Red
}
