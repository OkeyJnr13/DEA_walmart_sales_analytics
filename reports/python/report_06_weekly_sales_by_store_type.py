from pathlib import Path

import plotly.express as px

from src.snowflake_client import run_query

HERE = Path(__file__).parent
sql = (HERE / "queries" / "report_06_weekly_sales_by_store_type.sql").read_text()

df = run_query(sql)
print(df)

fig = px.bar(
    df,
    x="store_type",
    y="avg_weekly_sales",
    text_auto=".2s",
    title="Average Weekly Sales by Store Type",
    labels={"store_type": "Store type", "avg_weekly_sales": "Avg weekly sales ($)"},
)

out_dir = HERE / "outputs"
out_dir.mkdir(exist_ok=True)
fig.write_html(out_dir / "report_06_weekly_sales_by_store_type.html")
fig.show()