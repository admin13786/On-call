.PHONY: install dev run up down mcp-cls mcp-monitor

install:
	python -m pip install -e .

up:
	docker compose -f vector-database.yml up -d

down:
	docker compose -f vector-database.yml down

mcp-cls:
	python mcp_servers/cls_server.py

mcp-monitor:
	python mcp_servers/monitor_server.py

dev:
	python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 9900

run:
	python -m uvicorn app.main:app --host 0.0.0.0 --port 9900
