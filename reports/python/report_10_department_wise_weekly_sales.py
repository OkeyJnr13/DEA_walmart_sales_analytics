import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_10_department_wise_weekly_sales"

df = load_report_data(REPORT)
df["dept_id"] = df["dept_id"].astype(str)   # converts dept_id to string
print(df)

fig = px.bar(
    df,
    x="avg_weekly_sales",
    y="dept_id",
    orientation="h",
    text_auto=".2f",
    hover_data=["record_count","total_sales"],
    title="Top 15 departments sold in at least 5,900 store-weeks by average weekly sales",
    labels={
        "avg_weekly_sales": "Average Weekly Sales ($)",
        "dept_id": "Department ID",
    },
)
fig.update_yaxes(autorange="reversed")

save_report(fig, REPORT)
fig.show()