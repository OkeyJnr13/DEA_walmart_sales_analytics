import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_09_weekly_sales_by_cpi"

df = load_report_data(REPORT)
band_order = df["cpi_band_range"].tolist()
print(df)

fig = px.bar(
    df,
    x="cpi_band_range",
    y="avg_weekly_sales",
    text_auto=".2s",
    hover_data=["record_count", "total_sales", "store_count"],
    title="Average Weekly Sales by CPI Band (no records between 160 and 180)",
    category_orders={"cpi_band_range": band_order},
    labels={"cpi_band_range": "CPI band", "avg_weekly_sales": "Avg weekly sales ($)"},
)

save_report(fig, REPORT)
fig.show()