#!/usr/bin/env sh
set -eu

mkdir -p /app/backend/logs /app/backend/uploads

python mcp_servers/cls_server.py > /app/backend/logs/mcp_cls.log 2>&1 &
python mcp_servers/monitor_server.py > /app/backend/logs/mcp_monitor.log 2>&1 &

exec uvicorn app.main:app --host "${APP_HOST:-0.0.0.0}" --port "${APP_PORT:-9900}"
