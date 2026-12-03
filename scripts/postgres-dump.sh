#!/usr/bin/env bash
set -Eeuo pipefail
mkdir -p dumps/postgres
docker exec moviereview_db pg_dump -U postgres -d moviereview --no-owner --no-privileges --clean --if-exists > dumps/postgres/moviereview.sql
