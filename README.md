# Adidas Sales Data Warehouse

## 🚀 Overview
This project designs and implements a SQL-based data warehouse for Adidas sales data.

The goal is to transform raw transactional data into a structured format that supports business intelligence and decision-making.

---

## 🏗 Data Architecture

The project follows a **star schema design**:

- Fact Table: `fact_sales`
- Dimension Tables:
  - `dim_retailer`
  - `dim_product`
- Staging Table:
  - `data_sales_raw`

This structure improves performance, scalability, and data consistency.

---

## 🔄 ETL Process

1. Load raw data into staging table  
2. Clean and transform data:
   - Convert text → numeric values (prices, sales)
   - Format dates
   - Remove inconsistencies  
3. Load into dimension tables  
4. Populate fact table  
5. Apply indexes for performance optimization  

---

## 🛠 Tech Stack
- MySQL  
- SQL (ETL + Data Modeling)  
- Data Analysis  

---

## 📊 Key Business Insights

- Footwear categories generate the highest revenue  
- West region shows the highest operating profit  
- In-store sales dominate over online and outlet channels  
- Sales show strong growth trends over time  

---

## 💡 Business Value

This data warehouse enables:
- Faster analytics queries  
- Better business decision-making  
- Structured and reliable reporting  

---

## 📂 Project Structure
adidas-sales-data-warehouse/
│
├── schema.sql
├── data/
├── images/
│ └── schema-diagram.png
├── docs/
│ └── project-summary.pdf


---

## 🖼 Architecture Diagram

![Schema](images/schema-diagram.png)

---

## 🚀 Future Improvements

- Add real-time data pipeline  
- Integrate customer-level analytics  
- Deploy on cloud (AWS / BigQuery)  
- Build interactive dashboards  
