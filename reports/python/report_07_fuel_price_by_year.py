import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_07_fuel_price_by_year"

df = load_report_data(REPORT)
df["sale_year"] = df["sale_year"].astype(str)   # categorical x-axis: 2010, 2011, 2012
print(df)

fig = px.bar(
    df,
    x="sale_year",
    y="avg_fuel_price",
    text_auto=".2f",
    hover_data=["store_week_count"],
    title="Average Fuel Price by Year (2010 and 2012 are partial years)",
    labels={
        "sale_year": "Year",
        "avg_fuel_price": "Avg fuel price ($ per gallon)",
    },
)

save_report(fig, REPORT)
fig.show()