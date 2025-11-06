# 🛒 Amazon Pricing & Discount Analysis

### 📊 Overview
This project analyzes **Amazon product pricing and discount strategies** to understand how price reductions and coupons affect average prices and sales performance.  
Data was collected from Kaggle, cleaned using **Excel** and **PostgreSQL**, and visualized in **Power BI**.

---

### ⚙️ Tools & Technologies
- **Excel** – initial data cleanup  
- **PostgreSQL (SQL)** – advanced data cleaning and transformation  
- **Power BI** – dashboard visualization and storytelling  

---

### 🧩 Data Workflow
1. **Raw data** ([`amazon_products_sales_data_uncleaned.csv`](data/amazon_products_sales_data_uncleaned.csv)) — dataset from Kaggle  
2. **Excel cleaned data** ([`amazon_sales_data_excel_cleaned1.csv`](data/amazon_sales_data_excel_cleaned1.csv)) — removed unnecessary columns, added an order_id field, and performed initial data cleanup. 
3. **SQL cleaned data** ([`amazon_sales_data_sql_cleaned2.csv`](data/amazon_sales_data_sql_cleaned2.csv)) — removed rows with missing critical information and handled remaining null values to prepare the dataset for analysis. 

---

### 🧠 SQL Analysis Topics
Each query represents a different analytical view of pricing and discount patterns:

| # | File | Description |
|---|------|--------------|
| 1 | [`1_sales_and_discounts.sql`](sql/1_sales_and_discounts.sql) | Summary of total products, avg prices, discount %, and sales by category |
| 2 | [`2_price_and_discounts.sql`](sql/2_price_and_discounts.sql) | Average listed vs discounted price by product category |
| 3 | [`3_discount_impact.sql`](sql/3_discount_impact.sql) | Distribution of products across discount ranges |
| 4 | [`4_coupon_impact.sql`](sql/4_coupon_impact.sql) | Comparison between products with and without coupons |
| 5 | [`5_highest_discount.sql`](sql/5_highest_discount.sql) | Top 10 products with the highest discount percentage |

---

### 📈 Power BI Dashboard
#### **Amazon Pricing & Discount Dashboard**

**KPIs:**
- Total Orders: **38.8K**  
- Average Listed Price: **$172**  
- Average Discounted Price: **$158**  
- Average Discount Percentage: **22.14%**  
- Total Units Sold Last Month: **41M**

**Sections:**
1. **Average Price and Discount by Category** – price comparison across categories  
2. **Distribution of Products by Discount Range** – how discounts are spread  
3. **Coupon Impact (With vs Without Coupon)** – interactive slicer for product comparison  
4. **Top Products by Highest Discount** – top 10 deals with highest markdowns  

---

### 📊 Dashboard Preview
![Amazon Pricing & Discount Dashboard](dashboard/preview_amazon_dashboard.png)

📂 Download the dashboard → [`dashboard/amazon_pricing_discount_dashboard.pbix`](dashboard/amazon_pricing_discount_dashboard.pbix)


*(Built with Power BI, based on SQL-cleaned dataset)*

---

### 🧾 Key Insights
- Most discounts fall within the **10–20% range**.  
- **Wearables and Laptops** show the highest average prices.  
- **Products with coupons** tend to have slightly higher discount percentages.  
- The top 10 most discounted items show **80%+ price reductions**, indicating heavy promotions in specific product lines.

---

### 📁 Project Structure
```
amazon_pricing_discount_analysis/
│
├── data/
│ ├── amazon_products_sales_data_uncleaned.csv
│ ├── amazon_sales_data_excel_cleaned1.csv
│ └── amazon_sales_data_sql_cleaned2.csv
│
├── sql/
│ ├── 1_sales_and_discounts.sql
│ ├── 2_price_and_discounts.sql
│ ├── 3_discount_impact.sql
│ ├── 4_coupon_impact.sql
│ └── 5_highest_discount.sql
│
└── powerbi_dashboard.pbix
```


---

### 💼 About This Project
This project demonstrates a **complete data analysis workflow** — from raw data cleaning to SQL transformations and Power BI visualization — showcasing strong skills in:
- Data preparation and cleaning (Excel, SQL)
- Data modeling and transformation in PostgreSQL
- Building interactive dashboards in Power BI
- Business-oriented analytical thinking and insight generation


---

### ✍️ Author
**Aleksandar Georgiev**  
📧 amgeorgiev2003@gmail.com  
🔗 https://github.com/GeorgievAleksandar  
📊 Dataset source: [Kaggle - Amazon Products Sales Dataset](https://www.kaggle.com/datasets/ikramshah512/amazon-products-sales-dataset-42k-items-2025?resource=download)
