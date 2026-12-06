#!/bin/sh
# Runs once, on the first start of an empty data directory.
# Schedules the nightly subscription expiry on the managed moviereview database.
set -eu

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres <<SQL
CREATE EXTENSION IF NOT EXISTS pg_cron;
CREATE EXTENSION IF NOT EXISTS dblink;

SELECT cron.schedule(
    'expire-subscriptions',
    '0 2 * * *',
    \$job\$SELECT dblink_exec(
        'host=postgres.railway.internal port=5432 dbname=railway user=moviereview_cron password=${CRON_DB_PASSWORD}',
        'CALL moviereview.expire_subscriptions()'
    )\$job\$
);
SQL
