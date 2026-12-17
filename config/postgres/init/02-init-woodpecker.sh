#!/usr/bin/env bash

set -euo pipefail

# Initialize the woodpecker instance database
psql -v ON_ERROR_STOP=1 \
    --username "${POSTGRES_USER:-postgres}" \
    --dbname "${POSTGRES_DB:-${POSTGRES_USER:-postgres}}" \
    -v db_user="${WOODPECKER_DB_USER:-woodpecker}" \
    -v db_name="${WOODPECKER_DB_NAME:-woodpecker}" \
    -v db_pass="${WOODPECKER_DB_PASSWORD:?WOODPECKER_DB_PASSWORD is required}" <<-'EOSQL'
    -- Insert Woodpecker base database
    CREATE USER :"db_user" WITH PASSWORD :'db_pass';
    CREATE DATABASE :"db_name" OWNER :"db_user";
    GRANT ALL PRIVILEGES ON DATABASE :"db_name" TO :"db_user";
EOSQL
