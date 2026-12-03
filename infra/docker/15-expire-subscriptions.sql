BEGIN;

CREATE OR REPLACE PROCEDURE moviereview.expire_subscriptions()
LANGUAGE plpgsql
SET search_path = moviereview, pg_temp
AS $$
BEGIN
    UPDATE moviereview.user_subscriptions
    SET status = 'EXPIRED'
    WHERE status = 'ACTIVE' AND expires_at <= CURRENT_TIMESTAMP;
END;
$$;

REVOKE ALL ON PROCEDURE moviereview.expire_subscriptions() FROM PUBLIC;

SELECT cron.schedule(
    'expire-subscriptions',
    '0 2 * * *',
    'CALL moviereview.expire_subscriptions()'
);

COMMIT;
