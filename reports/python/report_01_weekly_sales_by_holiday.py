
from pathlib import Path

import plotly.express as px

from src.snowflake_client import run_query

HERE = Path(__file__).parent
sql = (HERE / "queries" / "report_01_weekly_sales_by_holiday.sql").read_text()

df = run_query(sql)
df["holiday_label"] = df["is_holiday"].map({"Y": "Holiday week", "N": "Regular week"})
print(df)

fig = px.bar(
    df,
    x="holiday_label",
    y="avg_weekly_sales",
    text_auto=".2s",
    hover_data=["week_count", "total_sales"],
    title="Average Weekly Sales: Holiday vs Regular Weeks",
    labels={"holiday_label": "Week type", "avg_weekly_sales": "Avg weekly sales ($)"},
)

out_dir = HERE / "outputs"
out_dir.mkdir(exist_ok=True)
fig.write_html(out_dir / "report_01_weekly_sales_by_holiday.html")
fig.show()