#!/usr/bin/env bash
set -Eeuo pipefail
volume=moviereviewplatform-local_neo4j_volume
mkdir -p dumps/neo4j
docker stop moviereview_neo4j >/dev/null
docker run --rm -v "$volume:/data" -v "$PWD/dumps/neo4j:/backup" neo4j:5 \
    neo4j-admin database dump neo4j --to-path=/backup --overwrite-destination=true
docker start moviereview_neo4j >/dev/null
