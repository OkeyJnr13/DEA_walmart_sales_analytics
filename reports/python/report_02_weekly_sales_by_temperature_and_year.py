import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_02_weekly_sales_by_temperature_and_year"

df = load_report_data(REPORT)
df["sale_year"] = df["sale_year"].astype(str)   # discrete colors, not a gradient
band_order = (
    df.sort_values("band_no")["temp_band"].drop_duplicates().tolist()
)
print(df)

fig = px.bar(
    df,
    x="temp_band",
    y="avg_weekly_sales",
    color="sale_year",
    barmode="group",
    text_auto=".2s",
    hover_data=["record_count", "total_sales"],
    title="Average Weekly Sales by Temperature Band and Year",
    category_orders={"temp_band": band_order, "sale_year": ["2010", "2011", "2012"]},
    labels={
        "temp_band": "Temperature band",
        "avg_weekly_sales": "Avg weekly sales ($)",
        "sale_year": "Year",
    },
)

save_report(fig, REPORT)
fig.show()