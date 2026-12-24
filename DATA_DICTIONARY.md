# E-commerce Product Analytics – Data Dictionary

## Project Overview
This project analyzes e-commerce business data to understand customer behavior, product performance, sales trends, website engagement, cart activity, customer reviews, and product returns.

The project contains 8 datasets.


## 1. Customers Dataset
**File:** `customers.csv`

| Column | Data Type | Description |
|---|---|---|
| customer_id | Integer | Unique customer identifier (Primary Key) |
| first_name | String | Customer's first name |
| last_name | String | Customer's last name |
| email | String | Customer's email address |
| signup_date | Date | Date when the customer registered |
| city | String | Customer's city |
| state | String | Customer's state |
| country | String | Customer's country |
| acquisition_channel | String | Channel through which the customer was acquired |
| customer_segment | String | Customer category or group |



## 2. Products Dataset
**File:** `products.csv`

| Column | Data Type | Description |
|---|---|---|
| product_id | Integer | Unique product identifier (Primary Key) |
| product_name | String | Name of the product |
| category | String | Category to which the product belongs |
| brand | String | Brand or manufacturer of the product |
| unit_price | Decimal | Selling price of one product |
| cost_price | Decimal | Cost price of one product |
| launch_date | Date | Date when the product was launched |
| stock_quantity | Integer | Available quantity of the product in stock |
| is_active | Boolean | Indicates whether the product is currently active |



## 3. Orders Dataset
**File:** `orders.csv`

| Column | Data Type | Description |
|---|---|---|
| order_id | Integer | Unique order identifier (Primary Key) |
| customer_id | Integer | Customer who placed the order (Foreign Key) |
| session_id | String | Website session associated with the order |
| order_timestamp | Datetime | Date and time when the order was placed |
| order_status | String | Current status of the order |
| payment_method | String | Payment method used by the customer |
| shipping_method | String | Shipping or delivery method selected |
| shipping_fee | Decimal | Delivery charges applied to the order |
| tax_amount | Decimal | Tax amount charged on the order |
| order_total | Decimal | Total amount of the order |
| traffic_source | String | Marketing or traffic channel through which the customer arrived |
| device_type | String | Device used by the customer to place the order |



## 4. Order Details Dataset
**File:** `order_details.csv`

| Column | Data Type | Description |
|---|---|---|
| order_item_id | Integer | Unique order item identifier (Primary Key) |
| order_id | Integer | Related order identifier (Foreign Key) |
| product_id | Integer | Related product identifier (Foreign Key) |
| quantity | Integer | Number of product units purchased |
| unit_price | Decimal | Price of one product unit |
| discount_pct | Decimal | Discount percentage applied to the product |
| line_total | Decimal | Total price for the order item after discount |



## 5. Website Events Dataset
**File:** `website_events.csv`

| Column | Data Type | Description |
|---|---|---|
| event_id | Integer | Unique website event identifier (Primary Key) |
| session_id | String | Website browsing session identifier |
| customer_id | Integer | Related customer identifier (Foreign Key) |
| event_timestamp | Datetime | Date and time when the website activity occurred |
| event_type | String | Type of activity performed by the customer |
| product_id | Integer | Related product identifier (Foreign Key) |
| device_type | String | Device used by the customer |
| traffic_source | String | Source through which the customer visited the website |



## 6. Cart Activity Dataset
**File:** `cart_activity.csv`

| Column | Data Type | Description |
|---|---|---|
| cart_event_id | Integer | Unique cart activity identifier (Primary Key) |
| session_id | String | Website session identifier |
| customer_id | Integer | Related customer identifier (Foreign Key) |
| product_id | Integer | Related product identifier (Foreign Key) |
| event_timestamp | Datetime | Date and time when the cart activity occurred |
| quantity | Integer | Number of product units involved in the cart activity |
| cart_status | String | Status or type of cart activity |



## 7. Product Reviews Dataset
**File:** `product_reviews.csv`

| Column | Data Type | Description |
|---|---|---|
| review_id | Integer | Unique review identifier (Primary Key) |
| customer_id | Integer | Related customer identifier (Foreign Key) |
| product_id | Integer | Related product identifier (Foreign Key) |
| review_date | Date | Date when the customer submitted the review |
| rating | Integer | Customer rating given to the product |
| review_text | String | Written feedback or comments from the customer |



## 8. Returns Dataset
**File:** `returns.csv`

| Column | Data Type | Description |
|---|---|---|
| return_id | Integer | Unique return identifier (Primary Key) |
| order_id | Integer | Related order identifier (Foreign Key) |
| order_item_id | Integer | Related order item identifier (Foreign Key) |
| product_id | Integer | Related product identifier (Foreign Key) |
| return_date | Date | Date when the product was returned |
| return_reason | String | Reason provided for returning the product |
| quantity_returned | Integer | Number of product units returned |
| refund_amount | Decimal | Amount refunded to the customer |
| return_status | String | Current status of the return |


## Dataset Relationships

- Customers → Orders
- Orders → Order Details
- Products → Order Details
- Customers → Website Events
- Products → Website Events
- Customers → Cart Activity
- Products → Cart Activity
- Customers → Product Reviews
- Products → Product Reviews
- Orders → Returns
- Products → Returns
- Order Details → Returns


**Note:** This data dictionary documents all 8 datasets, including their column names, data types, descriptions, primary keys, and foreign keys. Data types are documented based on the expected structure and should be verified against the actual CSV files.
