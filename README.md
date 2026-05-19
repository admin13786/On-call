# OnCall Agent

Python/FastAPI version of the SuperBizAgent OnCall assistant, organized as a runnable full-stack Docker project.

## Project Layout

```text
.
|-- backend/              # FastAPI app, MCP servers, vector DB config, Python dependency files
|   |-- app/              # API routes, services, agents, tools, models
|   |-- mcp_servers/      # Local CLS and Monitor MCP servers
|   |-- aiops-docs/       # Markdown knowledge base used for vector indexing
|   |-- Dockerfile
|   `-- docker-entrypoint.sh
|-- frontend/             # Vue 3 + Vite frontend
|   |-- src/
|   `-- dist/             # built by Docker during image build
|-- scripts/              # Optional Windows host-run scripts
|-- docker-compose.yml    # Docker runtime: backend + MCP + Milvus
`-- _archive/             # Original extracted multi-language sources and scraped files
```

## Frontend

The frontend is Vue 3 + Vite. The backend image builds it and serves the compiled assets from
`frontend/dist`.

## Run With Docker

```powershell
docker compose -p oncall-agent up -d --build
```

Then open:

- Web UI: http://localhost:9900
- API docs: http://localhost:9900/docs
- Health check: http://localhost:9900/health

Stop services:

```powershell
docker compose -p oncall-agent down
```

The backend container starts:

- FastAPI on port `9900`
- CLS MCP server on container port `8003`
- Monitor MCP server on container port `8004`

Milvus runs as separate containers in the same compose network.

## Environment

Runtime config is loaded from `backend/.env` and compose environment overrides.

For real chat, embedding, and upload indexing calls, replace the placeholder:

```text
DASHSCOPE_API_KEY=your-api-key-here
```

with a valid DashScope key. Without a real key, the app still starts and health checks pass, but model and embedding calls fail when used.

## Notes

`docker-compose.yml` is set up for isolated deployment:

```powershell
docker compose -p oncall-agent up -d --build
```

`BACKEND_HOST_PORT` can be changed in `.env.docker.example` or the shell environment if `9900`
is already used on the host.
