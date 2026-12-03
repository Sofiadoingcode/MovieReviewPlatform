#!/usr/bin/env bash
set -Eeuo pipefail
docker exec -i moviereview_db psql -U postgres -d moviereview -v ON_ERROR_STOP=1 < dumps/postgres/moviereview.sql
