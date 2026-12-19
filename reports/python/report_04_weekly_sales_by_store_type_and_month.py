import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_04_weekly_sales_by_store_type_and_month"

df = load_report_data(REPORT)
month_order = (
    df.sort_values("month_of_year")["month_name"].drop_duplicates().tolist()
)
print(df)

fig = px.line(
    df,
    x="month_name",
    y="avg_weekly_sales",
    color="store_type",
    markers=True,
    hover_data=["record_count", "total_sales"],
    title="Average Weekly Sales by Store Type and Month (Feb 2010 to July 2013)",
    category_orders={"month_name": month_order, "store_type": df["store_type"].unique().tolist()},
    labels={
        "month_name": "Month of Year",
        "avg_weekly_sales": "Avg weekly sales ($)",
        "store_type": "Store Type",
    },
)

save_report(fig, REPORT)
fig.show()