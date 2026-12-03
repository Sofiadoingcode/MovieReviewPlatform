#!/usr/bin/env bash
set -Eeuo pipefail
mkdir -p dumps/mongo
docker exec moviereview_mongo mongodump --db moviereview --archive > dumps/mongo/moviereview.archive
