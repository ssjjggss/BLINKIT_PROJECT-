🛒 Blinkit Business Analytics Dashboard

An end-to-end data analytics project on Blinkit (India's Last Minute App) covering sales performance, customer behaviour, product profitability and delivery efficiency — built with SQL, Python and Power BI.


📌 Table of Contents
Project Overview
Business Problem
Objectives
Tech Stack
Dataset
Project Workflow
Dashboard Preview
Key KPIs
Key Insights
Recommendations
Repository Structure
How to Run
Future Improvements
Author
📖 Project Overview

Quick-commerce is a fast-moving, margin-sensitive industry where decisions about inventory, customer retention and delivery speed directly affect profitability. This project analyses Blinkit's transactional data to give business stakeholders a clear, interactive view of company performance.

The final deliverable is a 3-page interactive Power BI report:

Page	Purpose
Executive Business Overview	High-level view of revenue, orders, customers and delivery performance
Customer Analytics	Customer segments, repeat behaviour, and orders by area
Product Analytics	Item revenue, units sold, margins and brand-level pricing
🎯 Business Problem

Management needs answers to questions such as:

How is revenue trending month over month?
Which product categories and products drive the most revenue?
Who are our customers, and how many are loyal vs. inactive?
How reliable is our delivery service?
Which brands and products deliver the best margins?
✅ Objectives
Clean and prepare raw data for analysis using Python.
Query and aggregate business metrics using SQL.
Design an interactive, executive-ready Power BI dashboard with page navigation and filters.
Extract actionable insights to support business decisions.
🛠 Tech Stack
Tool	Usage
Python (Pandas, NumPy)	Data cleaning, transformation, validation
SQL	Data modelling, joins, KPI calculation
Power BI	Data visualisation, DAX measures, dashboard design
GitHub	Version control and project documentation
🗂 Dataset

The analysis covers the following entities:

Table	Description
customers	Customer name, area, customer segment (Regular / Premium / New / Inactive)
orders	Order details, payment method (Card / Cash / Wallet / UPI), delivery status
order_items	Item-level quantities and revenue per order
products	Product name, category, brand, price, MRP, margin %, shelf life
marketing	Marketing campaign performance data
delivery	Delivery time and on-time delivery information

📝 Update this table to match your actual file/table names and add the data source link if the dataset is public (e.g. Kaggle).

🔄 Project Workflow
Raw Data (CSV)
     │
     ▼
Python  ──►  Cleaning, null handling, type conversion, feature engineering
     │
     ▼
SQL     ──►  Joins, aggregations, KPI queries
     │
     ▼
Power BI ──►  Data model, DAX measures, interactive visuals
     │
     ▼
Insights & Recommendations
📊 Dashboard Preview
1️⃣ Executive Business Overview

Executive Overview

2️⃣ Customer Analytics

Customer Analytics

3️⃣ Product Analytics

Product Analytics

📈 Key KPIs
Metric	Value
💰 Total Revenue	11.01M
📦 Total Orders	~5K
👥 Total Customers	~2K
🧾 Average Order Value	2.20K
🏷 Item Revenue	4.97M
📊 Units Sold	~10K
📉 Avg. Margin %	0.28
🛍 Product Count	268
🔁 Repeat Customer Rate	0.69
⏱ Avg. Delivery Time	19.43 min
✅ On-Time Delivery Rate	69.4%
💡 Key Insights
Revenue is concentrated across categories — Dairy & Breakfast and Pharmacy lead sales, each contributing roughly 21–23% of category revenue.
Top-selling products by item revenue are Vitamins (₹260.8K), Pet Treats (₹252.0K), Cough Syrup (₹203.6K), Toilet Cleaner (₹199.8K) and Bread (₹184.9K).
Customer base is evenly split across Regular, Premium, New and Inactive segments (~24–26% each) — meaning roughly 1 in 4 customers is inactive, a clear retention opportunity.
Repeat customer rate is 0.69, indicating a healthy but improvable loyalty base.
Payment methods are evenly distributed across Card, Cash, Wallet and UPI, with no single dominant channel.
On-time delivery is 69.4% with an average delivery time of 19.43 minutes — below what is expected from a quick-commerce brand.
Monthly revenue shows a downward trend toward the end of the period, signalling a need to investigate seasonality or demand drop.
Pet Care and Pharmacy products are high-performing relative to their size, pointing to strong demand in non-grocery categories.
🚀 Recommendations
Improve delivery reliability — raise the on-time rate from ~69% by optimising dark-store allocation and rider assignment in slow areas.
Run win-back campaigns for the ~25% inactive customers using targeted offers.
Double down on high-performing categories (Pharmacy, Pet Care, Dairy & Breakfast) with better stock availability and bundles.
Investigate the revenue decline in later months to separate seasonal effects from genuine demand loss.
Review low-margin products and brands and renegotiate pricing or supplier terms.
📁 Repository Structure
blinkit-analytics/
│
├── 📂 data/
│   ├── raw/                  # Original dataset files
│   └── cleaned/              # Cleaned data used in Power BI
│
├── 📂 python/
│   └── data_cleaning.ipynb   # Python data cleaning & EDA
│
├── 📂 sql/
│   └── analysis_queries.sql  # SQL queries for KPIs & analysis
│
├── 📂 dashboard/
│   └── Blinkit_Dashboard.pbix  # Power BI report file
│
├── 📂 images/
│   ├── overview-dashboard.png
│   ├── customer-dashboard.png
│   └── products-dashboard.png
│
└── README.md
▶️ How to Run
Clone the repository
bash
git clone https://github.com/<your-username>/blinkit-analytics.git
cd blinkit-analytics
Install Python dependencies
bash
pip install pandas numpy jupyter
Run the cleaning notebook in python/ to generate the cleaned dataset.
Execute the SQL scripts in sql/ on your database (MySQL / PostgreSQL / SQL Server).
Open the dashboard — launch dashboard/Blinkit_Dashboard.pbix in Power BI Desktop and refresh the data source path if needed.
🔮 Future Improvements
Add marketing performance metrics (conversion rate, ROAS, marketing revenue).
Build customer lifetime value (CLV) and RFM segmentation.
Add delivery-time analysis by area and rider performance.
Include demand forecasting using time-series models.
Publish the report to Power BI Service with scheduled refresh.
👤 Author

Your Name 📧 your.email@example.com 🔗 LinkedIn | 💻 GitHub

⭐ If you found this project useful, please consider giving it a star!
