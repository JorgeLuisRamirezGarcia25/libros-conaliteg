Backlog (MVP) — Libros Conaliteg

Sprint 1 — Catálogo consultable + ingestor histórico

- Infra y setup (docker-compose): Postgres, MinIO, scripts de inicio.
- Esquema DB y migraciones (Flyway/Liquibase): `books`, `formats`, `ingest_job`, `download_log`.
- API de consulta: `GET /api/v1/books`, `GET /api/v1/books/{id}` + OpenAPI.
- Crawler/ingest básico: job histórico que persiste metadatos.
- UI mínima (React): búsqueda y ficha de libro.
- CI básico: build/tests/docker image.

Sprint 2 — Descargas autorizadas, scheduler, admin

- Descarga autorizada: `POST /api/v1/books/{id}/download`, presigned URL / proxy, registro.
- Scheduler incremental: cron jobs, ETag/Last-Modified.
- Admin UI: jobs, logs, reintentos.
- Previsualizador PDF (PDF.js) y CORS seguro.
- Tests de integración y deploy a staging.

Ver `backlog.csv` para la versión importable a GitHub Issues/Jira.
