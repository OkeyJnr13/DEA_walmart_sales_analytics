"""Shared helpers for the Walmart report scripts."""
from pathlib import Path

import pandas as pd
from plotly.graph_objects import Figure

from src.snowflake_client import run_query

BASE_DIR = Path(__file__).resolve().parent.parent
QUERIES_DIR = BASE_DIR / "queries"
OUTPUTS_DIR = BASE_DIR / "outputs"


def load_report_data(report_name: str) -> pd.DataFrame:
    """Run queries/<report_name>.sql and return the result as a DataFrame."""
    sql = (QUERIES_DIR / f"{report_name}.sql").read_text()
    return run_query(sql)


def save_report(fig: Figure, report_name: str) -> Path:
    """Write the chart to outputs/<report_name>.html and return the path."""
    OUTPUTS_DIR.mkdir(exist_ok=True)
    path = OUTPUTS_DIR / f"{report_name}.html"
    fig.write_html(path)
    return path