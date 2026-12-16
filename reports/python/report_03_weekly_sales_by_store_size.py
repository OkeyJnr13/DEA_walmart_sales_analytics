import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_03_weekly_sales_by_store_size"

df = load_report_data(REPORT)
band_order = df.sort_values("sort_key")["size_band"].tolist()
print(df)

fig = px.bar(
    df,
    x="size_band",
    y="avg_weekly_sales",
    text_auto=".2s",
    hover_data=["store_count", "total_sales"],
    title="Average Weekly Sales by Store Size Band",
    category_orders={"size_band": band_order},
    labels={"size_band": "Store size band", "avg_weekly_sales": "Avg weekly sales ($)"},
)

save_report(fig, REPORT)
fig.show()