$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Backend = Join-Path $Root "backend"
$Python = Join-Path $Backend ".venv\Scripts\python.exe"

function Start-ProcessHidden {
    param(
        [string]$Title,
        [string]$FilePath,
        [string[]]$ArgumentList,
        [string]$WorkingDirectory,
        [string]$LogFile
    )

    $stdout = Join-Path $WorkingDirectory $LogFile
    $stderr = Join-Path $WorkingDirectory ($LogFile -replace "\.log$", ".err.log")
    Start-Process -FilePath $FilePath `
        -ArgumentList $ArgumentList `
        -WorkingDirectory $WorkingDirectory `
        -RedirectStandardOutput $stdout `
        -RedirectStandardError $stderr `
        -WindowStyle Hidden
    Write-Host "Started $Title"
}

Set-Location $Backend

$UseUv = [bool](Get-Command uv -ErrorAction SilentlyContinue)
if ($UseUv) {
    Write-Host "Syncing Python environment with uv..."
    uv sync
} else {
    if (-not (Test-Path $Python)) {
        Write-Host "Creating Python virtual environment..."
        python -m venv .venv
    }
    Write-Host "Installing Python dependencies..."
    & $Python -m pip install --upgrade pip
    & $Python -m pip install -e .
}

Write-Host "Starting Milvus..."
$existingMilvus = docker ps -a --format "{{.Names}}" | Where-Object { $_ -in @("milvus-etcd", "milvus-minio", "milvus-standalone") }
if ($existingMilvus) {
    docker start milvus-etcd milvus-minio milvus-standalone | Out-Null
} else {
    docker compose -f vector-database.yml up -d
}

New-Item -ItemType Directory -Force -Path (Join-Path $Backend "logs") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $Backend "uploads") | Out-Null

Write-Host "Starting MCP servers and FastAPI..."
if ($UseUv) {
    Start-ProcessHidden "CLS MCP" "uv" @("run", "python", "mcp_servers\cls_server.py") $Backend "mcp_cls.log"
    Start-ProcessHidden "Monitor MCP" "uv" @("run", "python", "mcp_servers\monitor_server.py") $Backend "mcp_monitor.log"
    Start-ProcessHidden "FastAPI" "uv" @("run", "python", "-m", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "9900") $Backend "server.log"
} else {
    Start-ProcessHidden "CLS MCP" $Python @("mcp_servers\cls_server.py") $Backend "mcp_cls.log"
    Start-ProcessHidden "Monitor MCP" $Python @("mcp_servers\monitor_server.py") $Backend "mcp_monitor.log"
    Start-ProcessHidden "FastAPI" $Python @("-m", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "9900") $Backend "server.log"
}

Write-Host "Waiting for API..."
for ($i = 1; $i -le 45; $i++) {
    try {
        Invoke-WebRequest -Uri "http://localhost:9900/health" -UseBasicParsing -TimeoutSec 2 | Out-Null
        Write-Host "API is running: http://localhost:9900"
        Write-Host "Docs: http://localhost:9900/docs"
        exit 0
    } catch {
        Start-Sleep -Seconds 1
    }
}

Write-Host "API did not become healthy in time. Check backend\server.log and backend\logs\app_*.log"
exit 1
