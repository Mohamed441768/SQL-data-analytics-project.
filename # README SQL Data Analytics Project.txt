# 📊 SQL Data Analytics Project

## 📌 Overview
This project demonstrates advanced SQL skills applied to real-world business scenarios. It focuses on analyzing sales data to extract meaningful insights that support data-driven decision-making.

The project covers multiple analytical techniques commonly used by Data Analysts in real companies.

---

## 🎯 Objectives
- Analyze sales performance over time  
- Calculate cumulative metrics (running totals)  
- Compare product and customer performance  
- Measure contribution using percentage analysis  
- Segment data into meaningful categories  
- Build business-ready reports  

---

## 🧠 Key Analysis Techniques

### 📈 Change Over Time Analysis
Track trends and performance across different time periods (daily, monthly, yearly).

---

### 🔄 Cumulative Analysis
Calculate running totals to monitor growth over time.

```sql
SUM(sales_amount) OVER (ORDER BY order_date)
🏆 Performance Analysis

Compare entities using ranking functions.

ROW_NUMBER() OVER (ORDER BY SUM(sales_amount) DESC)
🧩 Part-to-Whole Analysis

Calculate each item's contribution to the total.

ROUND((CAST(total_sales AS FLOAT) / SUM(total_sales) OVER ()) * 100, 2)
🏷️ Data Segmentation

Group data into categories using conditional logic.

CASE 
  WHEN total_sales > 10000 THEN 'High'
  WHEN total_sales > 5000 THEN 'Medium'
  ELSE 'Low'
END
📊 Reports Built
👥 Customers Report
Total purchases
Number of orders
Customer segmentation
Customer value analysis
📦 Products Report
Top-performing products
Sales distribution
Product contribution (%)
Performance ranking
🛠️ Tools & Technologies
SQL Server
T-SQL
Window Functions
Git & GitHub
🚀 Project Value

This project simulates real business scenarios and demonstrates how SQL can be used to:

Solve analytical problems
Generate insights
Support decision-making
👨‍💻 Author

Mohamed El Sayed 
LinkedIn:linkedin.com/in/mohamed-el-sayed-b5b49a33b