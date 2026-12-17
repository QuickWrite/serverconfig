#!/usr/bin/env bash

set -euo pipefail

# Initialize the forgejo instance database
psql -v ON_ERROR_STOP=1 \
    --username "${POSTGRES_USER:-postgres}" \
    --dbname "${POSTGRES_DB:-${POSTGRES_USER:-postgres}}" \
    -v db_user="${FORGEJO_DB_USER:-forgejo}" \
    -v db_name="${FORGEJO_DB_NAME:-forgejo}" \
    -v db_pass="${FORGEJO_DB_PASSWORD:?FORGEJO_DB_PASSWORD is required}" <<-'EOSQL'
    -- Insert forgejo base database
    CREATE USER :"db_user" WITH PASSWORD :'db_pass';
    CREATE DATABASE :"db_name" OWNER :"db_user";
    GRANT ALL PRIVILEGES ON DATABASE :"db_name" TO :"db_user";
EOSQL
