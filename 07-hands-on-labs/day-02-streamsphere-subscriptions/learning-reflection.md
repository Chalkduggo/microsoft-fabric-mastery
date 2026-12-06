# Day 02 — Learning Reflection

> Fill in the sections marked **YOUR NOTES** after comparing them with your actual notebook results.

## What I implemented

- Created/opened a Fabric Spark notebook attached to the StreamSphere Lakehouse.
- Queried the Day 1 Delta source with Spark SQL.
- Created a plan-level Delta summary table using `CREATE OR REPLACE TABLE ... USING DELTA AS SELECT`.
- Queried the underlying source with PySpark DataFrame operations.
- Queried the persisted summary from the Lakehouse SQL analytics endpoint using T-SQL.

## Core concepts in my own words

**OneLake:** YOUR NOTES  
**Lakehouse:** YOUR NOTES  
**Delta Lake:** YOUR NOTES  
**Spark SQL vs SQL analytics endpoint:** YOUR NOTES  
**PySpark DataFrame:** YOUR NOTES

## What I observed

- Source table record count: YOUR RESULT
- Delta summary table record count: YOUR RESULT
- Total active subscriptions: YOUR RESULT
- Estimated MRR (INR): YOUR RESULT
- Did Spark SQL and the T-SQL endpoint agree? YOUR RESULT

## Troubleshooting log

| Symptom / question | Why it happened | Fix / lesson |
|---|---|---|
| YOUR NOTES | YOUR NOTES | YOUR NOTES |

If nothing failed, write "No execution errors observed" and record one design choice you learned.

## Interview / certification review

1. Is a Lakehouse the same thing as OneLake? Explain the difference.
2. What makes a Delta table different from a plain CSV or Parquet file?
3. Why can a Spark notebook create a Delta summary table while a Lakehouse SQL analytics endpoint cannot insert into that underlying Delta table?
4. Is Spark SQL the same as T-SQL? What is similar and what is different?
5. What does `spark.table()` return, and why might you use `groupBy().agg()`?
6. Why should analytical outputs be validated through a second query engine?

## Next steps

- Investigate Delta transaction logs, ACID guarantees, and table versioning.
- Compare Lakehouse versus Warehouse for analytical workloads.
- Learn the difference between managed tables and shortcuts/external data references.
