#!/usr/bin/env bash
set -euo pipefail

psql -v ON_ERROR_STOP=1 \
    --username "${POSTGRES_USER:-postgres}" \
    --dbname "${POSTGRES_DB:-${POSTGRES_USER:-postgres}}" <<-'EOSQL'
    -- There is currently nothing to initialize
EOSQL
