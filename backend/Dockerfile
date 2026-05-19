ARG NODE_IMAGE=node:20-alpine
ARG BASE_IMAGE=python:3.12-slim

FROM ${NODE_IMAGE} AS frontend-build
WORKDIR /app/frontend
COPY frontend/package.json ./
COPY frontend/package-lock.json ./
RUN npm ci
COPY frontend/ ./ 
RUN npm run build

FROM ${BASE_IMAGE} AS backend-base

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app/backend

COPY backend/pyproject.toml ./
RUN pip install --upgrade pip \
    && pip install -e .

COPY backend/ ./
COPY --from=frontend-build /app/frontend/dist /app/frontend/dist

RUN chmod +x /app/backend/docker-entrypoint.sh

EXPOSE 9900

HEALTHCHECK --interval=30s --timeout=10s --start-period=90s --retries=5 \
    CMD python -c "import os, urllib.request; urllib.request.urlopen(f'http://127.0.0.1:{os.environ.get(\"APP_PORT\", \"9900\")}/health', timeout=5).read()" || exit 1

CMD ["/app/backend/docker-entrypoint.sh"]
