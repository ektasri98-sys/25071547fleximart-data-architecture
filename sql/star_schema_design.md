# Task 3.1: Star Schema Design Documentation

## Section 1: Schema Overview

FlexiMart uses a star schema to analyze historical sales data efficiently.  
The central fact table is **fact_sales**, which records sales transactions at the product line-item level.  
Each row represents one product sold in one order.

### Fact Table: fact_sales
**Grain:** One row per product per order line item  
**Business Process:** Sales transactions  

**Measures:**
- quantity_sold: Number of units sold
- unit_price: Price per unit at the time of sale
- discount_amount: Discount applied on the item
- total_amount: Final sales amount (quantity × unit_price − discount)

**Foreign Keys:**
- date_key → dim_date
- product_key → dim_product
- customer_key → dim_customer

### Dimension Table: dim_date
Stores time-related information for trend analysis.
Attributes include date, day, month, month_name, quarter, year, and weekend flag.

### Dimension Table: dim_product
Stores product details such as product name, category, and brand.
This dimension allows analysis by product and category.

### Dimension Table: dim_customer
Stores customer-related details such as customer name, city, and region.
This dimension supports customer-level and location-based analysis.

---

## Section 2: Design Decisions

The star schema is designed at the transaction line-item level to provide maximum analytical flexibility.  
This granularity allows detailed analysis such as daily sales, product-wise revenue, and customer purchase behavior.

Surrogate keys are used instead of natural keys to improve performance and ensure consistency.  
Natural keys like customer_id or product_id may change over time, whereas surrogate keys remain stable.

This design supports drill-down and roll-up operations easily.  
For example, sales can be rolled up from daily to monthly or yearly levels using the date dimension.  
Similarly, analysis can be performed from category-level down to individual products.

---

## Section 3: Sample Data Flow

**Source Transaction:**  
Order #101, Customer "John Doe", Product "Laptop", Quantity 2, Price 50000  

**Data Warehouse Representation:**

fact_sales:
- date_key: 20240115
- product_key: 5
- customer_key: 12
- quantity_sold: 2
- unit_price: 50000
- total_amount: 100000

dim_date:
- date_key: 20240115
- full_date: 2024-01-15
- month: 1
- quarter: Q1
- year: 2024

dim_product:
- product_key: 5
- product_name: Laptop
- category: Electronics

dim_customer:
- customer_key: 12
- customer_name: John Doe
- city: Mumbai
