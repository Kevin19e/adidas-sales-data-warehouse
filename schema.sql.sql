
# ADIDAS SALES DATABASE - FINAL SCRIPT
  # Schema: adidas15
   # Tables: data_sales_raw (staging), dim_retailer, dim_product, fact_sales
 

USE adidas15;

/* -------------------------------
   1) DIMENSION TABLES
   ------------------------------- */

CREATE TABLE dim_retailer (
  retailer_id INT NOT NULL,
  retailer_name VARCHAR(100) NOT NULL,
  PRIMARY KEY (retailer_id)
);


CREATE TABLE dim_product (
  product_id INT NOT NULL AUTO_INCREMENT,
  product_name VARCHAR(100) NOT NULL,
  PRIMARY KEY (product_id),
  UNIQUE KEY uq_product_name (product_name)
);

/* -------------------------------
   2) FACT TABLE
   ------------------------------- */

CREATE TABLE fact_sales (
  sale_id BIGINT NOT NULL AUTO_INCREMENT,
  invoice_date DATE NOT NULL,
  retailer_id INT NOT NULL,
  product_id INT NOT NULL,
  region VARCHAR(50) NOT NULL,
  state VARCHAR(50) NOT NULL,
  city VARCHAR(80) NOT NULL,
  sales_method VARCHAR(30) NOT NULL,
  price_per_unit DECIMAL(10,2) NOT NULL,
  units_sold INT NOT NULL,
  total_sales DECIMAL(12,2) NOT NULL,
  operating_profit DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (sale_id),

  CONSTRAINT fk_fact_retailer
    FOREIGN KEY (retailer_id) REFERENCES dim_retailer(retailer_id),

  CONSTRAINT fk_fact_product
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

/* -------------------------------
   3) LOAD DIMENSIONS FROM RAW
   ------------------------------- */

/* Load retailers (ID + name) */
INSERT INTO dim_retailer (retailer_id, retailer_name)
SELECT DISTINCT
  CAST(`Retailer ID` AS UNSIGNED) AS retailer_id,
  TRIM(`Retailer`) AS retailer_name
FROM data_sales_raw
WHERE `Retailer ID` IS NOT NULL
  AND `Retailer` IS NOT NULL;

/* Load products */
INSERT INTO dim_product (product_name)
SELECT DISTINCT
  TRIM(`Product`) AS product_name
FROM data_sales_raw
WHERE `Product` IS NOT NULL;

/* -------------------------------
   4) LOAD FACT TABLE FROM RAW
   ------------------------------- */

INSERT INTO fact_sales (
  invoice_date, retailer_id, product_id,
  region, state, city, sales_method,
  price_per_unit, units_sold, total_sales, operating_profit
)
SELECT
  STR_TO_DATE(`Invoice Date`, '%m/%d/%Y') AS invoice_date,
  CAST(r.`Retailer ID` AS UNSIGNED) AS retailer_id,
  p.product_id,
  TRIM(r.`Region`) AS region,
  TRIM(r.`State`) AS state,
  TRIM(r.`City`) AS city,
  TRIM(r.`Sales Method`) AS sales_method,

  /* Remove $ and commas if they exist, then cast */
  CAST(REPLACE(REPLACE(r.`Price per Unit`, '$', ''), ',', '') AS DECIMAL(10,2)) AS price_per_unit,
  CAST(r.`Units Sold` AS SIGNED) AS units_sold,
  CAST(REPLACE(REPLACE(r.`Total Sales`, '$', ''), ',', '') AS DECIMAL(12,2)) AS total_sales,
  CAST(REPLACE(REPLACE(r.`Operating Profit`, '$', ''), ',', '') AS DECIMAL(12,2)) AS operating_profit
FROM data_sales_raw r
JOIN dim_product p
  ON p.product_name = TRIM(r.`Product`)
WHERE r.`Invoice Date` IS NOT NULL
  AND r.`Retailer ID` IS NOT NULL
  AND r.`Product` IS NOT NULL;

/* -------------------------------
   5) INDEXES FOR PERFORMANCE
   ------------------------------- */

CREATE INDEX idx_fact_invoice_date ON fact_sales(invoice_date);
CREATE INDEX idx_fact_retailer     ON fact_sales(retailer_id);
CREATE INDEX idx_fact_product      ON fact_sales(product_id);
CREATE INDEX idx_fact_salesmethod  ON fact_sales(sales_method);
CREATE INDEX idx_fact_region       ON fact_sales(region);


