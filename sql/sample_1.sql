CREATE OR REPLACE TEMP TABLE work_summary AS
SELECT
    customer_id,
    SUM(amount) AS total_sales
FROM
    sales.transactions
GROUP BY
    customer_id;