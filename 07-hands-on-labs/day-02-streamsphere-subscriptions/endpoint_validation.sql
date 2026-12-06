-- Day 02: Run in the Lakehouse SQL analytics endpoint (T-SQL).
-- This endpoint queries Delta table data; it is not the Spark SQL runtime.
-- After creating a new Delta table in Spark, refresh and allow time for metadata sync.

SELECT
    plan_name,
    total_subscriptions,
    active_subscriptions,
    cancelled_subscriptions,
    estimated_mrr_inr
FROM dbo.streamsphere_plan_summary
ORDER BY estimated_mrr_inr DESC;

SELECT
    SUM(total_subscriptions) AS total_subscriptions,
    SUM(active_subscriptions) AS active_subscriptions,
    SUM(cancelled_subscriptions) AS cancelled_subscriptions,
    SUM(estimated_mrr_inr) AS estimated_mrr_inr
FROM dbo.streamsphere_plan_summary;
