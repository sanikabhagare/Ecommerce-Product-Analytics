
"""
E-commerce Product Analytics Portfolio Project
Module 1: Synthetic Dataset Generation

Run from project root:
python scripts/generate_datasets.py

Output:
data/raw/
"""

from pathlib import Path
import random
import numpy as np
import pandas as pd

# --------------------------------------------------
# 1. PROJECT CONFIGURATION
# --------------------------------------------------

random.seed(42)
np.random.seed(42)

PROJECT_ROOT = Path(__file__).resolve().parent.parent
OUTPUT_DIR = PROJECT_ROOT / "data" / "raw"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

START_DATE = pd.Timestamp("2025-12-01")
END_DATE = pd.Timestamp("2026-11-30")

def random_date(start, end):
    days = (end - start).days
    return start + pd.Timedelta(days=random.randint(0, days))


# --------------------------------------------------
# 2. CUSTOMERS DATASET
# --------------------------------------------------

customer_ids = [f"CUST{i:05d}" for i in range(1, 601)]

cities = [
    "Mumbai", "Pune", "Bengaluru", "Delhi",
    "Hyderabad", "Chennai", "Satara",
    "Nashik", "Nagpur", "Ahmedabad"
]

state_mapping = {
    "Mumbai": "Maharashtra",
    "Pune": "Maharashtra",
    "Bengaluru": "Karnataka",
    "Delhi": "Delhi",
    "Hyderabad": "Telangana",
    "Chennai": "Tamil Nadu",
    "Satara": "Maharashtra",
    "Nashik": "Maharashtra",
    "Nagpur": "Maharashtra",
    "Ahmedabad": "Gujarat"
}

first_names = [
    "Aarav", "Vivaan", "Aditya", "Ishita",
    "Ananya", "Riya", "Kabir", "Meera",
    "Arjun", "Sara"
]

last_names = [
    "Sharma", "Patil", "Iyer", "Khan",
    "Deshmukh", "Gupta", "Joshi",
    "Reddy", "Kulkarni", "Mehta"
]

customers = []

for i, customer_id in enumerate(customer_ids):
    city = random.choice(cities)

    customers.append({
        "customer_id": customer_id,
        "first_name": random.choice(first_names),
        "last_name": random.choice(last_names),
        "email": f"customer{i+1:05d}@example.com",
        "signup_date": random_date(
            START_DATE - pd.Timedelta(days=365),
            START_DATE
        ),
        "city": city,
        "state": state_mapping[city],
        "country": "India",
        "acquisition_channel": random.choice([
            "Organic Search", "Paid Search",
            "Social Media", "Referral", "Email"
        ]),
        "customer_segment": random.choice([
            "New", "Returning", "Loyal"
        ])
    })

customers_df = pd.DataFrame(customers)


# --------------------------------------------------
# 3. PRODUCTS DATASET
# --------------------------------------------------

categories = {
    "Electronics": [
        "Smartphone", "Headphones", "Laptop",
        "Smartwatch", "Tablet"
    ],
    "Fashion": [
        "T-Shirt", "Jeans", "Sneakers",
        "Dress", "Backpack"
    ],
    "Home & Kitchen": [
        "Mixer Grinder", "Cookware Set",
        "Bedsheet", "Vacuum Cleaner", "Coffee Maker"
    ],
    "Beauty": [
        "Face Wash", "Moisturizer", "Perfume",
        "Sunscreen", "Hair Dryer"
    ],
    "Sports": [
        "Yoga Mat", "Running Shoes", "Dumbbells",
        "Fitness Band", "Cricket Kit"
    ]
}


products = []

for i in range(1, 81):
    category = list(categories.keys())[(i - 1) // 16]

    # Generate selling price once
    unit_price = round(random.uniform(300, 50000), 2)

    # Cost is always 48% to 78% of selling price
    cost_price = round(
        unit_price * random.uniform(0.48, 0.78), 2
    )

    products.append({
        "product_id": f"PROD{i:04d}",
        "product_name": (
            f"{random.choice(categories[category])} Model {i:02d}"
        ),
        "category": category,
        "brand": random.choice([
            "Nova", "Aster", "UrbanNest",
            "Vivid", "CorePlus", "Everyday Co."
        ]),
        "unit_price": unit_price,
        "cost_price": cost_price,
        "launch_date": random_date(
            START_DATE - pd.Timedelta(days=900),
            START_DATE
        ),
        "stock_quantity": random.randint(0, 500),
        "is_active": random.choice([True, True, True, False])
    })

products_df = pd.DataFrame(products)

product_ids = products_df["product_id"].tolist()


# --------------------------------------------------
# 4. WEBSITE EVENTS AND CART ACTIVITY
# --------------------------------------------------

events = []
cart_activity = []
sessions = []

event_counter = 1
cart_counter = 1

for i in range(1, 4501):

    session_id = f"SESS{i:06d}"
    customer_id = random.choice(customer_ids)
    product_id = random.choice(product_ids)

    session_date = random_date(START_DATE, END_DATE)
    device = random.choice(["Mobile", "Desktop", "Tablet"])
    source = random.choice([
        "Organic Search", "Paid Search",
        "Social Media", "Direct", "Referral", "Email"
    ])

    viewed_at = session_date + pd.Timedelta(
        minutes=random.randint(0, 600)
    )

    events.append({
        "event_id": f"EVT{event_counter:07d}",
        "session_id": session_id,
        "customer_id": customer_id,
        "event_timestamp": viewed_at,
        "event_type": "product_view",
        "product_id": product_id,
        "device_type": device,
        "traffic_source": source
    })

    event_counter += 1

    if random.random() < 0.36:

        added_at = viewed_at + pd.Timedelta(
            minutes=random.randint(1, 20)
        )

        events.append({
            "event_id": f"EVT{event_counter:07d}",
            "session_id": session_id,
            "customer_id": customer_id,
            "event_timestamp": added_at,
            "event_type": "add_to_cart",
            "product_id": product_id,
            "device_type": device,
            "traffic_source": source
        })

        event_counter += 1

        cart_status = "abandoned"

        if random.random() < 0.68:

            events.append({
                "event_id": f"EVT{event_counter:07d}",
                "session_id": session_id,
                "customer_id": customer_id,
                "event_timestamp": added_at + pd.Timedelta(minutes=5),
                "event_type": "checkout_started",
                "product_id": product_id,
                "device_type": device,
                "traffic_source": source
            })

            event_counter += 1

            if random.random() < 0.76:

                purchased_at = added_at + pd.Timedelta(minutes=10)

                events.append({
                    "event_id": f"EVT{event_counter:07d}",
                    "session_id": session_id,
                    "customer_id": customer_id,
                    "event_timestamp": purchased_at,
                    "event_type": "purchase",
                    "product_id": product_id,
                    "device_type": device,
                    "traffic_source": source
                })

                event_counter += 1
                cart_status = "checkout"

                sessions.append({
                    "session_id": session_id,
                    "customer_id": customer_id,
                    "product_id": product_id,
                    "order_timestamp": purchased_at,
                    "traffic_source": source,
                    "device_type": device
                })

        cart_activity.append({
            "cart_event_id": f"CART{cart_counter:07d}",
            "session_id": session_id,
            "customer_id": customer_id,
            "product_id": product_id,
            "event_timestamp": added_at,
            "quantity": 1,
            "cart_status": cart_status
        })

        cart_counter += 1


website_events_df = pd.DataFrame(events)
cart_activity_df = pd.DataFrame(cart_activity)


# --------------------------------------------------
# 5. ORDERS AND ORDER DETAILS
# --------------------------------------------------

orders = []
order_details = []

order_counter = 1
item_counter = 1

product_price = products_df.set_index(
    "product_id"
)["unit_price"].to_dict()

for session in sessions:

    order_id = f"ORD{order_counter:06d}"

    subtotal = 0

    number_of_products = random.choices(
        [1, 2, 3], weights=[66, 27, 7]
    )[0]

    selected_products = [session["product_id"]]

    while len(selected_products) < number_of_products:
        new_product = random.choice(product_ids)

        if new_product not in selected_products:
            selected_products.append(new_product)

    for product_id in selected_products:

        quantity = random.choices(
            [1, 2], weights=[90, 10]
        )[0]

        price = product_price[product_id]

        discount = random.choice([0, 0.05, 0.10, 0.15])

        line_total = round(
            quantity * price * (1 - discount), 2
        )

        subtotal += line_total

        order_details.append({
            "order_item_id": f"ITEM{item_counter:07d}",
            "order_id": order_id,
            "product_id": product_id,
            "quantity": quantity,
            "unit_price": price,
            "discount_pct": discount,
            "line_total": line_total
        })

        item_counter += 1

    shipping_fee = 0 if subtotal >= 999 else 49
    tax_amount = round(subtotal * 0.05, 2)

    order_total = round(
        subtotal + shipping_fee + tax_amount, 2
    )

    orders.append({
        "order_id": order_id,
        "customer_id": session["customer_id"],
        "session_id": session["session_id"],
        "order_timestamp": session["order_timestamp"],
        "order_status": random.choices(
            ["Delivered", "Cancelled", "Processing"],
            weights=[91, 5, 4]
        )[0],
        "payment_method": random.choice([
            "UPI", "Credit Card", "Debit Card",
            "Net Banking", "Cash on Delivery"
        ]),
        "shipping_method": (
            "Free" if shipping_fee == 0 else "Standard"
        ),
        "shipping_fee": shipping_fee,
        "tax_amount": tax_amount,
        "order_total": order_total,
        "traffic_source": session["traffic_source"],
        "device_type": session["device_type"]
    })

    order_counter += 1


orders_df = pd.DataFrame(orders)
order_details_df = pd.DataFrame(order_details)


# --------------------------------------------------
# 6. PRODUCT REVIEWS
# --------------------------------------------------

reviews = []

for i in range(1, 701):

    reviews.append({
        "review_id": f"REV{i:06d}",
        "customer_id": random.choice(customer_ids),
        "product_id": random.choice(product_ids),
        "review_date": random_date(START_DATE, END_DATE),
        "rating": random.choices(
            [1, 2, 3, 4, 5],
            weights=[6, 9, 18, 34, 33]
        )[0],
        "review_text": random.choice([
            "Good value for money",
            "Quality is okay",
            "Exactly as expected",
            "Could be improved",
            "Fast delivery",
            "Not as described"
        ])
    })

reviews_df = pd.DataFrame(reviews)


# --------------------------------------------------
# 7. RETURNS
# --------------------------------------------------

returns = []

delivered_orders = set(
    orders_df.loc[
        orders_df["order_status"] == "Delivered",
        "order_id"
    ]
)

delivered_items = order_details_df[
    order_details_df["order_id"].isin(delivered_orders)
]

order_date_lookup = orders_df.set_index(
    "order_id"
)["order_timestamp"].to_dict()

for _, item in delivered_items.iterrows():

    if random.random() < 0.075:

        return_date = (
            pd.Timestamp(order_date_lookup[item["order_id"]])
            + pd.Timedelta(days=random.randint(2, 25))
        )

        returns.append({
            "return_id": f"RET{len(returns)+1:06d}",
            "order_id": item["order_id"],
            "order_item_id": item["order_item_id"],
            "product_id": item["product_id"],
            "return_date": return_date,
            "return_reason": random.choice([
                "Damaged", "Wrong size/fit",
                "Not as described", "Changed mind",
                "Defective"
            ]),
            "quantity_returned": item["quantity"],
            "refund_amount": item["line_total"],
            "return_status": random.choice([
                "Refunded", "Replacement",
                "Return approved"
            ])
        })

returns_df = pd.DataFrame(returns)


# --------------------------------------------------
# 8. EXPORT ALL DATASETS
# --------------------------------------------------

datasets = {
    "customers.csv": customers_df,
    "products.csv": products_df,
    "orders.csv": orders_df,
    "order_details.csv": order_details_df,
    "website_events.csv": website_events_df,
    "cart_activity.csv": cart_activity_df,
    "product_reviews.csv": reviews_df,
    "returns.csv": returns_df
}

print("\nGenerating E-commerce Analytics Datasets...")
print("-" * 55)

for filename, dataframe in datasets.items():

    filepath = OUTPUT_DIR / filename

    dataframe.to_csv(filepath, index=False)

    print(
        f"{filename:<25} "
        f"{len(dataframe):>6,} rows"
    )

print("-" * 55)
print("SUCCESS: All datasets generated!")
print(f"Dataset location: {OUTPUT_DIR}")
