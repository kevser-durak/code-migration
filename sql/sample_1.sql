CREATE OR REPLACE TEMP TABLE work_summary AS
SELECT
    customer_id,
    SUM(amount) AS total_sales
FROM
    default_dataset.transactions
GROUP BY
    customer_id;