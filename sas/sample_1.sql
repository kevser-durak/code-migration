CREATE OR REPLACE TABLE `summary_sas_translation.summary`
AS
SELECT
  `customer_id`,
  SUM(`amount`) AS `total_sales`
FROM
  `sales.transactions`
GROUP BY
  `customer_id`;