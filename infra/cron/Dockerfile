# Scheduler-only PostgreSQL: runs pg_cron, which calls the managed database over dblink.
FROM postgres:18

RUN apt-get update \
    && apt-get install -y --no-install-recommends postgresql-18-cron \
    && rm -rf /var/lib/apt/lists/*

COPY init-cron.sh /docker-entrypoint-initdb.d/01-init-cron.sh

CMD ["postgres", "-c", "shared_preload_libraries=pg_cron", "-c", "cron.database_name=postgres"]
