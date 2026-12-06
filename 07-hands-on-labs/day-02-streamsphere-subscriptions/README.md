# Day 02 — Lakehouse, Delta Lake, Spark SQL & PySpark

**Repository:** [Microsoft Fabric Mastery](https://github.com/Chalkduggo/microsoft-fabric-mastery)  
**Track:** DP-600 foundations; DP-700 engineering foundations  
**Dataset:** Fictional StreamSphere subscription data (reused from Day 1)

## Business problem

StreamSphere's Revenue Analytics team needs a **reusable plan-level subscription summary** for analysis. The summary must be computed with Apache Spark, persisted as a Delta table in a Fabric Lakehouse, and queried from the Lakehouse SQL analytics endpoint.

**Business question:** Can we build a reliable summary from the raw subscription table in Spark, store it as a Delta table, and read the same results through T-SQL?

## Architecture

```mermaid
flowchart TD
  A[StreamSphere subscription CSV] --> B[OneLake / Fabric Lakehouse]
  B --> C[Delta source table: streamsphere_subscriptions]
  C --> D[Apache Spark: Spark SQL / PySpark]
  D --> E[Delta summary table: streamsphere_plan_summary]
  E --> F[Lakehouse SQL analytics endpoint: T-SQL read]
```

**Key terms**
- **OneLake:** Unified data lake storage for Fabric.
- **Lakehouse:** Fabric experience for managing files and Delta tables.
- **Delta Lake:** Table format that uses data files plus a transaction log.
- **Apache Spark:** Processing engine used by Spark SQL and PySpark.
- **SQL analytics endpoint:** T-SQL experience for querying the Lakehouse Delta tables; does not write to the underlying Delta data.

## Environment

| Component | Name |
|---|---|
| Workspace | `fabric-mastery-lab` |
| Lakehouse | `streamsphere_lakehouse` |
| Source Delta table | `streamsphere_subscriptions` |
| Output Delta table | `streamsphere_plan_summary` |
| Notebook | `day_02_streamsphere_spark` |

## Reproduce the lab

1. Open the Fabric workspace and attach `streamsphere_lakehouse` as the **default Lakehouse** to a notebook.
2. Confirm the source Delta table is visible under **Tables**.
3. Run `spark_sql_queries.sql` in Spark SQL notebook cells (use `%%sql` at the beginning of a Python-default notebook cell, if required). Run the statements in order.
4. Run the independent PySpark read-and-aggregate exercise in `pyspark_analysis.py` using a Python notebook cell.
5. Refresh the Lakehouse Tables list and confirm `streamsphere_plan_summary` was created.
6. Run `endpoint_validation.sql` in the **SQL analytics endpoint** (T-SQL, **not** the Spark notebook).
7. Compare the actual outputs with the expected metrics below and save proof under `screenshots/`.

**Safety:** `CREATE OR REPLACE TABLE` overwrites the *summary* table each time. It does not overwrite the Day 1 source. Avoid running against production data.

## Expected validation (from Day 1 sample)

| Plan | Total subscriptions | Active subscriptions | Estimated MRR (INR) |
|---|---:|---:|---:|
| Premium | 10 | 9 | 5,841 |
| Standard | 10 | 9 | 3,591 |
| Basic | 10 | 8 | 1,592 |
| **Total** | **30** | **26** | **11,024** |

These are **expected** values based on the 30-record Day 1 synthetic dataset. Confirm against your own Fabric execution before describing them as observed results.

## Business findings (if validated)

- Premium and Standard each have nine active subscriptions, but Premium has higher estimated MRR due to its higher price.
- Premium accounts for about 53% of estimated MRR (5,841 / 11,024).
- Four of the 30 subscriptions are cancelled; the active share is about 86.7%.
- The results demonstrate that the same Delta table can be processed with Spark and read using the T-SQL endpoint.

**MRR caveat:** Estimated MRR uses listed price for active subscriptions. It excludes discounts, taxes, proration, refunds, and billing events. It is not recognized revenue.

## Evidence

Place your own images in `screenshots/`:

1. `01-notebook-spark-sql.png` — executed grouped query and result.
2. `02-lakehouse-summary-table.png` — summary Delta table in Lakehouse explorer.
3. `03-pyspark-results.png` — executed PySpark DataFrame aggregation.
4. `04-sql-endpoint-validation.png` — T-SQL result for the summary table.

Remove or redact account identifiers, access tokens, tenant details and personal information before publishing.

## Skills practiced

Spark notebook, Spark SQL (`%%sql`), PySpark DataFrames, `groupBy`/aggregations, conditional counts, Delta CTAS, and read-only T-SQL validation.

## Further reading

- [Microsoft Fabric documentation](https://learn.microsoft.com/en-us/fabric/)
- [Official Microsoft Fabric hands-on labs](https://microsoftlearning.github.io/mslearn-fabric/)
- [DP-600 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/dp-600)
- [DP-700 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/dp-700)

## Learning reflection

See [learning-reflection.md](learning-reflection.md) for the technical learning record and interview questions.
