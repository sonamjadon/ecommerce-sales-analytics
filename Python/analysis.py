import pandas as pd
import matplotlib.pyplot as plt

# LOAD CSV FILES

customers = pd.read_csv(r"C:\Users\hp\Downloads\archive (1)\olist_customers_dataset.csv")
orders = pd.read_csv(r"C:\Users\hp\Downloads\archive (1)\olist_orders_dataset.csv")
order_items = pd.read_csv(r"C:\Users\hp\Downloads\archive (1)\olist_order_items_dataset.csv")
payments = pd.read_csv(r"C:\Users\hp\Downloads\archive (1)\olist_order_payments_dataset.csv")
products = pd.read_csv(r"C:\Users\hp\Downloads\archive (1)\olist_products_dataset.csv")

# SHOW FIRST 5 ROWS

print(customers.head())
print(orders.head())

# CHECK NULL VALUES

print(orders.isnull().sum())

# REMOVE DUPLICATES

orders.drop_duplicates(inplace=True)

# CONVERT DATE COLUMN

orders['order_purchase_timestamp'] = pd.to_datetime(
    orders['order_purchase_timestamp']
)

# CREATE MONTH COLUMN

orders['month_year'] = orders['order_purchase_timestamp'].dt.to_period('M')

# MONTHLY ORDER TREND

monthly_orders = orders.groupby('month_year').size()

print(monthly_orders)

# CREATE CHART

monthly_orders.plot(figsize=(12,5))

plt.title("Monthly Orders Trend")
plt.xlabel("Month")
plt.ylabel("Total Orders")

plt.xticks(rotation=45)

plt.show()
# TOP PRODUCT CATEGORIES

top_categories = products['product_category_name'].value_counts().head(10)

print(top_categories)

top_categories.plot(kind='bar', figsize=(10,5))

plt.title("Top Product Categories")
plt.xlabel("Category")
plt.ylabel("Count")

plt.xticks(rotation=45)

plt.show()
# PAYMENT TYPE ANALYSIS

payment_counts = payments['payment_type'].value_counts()

print(payment_counts)

payment_counts.plot(kind='bar', figsize=(8,5))

plt.title("Payment Type Analysis")
plt.xlabel("Payment Type")
plt.ylabel("Count")

plt.xticks(rotation=45)

plt.show()