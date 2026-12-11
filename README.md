# Walmart Sales Analytics

End-to-end ELT pipeline: AWS S3 → Snowflake → dbt → Python reports,
using a medallion architecture (Bronze / Silver / Gold).

# Notes
The department and fact files agree on every store/date holiday flag. 
You can take is_holiday from either one for date_dim without losing information.

## Stack
- AWS S3 (landing zone)
- Snowflake (warehouse)
- dbt Cloud (transformations, SCD1 + SCD2)
- Python (plotly / seaborn) for reporting

## Status
- [x] Repo setup
- [x] S3 + Snowflake Bronze load
- [ ] Silver models
- [ ] Gold dims (SCD1) + fact (SCD2)
- [ ] Reports