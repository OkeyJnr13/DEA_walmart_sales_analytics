import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_06_weekly_sales_by_store_type"

df = load_report_data(REPORT)
print(df)

fig = px.bar(
    df,
    x="store_type", 
    y="avg_weekly_sales", 
    text_auto=".2s",
    hover_data=["store_count", "total_sales"],
    title="Average Weekly Sales by Store Type",
    labels={"store_type": "Store type", "avg_weekly_sales": "Avg weekly sales ($)"}
    )

save_report(fig, REPORT)
fig.show()