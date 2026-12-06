-- Day 02: Run in a Microsoft Fabric Apache Spark notebook as Spark SQL.
-- In a Python-default notebook cell, add %%sql as the first line of the cell.
-- Source: Delta table streamsphere_subscriptions in the default Lakehouse.

-- 1. Inspect subscription counts by plan and status
SELECT
  plan_name,
  status,
  COUNT(*) AS subscriptions
FROM streamsphere_subscriptions
GROUP BY plan_name, status
ORDER BY plan_name, status;

-- 2. Create a reusable Delta summary (overwrites this summary on rerun)
CREATE OR REPLACE TABLE streamsphere_plan_summary
USING DELTA
AS
SELECT
  plan_name,
  COUNT(*) AS total_subscriptions,
  SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) AS active_subscriptions,
  SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_subscriptions,
  SUM(CASE WHEN status = 'Active' THEN monthly_price_inr ELSE 0 END) AS estimated_mrr_inr
FROM streamsphere_subscriptions
GROUP BY plan_name;

-- 3. Check the summary
SELECT *
FROM streamsphere_plan_summary
ORDER BY estimated_mrr_inr DESC;

-- 4. Optional: verify overall metrics
SELECT
  SUM(total_subscriptions) AS total_subscriptions,
  SUM(active_subscriptions) AS active_subscriptions,
  SUM(cancelled_subscriptions) AS cancelled_subscriptions,
  SUM(estimated_mrr_inr) AS estimated_mrr_inr
FROM streamsphere_plan_summary;
