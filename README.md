
# E-commerce Product Analytics

An end-to-end data analytics project focused on analyzing e-commerce sales, customer behavior, product performance, website activity, and business trends.

This project uses **Python, PostgreSQL, SQL, and Power BI** to explore business data, identify meaningful insights, and build interactive dashboards to support data-driven decisions.




## Project Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing products and categories.
- Understand customer purchasing behavior and repeat purchases.
- Evaluate customer acquisition channels.
- Analyze website activity and the purchase funnel.
- Examine product reviews, ratings, and returns.
- Build interactive Power BI dashboards.
- Generate actionable business recommendations.





## Tools & Technologies

- **Python:** Data loading, data validation, and quality checks.
- **PostgreSQL:** Database creation, data storage, and SQL analysis.
- **SQL:** Business queries and data analysis.
- **Power BI:** Interactive dashboards and data visualization.
- **Microsoft Word:** Business insights and reporting.
- **Jupyter Notebook:** Data exploration and validation.
- **VS Code:** Project development and file management.






## Dataset Overview

The project contains 8 related datasets with a total of 13,120 records.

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

1. **Data Loading:** Loaded 8 CSV datasets into Python using Pandas.
2. **Data Quality Checks:** Checked missing values, duplicates, invalid dates, and data consistency.
3. **Database Management:** Created PostgreSQL tables and imported all datasets.
4. **SQL Analysis:** Performed business analysis using SQL queries.
5. **Dashboard Development:** Created interactive Power BI dashboards.
6. **Business Reporting:** Prepared a Business Insights Report with key findings and recommendations.







## Key Business Metrics

| Metric | Result |
|---|---:|
| Total Delivered Revenue | ₹26,010,236.65 |
| Delivered Orders | 768 |
| All Registered Customers | 600 |
| Average Order Value | ₹33,867.50 |
| Repeat Purchase Rate | 36.17% |
| Average Product Rating | 3.79 / 5 |
| Cart Abandonment Rate | 48.39% |

*Note: Revenue and Average Order Value are calculated using delivered orders only. Repeat Purchase Rate uses all 600 registered customers as the denominator.*







## Key Business Insights

- **Sales Performance:** Delivered revenue reached ₹26.01 million from 768 orders.
- **Product Categories:** Home & Kitchen generated the highest delivered revenue.
- **Traffic Sources:** Organic Search contributed the highest delivered revenue.
- **Customer Behavior:** 217 customers made more than one delivered purchase.
- **Device Performance:** Mobile users contributed the highest delivered revenue.
- **Product Returns:** Fashion had the highest category return rate at 11.06%.
- **Customer Ratings:** The average product rating was approximately 3.79 out of 5.
- **Shopping Funnel:** The analysis identified opportunities to improve cart conversion and reduce abandonment.






## Data Quality & Limitations

- All 8 datasets passed the validation checks for missing values and duplicate records.
- Primary key and foreign key checks were completed.
- Order totals were validated against order details.
- Revenue analysis uses delivered orders unless otherwise specified.
- Website funnel metrics are event-based and should not be interpreted as unique-user conversion rates.
- Customer repeat purchase rate is based on delivered orders and all registered customers.
- Recent customer cohorts have shorter observation periods, which can affect repeat purchase comparisons.
- Profit-related calculations represent gross estimates and do not include all operating expenses.





## Project Structure

```text
Ecommerce-Product-Analytics/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   └── 01_data_quality_check.ipynb
│
├── powerbi/
│
├── reports/
│
├── scripts/
│   ├── generate_datasets.py
│   └── verify_datasets.py
│
├── sql/
│   └── 01_sales_analysis.sql
│
├── DATA_DICTIONARY.md
└── README.md
```









## Conclusion

This project demonstrates an end-to-end e-commerce analytics workflow, from data validation and database management to SQL analysis and Power BI dashboard development.

It helped identify important business trends related to sales, customers, products, website activity, and returns.

The insights can help businesses make better decisions and improve their overall e-commerce performance.

## Author

**Sanika Bhagare**

MCA Graduate | Aspiring Data Analyst & Product Analyst
