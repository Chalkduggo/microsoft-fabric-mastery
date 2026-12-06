"""Day 02: Run in a Fabric PySpark notebook with the Lakehouse attached.

This script reads the existing source table and displays a plan-level
aggregate without modifying the underlying records.
"""
from pyspark.sql import functions as F

subscriptions_df = spark.table("streamsphere_subscriptions")

display(subscriptions_df.limit(10))

summary_df = (
    subscriptions_df
    .groupBy("plan_name")
    .agg(
        F.count("*").alias("total_subscriptions"),
        F.sum(F.when(F.col("status") == "Active", 1).otherwise(0))
         .alias("active_subscriptions"),
        F.sum(F.when(F.col("status") == "Cancelled", 1).otherwise(0))
         .alias("cancelled_subscriptions"),
        F.sum(F.when(F.col("status") == "Active", F.col("monthly_price_inr"))
              .otherwise(0)).alias("estimated_mrr_inr"),
    )
    .orderBy(F.desc("estimated_mrr_inr"))
)

display(summary_df)
