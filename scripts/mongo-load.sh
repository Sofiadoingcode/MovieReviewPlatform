#!/usr/bin/env bash
set -Eeuo pipefail
docker exec -i moviereview_mongo mongorestore --archive --drop < dumps/mongo/moviereview.archive
