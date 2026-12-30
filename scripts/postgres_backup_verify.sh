#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="${BACKUP_DIR:-./backups}"
PGHOST="${PGHOST:-localhost}"
PGPORT="${PGPORT:-5432}"
PGDATABASE="${PGDATABASE:-observability_db}"
PGUSER="${PGUSER:-admin_obs}"
RETENTION_DAYS="${RETENTION_DAYS:-14}"

TIMESTAMP="$(date -u +"%Y%m%d_%H%M%S")"
mkdir -p "${BACKUP_DIR}"
OUT_FILE="${BACKUP_DIR}/${PGDATABASE}_${TIMESTAMP}.sql.gz"
SHA_FILE="${OUT_FILE}.sha256"

echo "[BACKUP] Dumping ${PGDATABASE} from ${PGHOST}:${PGPORT}..."
pg_dump -h "${PGHOST}" -p "${PGPORT}" -U "${PGUSER}" "${PGDATABASE}" | gzip -9 > "${OUT_FILE}"

echo "[VERIFY] Generating SHA-256 checksum..."
sha256sum "${OUT_FILE}" > "${SHA_FILE}"
sha256sum -c "${SHA_FILE}"

echo "[VERIFY] Testing gzip archive integrity..."
gzip -t "${OUT_FILE}"

echo "[CLEANUP] Removing backups older than ${RETENTION_DAYS} days..."
find "${BACKUP_DIR}" -type f -name "*.sql.gz*" -mtime +"${RETENTION_DAYS}" -delete

echo "[OK] Verified backup ready: ${OUT_FILE}"
