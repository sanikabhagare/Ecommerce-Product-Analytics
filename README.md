# E-commerce Product Analytics

An end-to-end data analytics project focused on analyzing e-commerce sales, customer behavior, product performance, website engagement, and business trends.

This project uses **Python, PostgreSQL, SQL, and Power BI** to explore business data, identify meaningful insights, and develop interactive dashboards that support data-driven business decisions.

## Project Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing products and categories.
- Understand customer purchasing behavior and repeat purchases.
- Evaluate customer acquisition channels and traffic sources.
- Analyze website engagement and the shopping conversion funnel.
- Examine product reviews, ratings, and returns.
- Perform RFM (Recency, Frequency, Monetary) customer segmentation.
- Develop interactive Power BI dashboards.
- Generate actionable business recommendations.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data loading, cleaning, validation, and analysis |
| Pandas | Data manipulation and transformation |
| PostgreSQL | Database creation and data storage |
| SQL | Business queries and analysis |
| Power BI | Interactive dashboards and visualization |
| Jupyter Notebook | Data exploration and analysis |
| VS Code | Project development |
| Git & GitHub | Version control and project hosting |

## Dataset Overview

The project contains 8 related datasets with a total of 13,120 records across 69 columns.

| Dataset | Records |
|---|---:|
| Customers | 600 |
| Products | 80 |
| Orders | 832 |
| Order Details | 1,160 |
| Website Events | 8,046 |
| Cart Activity | 1,612 |
| Product Reviews | 700 |
| Returns | 90 |
| **Total** | **13,120** |

## Project Workflow

1. **Data Loading:** Loaded eight CSV datasets into Python using Pandas.
2. **Data Quality Validation:** Checked missing values, duplicate records, invalid dates, primary keys, foreign keys, and business rules.
3. **Database Management:** Created PostgreSQL tables and imported the datasets.
4. **SQL Analysis:** Performed business analysis using SQL queries.
5. **Exploratory Data Analysis:** Analyzed sales, customers, products, returns, and website activity using Python.
6. **Customer Segmentation:** Applied RFM analysis to segment customers based on purchasing behavior.
7. **Dashboard Development:** Developed interactive Power BI dashboards.
8. **Business Reporting:** Prepared business insights, KPI summaries, and analytical reports.

## Key Business Metrics

| Metric | Result |
|---|---:|
| Total Orders | 832 |
| Delivered Orders | 768 |
| Delivered Revenue | ₹26,010,236.65 |
| Registered Customers | 600 |
| Customers with Delivered Orders | 448 |
| Repeat Customers | 217 |
| Average Order Value | ₹33,867.50 |
| Average Product Rating | 3.79 / 5 |
| Cart Abandonment Rate | 48.39% |
| Delivery Rate | 92.31% |

**Metric Definitions:**

- Delivered revenue and Average Order Value are calculated using delivered orders only.
- Repeat Purchase Rate is 36.17%, calculated as 217 repeat customers divided by 600 registered customers.
- Among customers with at least one delivered order, 48.44% were repeat customers.
- Cart abandonment rate is calculated using the project's cart activity data.
- Delivery rate is calculated as delivered orders divided by total orders.

## Key Business Insights

- **Sales Performance:** Delivered revenue reached ₹26.01 million from 768 delivered orders.
- **Product Categories:** Home & Kitchen generated the highest delivered revenue.
- **Traffic Sources:** Organic Search generated the highest delivered revenue among website traffic sources.
- **Customer Retention:** Repeat customers contributed 69.73% of delivered revenue.
- **Customer Segmentation:** Champions contributed 31.94% of delivered revenue.
- **Device Performance:** Mobile had the highest session-based purchase conversion rate at 19.10%.
- **Product Returns:** Fashion recorded the highest calculated category return rate at 11.06%.
- **Shopping Funnel:** Cart abandonment was 48.39%, indicating an opportunity to investigate checkout friction.
- **Product Ratings:** Average product rating was approximately 3.79 out of 5.

## RFM Customer Segmentation

RFM analysis was performed on 448 customers with at least one delivered order.

Customers were scored using:

- **Recency:** How recently a customer purchased.
- **Frequency:** How often a customer purchased.
- **Monetary:** How much a customer spent.

Six customer segments were created:

| Customer Segment | Customers | Revenue Contribution |
|---|---:|---:|
| Champions | 75 | 31.94% |
| Loyal Customers | 109 | 22.96% |
| At Risk | 85 | 20.77% |
| Lost Customers | 94 | 13.57% |
| Recent Customers | 47 | 5.83% |
| Potential Loyalists | 38 | 4.93% |
| **Total** | **448** | **100.00%** |

These segments use simplified, project-defined RFM scoring rules.

## Data Quality & Limitations

- All eight datasets passed the final checks for missing values and duplicate rows.
- Total records analyzed: 13,120.
- Total columns across datasets: 69.
- Missing values: 0.
- Duplicate rows: 0.
- Primary key and foreign key validations were performed.
- Order totals were validated against order details.
- Revenue analysis uses delivered orders unless otherwise specified.
- Website conversion metrics are based on session-level event analysis and should not be interpreted as universal user conversion rates.
- Repeat Purchase Rate uses all registered customers as its denominator.
- RFM segmentation includes only customers with at least one delivered order.
- Recent customer cohorts have shorter observation periods, which can affect repeat purchase comparisons.
- Revenue is not profit; gross profit estimates exclude operating, marketing, administrative, and other expenses.
- Historical customer revenue is not a predictive Customer Lifetime Value model.
- Discount analysis reports revenue by discount category and does not establish discount profitability.

## Project Structure

```text
Ecommerce-Product-Analytics/
│
├── .gitignore
├── README.md
├── DATA_DICTIONARY.md
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   └── 01_data_quality_check.ipynb
│
├── powerbi/
│   └── Ecommerce-Product-Analytics.pbix
│
├── reports/
│   ├── Ecommerce_Product_Analytics_Business_Insights_Report.docx
│   ├── Ecommerce_Product_Analytics_Business_Insights_Report.pdf
│   ├── rfm_customer_segment_summary.csv
│   ├── rfm_individual_customer_analysis.csv
│   ├── business_kpi_summary.csv
│   ├── final_dataset_summary.csv
│   ├── final_business_insights.csv
│   └── project_completion_summary.csv
│
├── scripts/
│   ├── generate_datasets.py
│   └── verify_datasets.py
│
└── sql/
    └── 01_sales_analysis.sql
```

## Conclusion

This project demonstrates an end-to-end e-commerce analytics workflow covering data validation, database management, SQL analysis, exploratory data analysis, customer segmentation, and Power BI dashboard development.

The analysis identifies important business trends related to revenue, customer retention, product performance, website engagement, and returns.

These findings can help businesses understand customer behavior, identify improvement opportunities, and make more informed decisions.

## Author

**Sanika Bhagare**

MCA Graduate | Aspiring Data Analyst & Product Analyst