#!/usr/bin/env bash
# Export source D1 databases + a pre-migration snapshot of neocortex (levantar-db).
# Does NOT import or modify any remote database.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DUMPS="${ROOT}/infra/scripts/dumps"
mkdir -p "${DUMPS}"

cd "${ROOT}"

echo "==> Exporting Scout (levantar-scout-db) → dumps/scout.sql"
npx wrangler d1 export levantar-scout-db --remote --output="${DUMPS}/scout.sql"

echo "==> Exporting Atlas (levantar-atlas-db) → dumps/atlas.sql"
npx wrangler d1 export levantar-atlas-db --remote --output="${DUMPS}/atlas.sql"

echo "==> Exporting Sales Agent voice (forgenship) → dumps/voice.sql"
# NOTE: database_name is `forgenship`, NOT `forgenship-db` (CMS — unrelated).
npx wrangler d1 export forgenship --remote --output="${DUMPS}/voice.sql"

echo "==> Snapshotting neocortex before migration (levantar-db) → dumps/neocortex-before.sql"
npx wrangler d1 export levantar-db --remote --output="${DUMPS}/neocortex-before.sql"

echo "==> Done. Dump sizes:"
ls -lh "${DUMPS}"/*.sql 2>/dev/null || true
