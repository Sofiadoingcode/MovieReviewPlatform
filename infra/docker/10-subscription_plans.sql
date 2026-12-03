SET search_path TO moviereview;

INSERT INTO subscription_plans (
    name,
    price,
    duration_days
)
VALUES
    ('Free', 0.00, 30),
    ('Monthly', 9.99, 30),
    ('Yearly', 99.99, 365);
