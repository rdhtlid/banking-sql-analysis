# Banking Data Analysis (SQL Project)

## Overview

This project analyzes a banking dataset to uncover customer behavior, transaction patterns, and potential business opportunities.
The goal is to simulate real-world financial analysis using SQL, focusing on data validation, customer segmentation, and revenue insights.


## Dataset

The dataset consists of three main tables:

* **Customers**: customer profile, credit score, location
* **Accounts**: account type, balance, open date
* **Transactions**: transaction amount, date, merchant

All data was validated before analysis:

* No missing values (NULL = 0)
* No invalid transactions (amount ≤ 0 = 0)
* No duplicate key issues

The dataset is stored in a **SQLite database (`.db`)**, which contains all relational tables used in this analysis.

Due to file size limitations, the database file is not included in this repository.  
However, the dataset can be reconstructed using the provided CSV files or by importing the data into any SQL-based database system.

## Key Analysis

### 1. Customer Spending Analysis

* Identified top customers based on total spending
* Highest spender reached **$655K+ total transactions**
* Spending distribution shows a strong concentration among top users

### 2. Customer Behavior

* Top customers performed **100+ transactions each**
* Average transaction value ranges around **$4K–$5K**
* Indicates high engagement and consistent usage

### 3. High-Value Customer Segmentation

* Multiple customers exceeded **$500K total spending**
* This group represents the most valuable segment

### 4. Customer Ranking (Window Function)

* Applied `RANK()` to identify top-performing customers
* Enables prioritization for business strategies

### 5. Transaction Trend Analysis

* Monthly transactions are relatively stable
* Average monthly volume:

  * ~11K–12K transactions
  * ~$58M–$61M total value
* Indicates consistent financial activity over time

### 6. Data Validation Insights

All validation checks returned **0 issues**, meaning:

* Data is clean and reliable
* Suitable for business decision-making

## Business Insights

* A small group of customers contributes a large portion of total revenue
* High transaction frequency indicates strong user engagement
* Stable monthly trends suggest predictable business performance
* High-value customers should be prioritized for retention strategies

## Business Interpretation

* Focus on **retaining high-value customers** through personalized services
* Opportunity to introduce **premium financial products**
* Consistent transaction trends allow better **forecasting and planning**
* Data-driven segmentation can improve **marketing efficiency**

## Tools & Technologies

* SQL (SQLite)
* DB Browser for SQLite
* Visual Studio Code

## Key Skills Demonstrated

* Data validation & cleaning
* Multi-table JOIN operations
* Aggregation & grouping
* Window functions (RANK)
* Customer segmentation
* Business insight generation

## Conclusion

This project demonstrates the ability to transform raw transactional data into meaningful business insights using SQL.
It reflects practical analytical thinking aligned with real-world financial use cases.
