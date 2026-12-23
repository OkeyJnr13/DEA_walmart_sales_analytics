# Walmart Sales Analytics

End-to-end ELT pipeline: AWS S3 → Snowflake → dbt → Python reports,
using a medallion architecture (Bronze / Silver / Gold).

This project analyzes Walmart weekly sales, starting with three CSV files in AWS S3 that are loaded unchanged into a Bronze layer in Snowflake, chosen as a warehouse that can scale as data grows. dbt cleans the data in a Silver layer and builds a Gold star schema with date and store dimensions and a sales fact table. The dimensions use SCD1, keeping only current values, while the fact table uses SCD2 through a dbt snapshot so earlier versions of sales and related measures are preserved. dbt tests check the Gold tables, and ten Python reports visualize the current records.

# Notes
The department and fact files agree on every store/date holiday flag. 
You can take is_holiday from either one for date_dim without losing information.

## Stack
- AWS S3 (landing zone)
- Snowflake (warehouse)
- dbt Cloud (transformations, SCD1 + SCD2)
- Python (plotly / seaborn) for reporting

## Status
- [x] Repo setup
- [x] S3 + Snowflake Bronze load
- [x] Silver models
- [x] Gold dims (SCD1) + fact (SCD2)
- [x] Reports

# Key Findings
Flagged holiday weeks averaged $17,036 in sales per store-department-week, about 7% more than the $15,901 for other weeks (10 flagged weeks versus 133). However, the source flag misses the two highest-selling weeks, those ending December 24, 2010 and December 23, 2011. The 7% therefore compares flagged with non-flagged weeks and likely understates the effect of the holiday season.

## Reports
Report 01
Weekly sales by holiday: Compares flagged holiday weeks with all other weeks, showing about a 7% higher average for flagged weeks ($17,036 vs. $15,901). The flag misses the two highest-selling pre-Christmas weeks.

Report 02
Weekly sales by temperature and year: Shows average sales by temperature band for 2010 to 2012, with the highest result in the 60F to 80F band. It shows an association, not that temperature drives sales.

Report 03
Weekly sales by store size: Compares average sales across five store size bands, with the largest stores (190k to 230k) highest.

Report 04
Weekly sales by store type and month: Tracks monthly averages for store types A, B and C. The highest point is Type A in December (about $24,165).

Report 05
Markdown sales by year and store: Compares each store's average weekly markdown amount (discounts, not sales) for 2011 and 2012. Store 33 had the sharpest relative drop, and markdown data for 2011 covers only part of the year.

Report 06
Weekly sales by store type: Shows that Type A stores average the most (about $20.1k), followed by B ($12.2k) and C ($9.5k).

Report 07
Fuel price by year: Shows the average fuel price rising from $2.82 in 2010 to $3.56 in 2011 and $3.71 in 2012. 2010 and 2012 are partial years.

Report 08
Weekly sales by year, month and date: Plots total sales across all stores for each week from February 2010 to October 2012. It peaks around Thanksgiving and just before Christmas.

Report 09
Weekly sales by CPI: Shows average sales staying fairly flat across CPI bands (about $15.0k to $17.5k). The highest band contains only three stores, and no records fall between 160 and 180.

Report 10
Department-wise weekly sales: Ranks the top 15 departments by average sales among those with at least 5,900 records. I I chose 5900 as the threshold because that would cover a majority of the 45 stores' data for 143 weeks (6435 max records). Departments 92, 95 and 38 led in my run.