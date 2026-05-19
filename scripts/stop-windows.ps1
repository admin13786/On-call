$ErrorActionPreference = "Continue"

$Root = Split-Path -Parent $PSScriptRoot
$Backend = Join-Path $Root "backend"

Write-Host "Stopping FastAPI and MCP processes..."
Get-CimInstance Win32_Process |
    Where-Object {
        $_.CommandLine -match "uvicorn app\.main:app" -or
        $_.CommandLine -match "mcp_servers\\cls_server\.py" -or
        $_.CommandLine -match "mcp_servers\\monitor_server\.py"
    } |
    ForEach-Object {
        Write-Host "Stopping PID $($_.ProcessId): $($_.Name)"
        Stop-Process -Id $_.ProcessId -Force
    }

if (Test-Path $Backend) {
    Push-Location $Backend
    Write-Host "Stopping Milvus containers..."
    docker compose -f vector-database.yml down
    Pop-Location
}

Write-Host "Stopped."
