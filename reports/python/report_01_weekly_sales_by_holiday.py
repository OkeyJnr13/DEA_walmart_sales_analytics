import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_01_weekly_sales_by_holiday"

df = load_report_data(REPORT)
df["holiday_label"] = df["is_holiday"].map({"Y": "Flagged holiday week", "N": "Not flagged"})
print(df)

fig = px.bar(
    df,
    x="holiday_label",
    y="avg_weekly_sales",
    text_auto=".2s",
    hover_data=["week_count", "total_sales"],
    title="Average Weekly Sales: Flagged Holiday Weeks vs Other Weeks",
    labels={"holiday_label": "Week type", "avg_weekly_sales": "Avg weekly sales ($)"},
)

save_report(fig, REPORT)
fig.show()