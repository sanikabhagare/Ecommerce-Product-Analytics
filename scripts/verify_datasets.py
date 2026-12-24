
from pathlib import Path
import pandas as pd

# Project location
ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data" / "raw"

# Load all datasets
files = {
    "customers": "customers.csv",
    "products": "products.csv",
    "orders": "orders.csv",
    "order_details": "order_details.csv",
    "website_events": "website_events.csv",
    "cart_activity": "cart_activity.csv",
    "product_reviews": "product_reviews.csv",
    "returns": "returns.csv"
}

df = {}

print("\nECOMMERCE DATASET VALIDATION")
print("=" * 55)

for name, filename in files.items():
    path = DATA / filename

    if not path.exists():
        raise FileNotFoundError(f"Missing file: {filename}")

    df[name] = pd.read_csv(path)

    print(
        f"{filename:<25} "
        f"{len(df[name]):>6,} rows | "
        f"{len(df[name].columns)} columns"
    )

# Check primary keys
primary_keys = {
    "customers": "customer_id",
    "products": "product_id",
    "orders": "order_id",
    "order_details": "order_item_id",
    "website_events": "event_id",
    "cart_activity": "cart_event_id",
    "product_reviews": "review_id",
    "returns": "return_id"
}

print("\nPRIMARY KEY VALIDATION")
print("-" * 55)

for table, key in primary_keys.items():
    duplicate_count = df[table][key].duplicated().sum()

    print(f"{table:<20} Duplicate keys: {duplicate_count}")

# Check foreign keys
relationships = [
    ("orders", "customer_id", "customers", "customer_id"),
    ("order_details", "order_id", "orders", "order_id"),
    ("order_details", "product_id", "products", "product_id"),
    ("website_events", "customer_id", "customers", "customer_id"),
    ("website_events", "product_id", "products", "product_id"),
    ("cart_activity", "customer_id", "customers", "customer_id"),
    ("cart_activity", "product_id", "products", "product_id"),
    ("product_reviews", "customer_id", "customers", "customer_id"),
    ("product_reviews", "product_id", "products", "product_id"),
    ("returns", "order_id", "orders", "order_id"),
    ("returns", "product_id", "products", "product_id"),
    ("returns", "order_item_id", "order_details", "order_item_id")
]

print("\nFOREIGN KEY VALIDATION")
print("-" * 55)

for child, child_col, parent, parent_col in relationships:
    invalid = ~df[child][child_col].isin(df[parent][parent_col])
    count = invalid.sum()

    status = "PASS" if count == 0 else "FAIL"

    print(
        f"{status}: {child}.{child_col} -> "
        f"{parent}.{parent_col} | Invalid: {count}"
    )

# Check product pricing
print("\nBUSINESS RULE VALIDATION")
print("-" * 55)

products = df["products"]

invalid_cost = (
    products["cost_price"] > products["unit_price"]
).sum()

print(f"Products with cost above selling price: {invalid_cost}")

# Check order totals
orders = df["orders"]

invalid_totals = (
    orders["order_total"] <
    (orders["shipping_fee"] + orders["tax_amount"])
).sum()

print(f"Invalid order totals: {invalid_totals}")

# Check return quantities
returns = df["returns"]

print(f"Returns with zero/negative quantity: "
      f"{(returns['quantity_returned'] <= 0).sum()}")

print("\nVALIDATION COMPLETED")
print("=" * 55)
