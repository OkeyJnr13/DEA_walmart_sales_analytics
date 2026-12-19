import plotly.express as px

from src.report_helpers import load_report_data, save_report

REPORT = "report_05_markdown_by_year_and_store"

df = load_report_data(REPORT)
df = df.dropna(subset=["avg_weekly_markdown"])          # drop 2010: no markdown data
df["sale_year"] = df["sale_year"].astype(str)
store_order = [str(s) for s in sorted(df["store_id"].unique())]  # numeric order
df["store_id"] = df["store_id"].astype(str)
print(df)

fig = px.bar(
    df,
    x="store_id",
    y="avg_weekly_markdown",
    color="sale_year",
    barmode="group",
    hover_data=["weeks_with_markdown", "total_markdown"],
    title="Avg Weekly Markdown by Store and Year (2011 covers 8 weeks only)",
    category_orders={"store_id": store_order},
    labels={
        "store_id": "Store",
        "avg_weekly_markdown": "Avg weekly markdown ($)",
        "sale_year": "Year",
    },
)

save_report(fig, REPORT)
fig.show()