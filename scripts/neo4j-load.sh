#!/usr/bin/env bash
set -Eeuo pipefail
volume=moviereviewplatform-local_neo4j_volume
docker stop moviereview_neo4j >/dev/null
docker run --rm -v "$volume:/data" -v "$PWD/dumps/neo4j:/backup" neo4j:5 \
    neo4j-admin database load neo4j --from-path=/backup --overwrite-destination=true
docker start moviereview_neo4j >/dev/null
