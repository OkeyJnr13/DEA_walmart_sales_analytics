from src.snowflake_client import run_query

df = run_query("""
    select count(*) as current_rows
    from walmart_fact_table
    where vrsn_end_date is null
""")
print(df)