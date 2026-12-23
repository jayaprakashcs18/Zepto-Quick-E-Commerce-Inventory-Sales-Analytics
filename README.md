# Zepto Quick E-Commerce Inventory & Sales Analysis

## Project Overview

This project focuses on analyzing Zepto retail product and inventory data using Microsoft Excel and MySQL. The objective is to identify product distribution, pricing patterns, discount strategies, and stock availability to generate meaningful business insights and support data-driven decisions.

## Project Objectives

- Analyze product distribution across different categories.
- Identify out-of-stock products and inventory availability.
- Evaluate product pricing and discount strategies.
- Perform data cleaning and data validation.
- Generate actionable business insights using SQL and Excel.

## Tools & Technologies

- **Microsoft Excel:** Data cleaning, data validation, sorting, filtering, Pivot Tables, and exploratory analysis.
- **MySQL:** Data storage, SQL queries, data cleaning, aggregation, and business analysis.
- **GitHub:** Project documentation and version control.

## Dataset Information

- Total product records: 3,732
- Total product categories: 14
- Total columns: 9

### Key Columns

| Column | Description |
|---|---|
| Category | Product category |
| Name | Product name |
| MRP | Maximum Retail Price |
| Discount Percentage | Product discount |
| Available Quantity | Available inventory |
| Discounted Selling Price | Selling price after discount |
| Weight (g) | Product weight |
| Out of Stock | Stock availability status |
| Quantity | Product quantity |

## Project Workflow

### 1. Data Collection
- Collected the Zepto retail product dataset.
- Imported the dataset into Microsoft Excel.

### 2. Data Cleaning Using Excel
- Checked duplicate records.
- Identified unnecessary whitespace in product names.
- Validated missing and incorrect values.
- Checked data consistency.
- Organized product categories and pricing information.

### 3. SQL Analysis Using MySQL
- Imported cleaned data into MySQL.
- Performed exploratory data analysis.
- Used SELECT, WHERE, GROUP BY, ORDER BY, CASE WHEN, and aggregate functions.
- Analyzed category-wise product distribution.
- Evaluated discount and inventory patterns.

### 4. Business Analysis
- Analyzed out-of-stock products.
- Identified categories with the highest product listings.
- Evaluated average discount percentages.
- Examined product pricing patterns.

## Key Business Findings

- Analyzed 3,732 product records across 14 categories.
- Identified 453 out-of-stock products (12.14%).
- Calculated an average discount of 7.62%.
- Cooking Essentials had the highest product listing count, with 514 products.
- Identified duplicate records and product-name formatting issues during data validation.

## Business Recommendations

- Monitor out-of-stock products and prioritize inventory replenishment.
- Review category-wise product availability.
- Evaluate discount strategies across product categories.
- Maintain consistent product information to improve reporting accuracy.

## Project Structure

```text
Zepto-Retail-Analysis/
│
├── Dataset/
│   └── zepto.xlsx
│
├── Excel_Analysis/
│   └── Zepto_Analysis.xlsx
│
├── SQL_Queries/
│   └── Zepto_Analysis.sql
│
├── Dashboard/
│   └── Dashboard_Screenshots/
│
└── README.md
```

## Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis (EDA)
- Microsoft Excel
- MySQL
- SQL Query Writing
- Business Analysis
- Data Validation
- Data-Driven Decision Making

## Conclusion

This project demonstrates an end-to-end retail data analysis workflow using Excel and MySQL. It helped identify inventory-related issues, analyze pricing and discount patterns, and generate actionable insights from raw retail product data.

## Author

**Jayaprakash**

Aspiring Data Analyst

Skills: Excel | MySQL | Power BI

