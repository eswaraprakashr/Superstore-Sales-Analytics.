# Superstore Sales & Business Performance Analysis

## Project Overview

This portfolio project analyzes a Superstore dataset containing **9,994 rows**. It uses Python and Pandas, MySQL, and Power BI to explore sales and business performance. The Power BI report presents the analysis across six pages with interactive slicers.

> Replace this overview with a brief description of the dataset source and business context if you have those details.

## Project Objectives

The report is organized to help explore:

- Sales trends and performance
- Profitability
- Customer patterns
- Product performance
- Geographic performance

These are the analysis areas represented by the report pages. Add specific business questions here if you documented them during the project.

## Dataset

- **Rows:** 9,994
- **Source:** Kaggle datasource
- **Fields:** Order ID,Order Date	, Ship Date ,	Ship Mode	, Customer ID, Customer Name, Segment,	Country,	City	,State	,Postal Code,	Region	,Product ID	,Category	,Sub-Category,	Product Name	Sales,	Quantity	,Discount	Profit.


## Tools and Methods

- **Python and Pandas** for data work
- **MySQL** for SQL analysis
- **Power BI** for data modeling, DAX measures, and interactive reporting
- **Data model:** dimension tables connected to a `Fact_Sales` table

Add the names of the dimension tables and the main DAX measures here when you are ready to document them.

## Power BI Report

The report contains six pages:

1. **Overview**
2. **Sales Analysis**
3. **Profit Analytics**
4. **Customer Insights**
5. **Product Performance**
6. **Geographical View**

Interactive slicers let viewers filter the report. Add the slicer fields here if you want to make the report controls explicit.

### Report Screenshots

Add screenshots to the `Screenshots/` folder, then replace the paths below with the actual image filenames. Remove any entries that do not match your files.

- Overview: "Landing Page".png`
- Sales Analysis: `Screenshots/[Sales-analysis-image].png`
- Profit Analytics: `Screenshots/[Profit-analytics-image].png`
- Customer Insights: `Screenshots/[Customer-insights-image].png`
- Product Performance: `Screenshots/[Product-performance-image].png`
- Geographical View: `Screenshots/[geographical-view-image].png`

## Repository Structure

The folder names below reflect the project folders you confirmed. Add `Documentation/` only if you create that folder; otherwise keep this README at the project root.

```text
Superstore-Sales-Analysis/
├── Dataset/
├── Power BI/
├── Python/
├── Screenshots/
├── SQL/
└── README.md
```

## Key Findings

Add verified results from your analysis here. No business results are stated yet because the actual dashboard findings have not been provided.

- **Sales:** Sales Per Customer - 1.39K , Total Sales - 1.10M 
- **Profitability:** Total Profit - 132.75k , Profit Growth - 5.3 %
- **Customers:** Profit Per Customer - $167,Repeated Customer rate - 98%
- **Products:** Most Selling product - Cannon image class 2200
- **Geography:** Top City - New York , Top State - California 

Where possible, include the metric, comparison or time period, and relevant filter context so each finding can be checked against the report.

## Conclusion and Recommendations

This project brought together Python and Pandas, MySQL, and Power BI to analyze 9,994 rows of Superstore data. The data model uses dimension tables and a Fact_Sales table, with DAX measures powering a six-page interactive report. The dashboards let viewers explore sales, profitability, customer and product performance, and geographic trends using slicers. This project demonstrates an end-to-end data analysis workflow, from working with the dataset to building an interactive business intelligence report.

## How to Explore the Project

1. Open the Power BI report in the `Power BI/` folder, if you include the report file in the repository.
2. Use the slicers to explore the report pages.
3. Review the Python work and SQL scripts in their respective folders, if included.

Update these instructions to match the actual filenames and any setup steps before publishing.

## Author

Eswara Prakash 
https://github.com/eswaraprakashr# Superstore-Sales-Analysis.
