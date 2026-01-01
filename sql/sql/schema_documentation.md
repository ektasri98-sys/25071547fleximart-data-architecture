# Task 1.2 – Database Schema Documentation

## 1. Entity-Relationship Description

### ENTITY: customers
**Purpose:** Stores customer personal and registration information.

**Attributes:**
- customer_id: Unique identifier for each customer (Primary Key)
- first_name: Customer’s first name
- last_name: Customer’s last name
- email: Unique email address of the customer
- phone: Contact phone number
- city: City where the customer resides
- registration_date: Date when the customer registered

**Relationships:**
- One customer can place many orders (1:M relationship with orders table)

---

### ENTITY: products
**Purpose:** Stores product catalog and inventory details.

**Attributes:**
- product_id: Unique identifier for each product (Primary Key)
- product_name: Name of the product
- category: Product category (Electronics, Fashion, Groceries, etc.)
- price: Selling price of the product
- stock_quantity: Available inventory count

**Relationships:**
- One product can appear in many order items (1:M relationship with order_items table)

---

### ENTITY: orders
**Purpose:** Stores customer order summary information.

**Attributes:**
- order_id: Unique identifier for each order (Primary Key)
- customer_id: Identifier of the customer who placed the order (Foreign Key)
- order_date: Date when the order was placed
- total_amount: Total value of the order
- status: Current status of the order (Completed, Pending, Cancelled)

**Relationships:**
- Many orders belong to one customer (M:1 with customers)
- One order can contain many order items (1:M with order_items)

---

### ENTITY: order_items
**Purpose:** Stores individual product-level details for each order.

**Attributes:**
- order_item_id: Unique identifier for each order item (Primary Key)
- order_id: Identifier of the related order (Foreign Key)
- product_id: Identifier of the purchased product (Foreign Key)
- quantity: Number of units purchased
- unit_price: Price per unit at time of purchase
- subtotal: Calculated amount (quantity × unit_price)

**Relationships:**
- Many order items belong to one order (M:1 with orders)
- Many order items reference one product (M:1 with products)

---

## 2. Normalization Explanation (3NF)

The database schema is designed following Third Normal Form (3NF) principles to ensure data integrity and eliminate redundancy. Each table represents a single entity and all attributes within a table are fully dependent on the primary key.

In the customers table, customer_id uniquely determines all customer attributes such as name, email, phone, city, and registration date. There are no partial or transitive dependencies, ensuring compliance with 3NF.

The products table stores only product-related attributes, all of which depend solely on product_id. Category and pricing information are kept within this table to avoid duplication across orders.

The orders table separates order-level information from customer and product details. Attributes such as order_date, total_amount, and status depend entirely on order_id, while customer_id is maintained as a foreign key to preserve relationships without duplication.

The order_items table resolves the many-to-many relationship between orders and products. It ensures that quantity and pricing details are stored only once per order-product combination.

This design prevents update anomalies by isolating changes to a single table, avoids insertion anomalies by allowing independent entity creation, and eliminates deletion anomalies by preserving related records through foreign key constraints.

---

## 3. Sample Data Representation

### Customers (Sample)
| customer_id | first_name | last_name | email                  | city       |
|------------|------------|-----------|------------------------|------------|
| 1          | Rahul      | Sharma    | rahul.sharma@gmail.com | Bangalore  |
| 2          | Priya      | Patel     | priya.patel@yahoo.com  | Mumbai     |

### Products (Sample)
| product_id | product_name        | category     | price   |
|-----------|---------------------|--------------|---------|
| 1         | Samsung Galaxy S21  | Electronics  | 45999.00|
| 2         | Nike Running Shoes  | Fashion      | 3499.00 |

### Orders (Sample)
| order_id | customer_id | order_date | total_amount | status    |
|---------|-------------|------------|--------------|-----------|
| 1       | 1           | 2024-01-15 | 45999.00     | Completed |
| 2       | 2           | 2024-01-16 | 5998.00      | Completed |

### Order Items (Sample)
| order_item_id | order_id | product_id | quantity | subtotal |
|--------------|----------|------------|----------|----------|
| 1            | 1        | 1          | 1        | 45999.00 |
| 2            | 2        | 2          | 2        | 6998.00  |
