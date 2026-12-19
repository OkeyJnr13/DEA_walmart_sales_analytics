import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_08_weekly_sales_by_year_month_date"

df = load_report_data(REPORT)
df["sale_year"] = df["sale_year"].astype(str)
print(df)

fig = px.line(
    df,
    x="week_date",
    y="total_sales",
    color="sale_year",
    markers=True,
    hover_data=["month_name"],
    title="Total Weekly Sales Across All Stores (Feb 2010 to Oct 2012)",
    labels={
        "week_date": "Week",
        "total_sales": "Total sales ($)",
        "sale_year": "Year",
    },
)
fig.update_yaxes(tickprefix="$", tickformat=",.2s")

save_report(fig, REPORT)
fig.show()