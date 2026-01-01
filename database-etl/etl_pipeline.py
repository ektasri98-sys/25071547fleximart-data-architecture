import pandas as pd

print("===== ETL TASK 1.1 STARTED =====")

# ----------------------
# CUSTOMERS
# ----------------------
customers = pd.read_csv("data/customers_raw.csv")
print("Customers raw:", len(customers))

customers = customers.drop_duplicates(subset="customer_id")
customers["email"] = customers["email"].fillna("not_provided")
customers["phone"] = customers["phone"].astype(str).str.replace(r"\D", "", regex=True)
customers["city"] = customers["city"].str.title().str.strip()
customers["registration_date"] = pd.to_datetime(
    customers["registration_date"], errors="coerce", dayfirst=True
)

print("Customers cleaned:", len(customers))

# ----------------------
# PRODUCTS
# ----------------------
products = pd.read_csv("data/products_raw.csv")
print("Products raw:", len(products))

products["category"] = products["category"].str.title().str.strip()
products["price"] = products["price"].fillna(0)
products["stock_quantity"] = products["stock_quantity"].fillna(0)
products["product_name"] = products["product_name"].str.strip()

print("Products cleaned:", len(products))

# ----------------------
# SALES
# ----------------------
sales = pd.read_csv("data/sales_raw.csv")
print("Sales raw:", len(sales))

sales = sales.drop_duplicates(subset="transaction_id")
sales = sales.dropna(subset=["customer_id", "product_id"])
sales["transaction_date"] = pd.to_datetime(
    sales["transaction_date"], errors="coerce", dayfirst=True
)

print("Sales cleaned:", len(sales))

print("===== ETL TASK 1.1 COMPLETED =====")
