-- 1. Overall Sales Performance

SELECT
    COUNT(order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(order_total) AS total_revenue,
    AVG(order_total) AS average_order_value
FROM orders
WHERE order_status = 'Delivered';


-- 2. Monthly Sales Performance

SELECT
    TO_CHAR(order_timestamp, 'YYYY-MM') AS sales_month,
    COUNT(order_id) AS total_orders,
    SUM(order_total) AS monthly_revenue,
    ROUND(AVG(order_total), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY TO_CHAR(order_timestamp, 'YYYY-MM')
ORDER BY sales_month;


-- 3. Product Category Performance

SELECT
    p.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity) AS total_units_sold,
    ROUND(SUM(od.line_total), 2) AS total_revenue
FROM order_details od
JOIN orders o
    ON od.order_id = o.order_id
JOIN products p
    ON od.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 4. Top 10 Best-Selling Products

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(od.quantity) AS total_units_sold,
    ROUND(SUM(od.line_total), 2) AS total_revenue
FROM order_details od
JOIN orders o
    ON od.order_id = o.order_id
JOIN products p
    ON od.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_revenue DESC
LIMIT 10;

-- 5. Top 10 Customers by Revenue

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_total), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Customer Segment Performance

SELECT
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_total), 2) AS total_revenue,
    ROUND(AVG(o.order_total), 2) AS average_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- 7. Payment Method Analysis

SELECT
    payment_method,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_total), 2) AS total_revenue,
    ROUND(AVG(order_total), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 8. Traffic Source Analysis

SELECT
    traffic_source,
    COUNT(order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(order_total), 2) AS total_revenue,
    ROUND(AVG(order_total), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY traffic_source
ORDER BY total_revenue DESC;

-- 9. Order Status Analysis

SELECT
    order_status,
    COUNT(order_id) AS total_orders,
    ROUND(
        COUNT(order_id) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS order_percentage,
    ROUND(SUM(order_total), 2) AS total_order_value
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 10. Shipping Method Analysis

SELECT
    shipping_method,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_total), 2) AS total_revenue,
    ROUND(AVG(shipping_fee), 2) AS average_shipping_fee
FROM orders
WHERE order_status = 'Delivered'
GROUP BY shipping_method
ORDER BY total_orders DESC;

-- 11. Monthly Customer Acquisition

SELECT
    TO_CHAR(signup_date, 'YYYY-MM') AS signup_month,
    COUNT(customer_id) AS new_customers
FROM customers
GROUP BY TO_CHAR(signup_date, 'YYYY-MM')
ORDER BY signup_month;



-- 12. Customer Acquisition Channel Analysis

SELECT
    acquisition_channel,
    COUNT(customer_id) AS total_customers,
    ROUND(
        COUNT(customer_id) * 100.0 /
        (SELECT COUNT(*) FROM customers),
        2
    ) AS customer_percentage
FROM customers
GROUP BY acquisition_channel
ORDER BY total_customers DESC;


-- 13. Repeat vs One-Time Customers

SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
) AS customer_orders
GROUP BY customer_type
ORDER BY total_customers DESC;

-- 14. Average Orders per Customer

SELECT
    COUNT(order_id) AS total_delivered_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(
        COUNT(order_id) * 1.0 /
        COUNT(DISTINCT customer_id),
        2
    ) AS average_orders_per_customer
FROM orders
WHERE order_status = 'Delivered';

-- 15. Product Category Gross Profit Analysis

SELECT
    p.category,
    SUM(od.quantity) AS total_units_sold,

    ROUND(SUM(od.line_total), 2) AS total_revenue,

    ROUND(
        SUM(od.quantity * p.cost_price),
        2
    ) AS total_cost,

    ROUND(
        SUM(od.line_total) -
        SUM(od.quantity * p.cost_price),
        2
    ) AS estimated_gross_profit

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

JOIN products p
    ON od.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY p.category

ORDER BY estimated_gross_profit DESC;

-- 16. Product Category Gross Profit Margin Analysis

SELECT
    p.category,

    ROUND(SUM(od.line_total), 2) AS total_revenue,

    ROUND(
        SUM(od.line_total) -
        SUM(od.quantity * p.cost_price),
        2
    ) AS estimated_gross_profit,

    ROUND(
        (
            SUM(od.line_total) -
            SUM(od.quantity * p.cost_price)
        ) * 100.0 /
        NULLIF(SUM(od.line_total), 0),
        2
    ) AS gross_profit_margin_percentage

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

JOIN products p
    ON od.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY p.category

ORDER BY gross_profit_margin_percentage DESC;


-- 17. Monthly Revenue and Gross Profit Analysis

SELECT
    TO_CHAR(o.order_timestamp, 'YYYY-MM') AS sales_month,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(od.line_total), 2) AS total_revenue,

    ROUND(
        SUM(od.line_total) -
        SUM(od.quantity * p.cost_price),
        2
    ) AS estimated_gross_profit

FROM orders o

JOIN order_details od
    ON o.order_id = od.order_id

JOIN products p
    ON od.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY TO_CHAR(o.order_timestamp, 'YYYY-MM')

ORDER BY sales_month;

-- 18. Device Type Performance Analysis

SELECT
    device_type,
    COUNT(order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(order_total), 2) AS total_revenue,
    ROUND(AVG(order_total), 2) AS average_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY device_type
ORDER BY total_revenue DESC;


-- 19. Return Reason Analysis

SELECT
    return_reason,
    COUNT(return_id) AS total_returns,
    SUM(quantity_returned) AS total_quantity_returned,
    ROUND(SUM(refund_amount), 2) AS total_refund_amount
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;


-- 20. Return Status Analysis

SELECT
    return_status,
    COUNT(return_id) AS total_returns,
    SUM(quantity_returned) AS total_quantity_returned,
    ROUND(SUM(refund_amount), 2) AS total_refund_amount
FROM returns
GROUP BY return_status
ORDER BY total_returns DESC;


-- 21. Product Category Rating Analysis

SELECT
    p.category,
    COUNT(pr.review_id) AS total_reviews,
    ROUND(AVG(pr.rating), 2) AS average_rating,
    COUNT(
        CASE WHEN pr.rating = 5 THEN 1 END
    ) AS five_star_reviews,
    COUNT(
        CASE WHEN pr.rating <= 2 THEN 1 END
    ) AS low_rating_reviews
FROM product_reviews pr
JOIN products p
    ON pr.product_id = p.product_id
GROUP BY p.category
ORDER BY average_rating DESC;

-- 22. Website Event Analysis

SELECT
    event_type,
    COUNT(event_id) AS total_events,
    COUNT(DISTINCT session_id) AS unique_sessions,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM website_events
GROUP BY event_type
ORDER BY total_events DESC;

-- 23. Website Conversion Funnel Analysis

WITH funnel AS (
    SELECT
        COUNT(DISTINCT CASE
            WHEN event_type = 'product_view'
            THEN session_id
        END) AS product_view_sessions,

        COUNT(DISTINCT CASE
            WHEN event_type = 'add_to_cart'
            THEN session_id
        END) AS add_to_cart_sessions,

        COUNT(DISTINCT CASE
            WHEN event_type = 'checkout_started'
            THEN session_id
        END) AS checkout_sessions,

        COUNT(DISTINCT CASE
            WHEN event_type = 'purchase'
            THEN session_id
        END) AS purchase_sessions
    FROM website_events
)

SELECT
    product_view_sessions,
    add_to_cart_sessions,
    checkout_sessions,
    purchase_sessions,

    ROUND(
        add_to_cart_sessions * 100.0 /
        NULLIF(product_view_sessions, 0), 2
    ) AS view_to_cart_percentage,

    ROUND(
        checkout_sessions * 100.0 /
        NULLIF(add_to_cart_sessions, 0), 2
    ) AS cart_to_checkout_percentage,

    ROUND(
        purchase_sessions * 100.0 /
        NULLIF(checkout_sessions, 0), 2
    ) AS checkout_to_purchase_percentage,

    ROUND(
        purchase_sessions * 100.0 /
        NULLIF(product_view_sessions, 0), 2
    ) AS overall_conversion_percentage

FROM funnel;


-- 24. Cart Abandonment Analysis

SELECT
    cart_status,
    COUNT(cart_event_id) AS total_cart_events,
    SUM(quantity) AS total_quantity,
    ROUND(
        COUNT(cart_event_id) * 100.0 /
        (SELECT COUNT(*) FROM cart_activity),
        2
    ) AS percentage
FROM cart_activity
GROUP BY cart_status
ORDER BY total_cart_events DESC;

-- 25. Traffic Source Website Engagement

SELECT
    traffic_source,
    COUNT(event_id) AS total_events,
    COUNT(DISTINCT session_id) AS unique_sessions,
    COUNT(
        CASE WHEN event_type = 'product_view'
        THEN 1 END
    ) AS product_views,
    COUNT(
        CASE WHEN event_type = 'add_to_cart'
        THEN 1 END
    ) AS add_to_cart_events,
    COUNT(
        CASE WHEN event_type = 'purchase'
        THEN 1 END
    ) AS purchase_events
FROM website_events
GROUP BY traffic_source
ORDER BY total_events DESC;


-- 26. Website Engagement by Device

SELECT
    device_type,
    COUNT(event_id) AS total_events,
    COUNT(DISTINCT session_id) AS unique_sessions,

    COUNT(
        CASE WHEN event_type = 'product_view'
        THEN 1 END
    ) AS product_views,

    COUNT(
        CASE WHEN event_type = 'add_to_cart'
        THEN 1 END
    ) AS add_to_cart_events,

    COUNT(
        CASE WHEN event_type = 'checkout_started'
        THEN 1 END
    ) AS checkout_events,

    COUNT(
        CASE WHEN event_type = 'purchase'
        THEN 1 END
    ) AS purchase_events

FROM website_events
GROUP BY device_type
ORDER BY total_events DESC;

-- 27. Overall Customer Reviews Analysis

SELECT
    COUNT(review_id) AS total_reviews,
    ROUND(AVG(rating), 2) AS average_rating,

    COUNT(
        CASE WHEN rating = 5 THEN 1 END
    ) AS five_star_reviews,

    COUNT(
        CASE WHEN rating = 4 THEN 1 END
    ) AS four_star_reviews,

    COUNT(
        CASE WHEN rating = 3 THEN 1 END
    ) AS three_star_reviews,

    COUNT(
        CASE WHEN rating <= 2 THEN 1 END
    ) AS low_rating_reviews

FROM product_reviews;

-- 28. Customer Segment Review Analysis

SELECT
    c.customer_segment,
    COUNT(pr.review_id) AS total_reviews,
    ROUND(AVG(pr.rating), 2) AS average_rating,

    COUNT(
        CASE WHEN pr.rating >= 4 THEN 1 END
    ) AS positive_reviews,

    COUNT(
        CASE WHEN pr.rating <= 2 THEN 1 END
    ) AS low_rating_reviews

FROM product_reviews pr
JOIN customers c
    ON pr.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY average_rating DESC;

-- 29. Product Return Rate by Category

SELECT
    p.category,
    SUM(od.quantity) AS total_units_sold,
    COALESCE(SUM(r.total_quantity_returned), 0) AS total_units_returned,

    ROUND(
        COALESCE(SUM(r.total_quantity_returned), 0) * 100.0 /
        NULLIF(SUM(od.quantity), 0),
        2
    ) AS return_rate_percentage

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

JOIN products p
    ON od.product_id = p.product_id

LEFT JOIN (
    SELECT
        order_item_id,
        SUM(quantity_returned) AS total_quantity_returned
    FROM returns
    GROUP BY order_item_id
) r
    ON od.order_item_id = r.order_item_id

WHERE o.order_status = 'Delivered'

GROUP BY p.category

ORDER BY return_rate_percentage DESC;

-- 30. Top 10 Products by Customer Rating

SELECT
    p.product_id,
    p.product_name,
    p.category,
    COUNT(pr.review_id) AS total_reviews,
    ROUND(AVG(pr.rating), 2) AS average_rating
FROM product_reviews pr
JOIN products p
    ON pr.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
HAVING COUNT(pr.review_id) >= 5
ORDER BY
    average_rating DESC,
    total_reviews DESC
LIMIT 10;

-- 31. Bottom 10 Products by Customer Rating

SELECT
    p.product_id,
    p.product_name,
    p.category,
    COUNT(pr.review_id) AS total_reviews,
    ROUND(AVG(pr.rating), 2) AS average_rating
FROM product_reviews pr
JOIN products p
    ON pr.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
HAVING COUNT(pr.review_id) >= 5
ORDER BY
    average_rating ASC,
    total_reviews DESC
LIMIT 10;

-- 32. Product-Level Sales and Return Analysis

SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(od.quantity) AS total_units_sold,

    COALESCE(SUM(r.total_quantity_returned), 0)
        AS total_units_returned,

    ROUND(SUM(od.line_total), 2)
        AS total_revenue,

    ROUND(
        COALESCE(SUM(r.total_quantity_returned), 0) * 100.0 /
        NULLIF(SUM(od.quantity), 0),
        2
    ) AS return_rate_percentage

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

JOIN products p
    ON od.product_id = p.product_id

LEFT JOIN (
    SELECT
        order_item_id,
        SUM(quantity_returned) AS total_quantity_returned
    FROM returns
    GROUP BY order_item_id
) r
    ON od.order_item_id = r.order_item_id

WHERE o.order_status = 'Delivered'

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY return_rate_percentage DESC

LIMIT 10;

-- 33. Discount Performance Analysis

SELECT
    CASE
        WHEN discount_pct = 0 THEN 'No Discount'
        WHEN discount_pct <= 0.10 THEN '1-10%'
        WHEN discount_pct <= 0.20 THEN '11-20%'
        WHEN discount_pct <= 0.30 THEN '21-30%'
        ELSE 'Above 30%'
    END AS discount_category,

    COUNT(order_item_id) AS total_order_items,
    SUM(quantity) AS total_units_sold,

    ROUND(AVG(discount_pct) * 100, 2)
        AS average_discount_percentage,

    ROUND(SUM(line_total), 2) AS total_revenue

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

WHERE o.order_status = 'Delivered'

GROUP BY
    CASE
        WHEN discount_pct = 0 THEN 'No Discount'
        WHEN discount_pct <= 0.10 THEN '1-10%'
        WHEN discount_pct <= 0.20 THEN '11-20%'
        WHEN discount_pct <= 0.30 THEN '21-30%'
        ELSE 'Above 30%'
    END

ORDER BY total_revenue DESC;

-- 34. Monthly Return Trend Analysis

SELECT
    TO_CHAR(return_date, 'YYYY-MM') AS return_month,

    COUNT(return_id) AS total_returns,

    SUM(quantity_returned) AS total_units_returned,

    ROUND(SUM(refund_amount), 2) AS total_refund_amount

FROM returns

GROUP BY TO_CHAR(return_date, 'YYYY-MM')

ORDER BY return_month;

-- 35. Monthly Return Activity vs Delivered Sales

WITH monthly_sales AS (
    SELECT
        TO_CHAR(o.order_timestamp, 'YYYY-MM') AS sales_month,
        SUM(od.quantity) AS total_units_sold
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY TO_CHAR(o.order_timestamp, 'YYYY-MM')
),

monthly_returns AS (
    SELECT
        TO_CHAR(return_date, 'YYYY-MM') AS return_month,
        SUM(quantity_returned) AS total_units_returned
    FROM returns
    GROUP BY TO_CHAR(return_date, 'YYYY-MM')
)

SELECT
    COALESCE(ms.sales_month, mr.return_month) AS activity_month,

    COALESCE(ms.total_units_sold, 0) AS total_units_sold,

    COALESCE(mr.total_units_returned, 0) AS total_units_returned

FROM monthly_sales ms

FULL OUTER JOIN monthly_returns mr
    ON ms.sales_month = mr.return_month

ORDER BY activity_month;

-- 36. Product Brand Performance Analysis

SELECT
    p.brand,

    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(od.quantity) AS total_units_sold,

    ROUND(SUM(od.line_total), 2) AS total_revenue,

    ROUND(
        SUM(od.line_total) -
        SUM(od.quantity * p.cost_price),
        2
    ) AS estimated_gross_profit

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

JOIN products p
    ON od.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY p.brand

ORDER BY total_revenue DESC;

-- 37. Brand Gross Profit Margin Analysis

SELECT
    p.brand,

    ROUND(SUM(od.line_total), 2) AS total_revenue,

    ROUND(
        SUM(od.line_total) -
        SUM(od.quantity * p.cost_price),
        2
    ) AS estimated_gross_profit,

    ROUND(
        (
            SUM(od.line_total) -
            SUM(od.quantity * p.cost_price)
        ) * 100.0 /
        NULLIF(SUM(od.line_total), 0),
        2
    ) AS gross_profit_margin_percentage

FROM order_details od

JOIN orders o
    ON od.order_id = o.order_id

JOIN products p
    ON od.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY p.brand

ORDER BY gross_profit_margin_percentage DESC;

-- 38. Product Inventory Analysis

SELECT
    product_id,
    product_name,
    category,
    brand,
    stock_quantity,

    CASE
        WHEN stock_quantity <= 20 THEN 'Low Stock'
        WHEN stock_quantity <= 50 THEN 'Medium Stock'
        ELSE 'Healthy Stock'
    END AS stock_status

FROM products

ORDER BY stock_quantity ASC;

-- 39. Inventory Summary

SELECT
    CASE
        WHEN stock_quantity <= 20 THEN 'Low Stock'
        WHEN stock_quantity <= 50 THEN 'Medium Stock'
        ELSE 'Healthy Stock'
    END AS stock_status,

    COUNT(product_id) AS total_products,

    SUM(stock_quantity) AS total_available_stock,

    ROUND(AVG(stock_quantity), 2) AS average_stock_quantity

FROM products

GROUP BY
    CASE
        WHEN stock_quantity <= 20 THEN 'Low Stock'
        WHEN stock_quantity <= 50 THEN 'Medium Stock'
        ELSE 'Healthy Stock'
    END

ORDER BY total_products DESC;

-- 40. Category-wise Inventory Analysis

SELECT
    category,

    COUNT(product_id) AS total_products,

    SUM(stock_quantity) AS total_available_stock,

    ROUND(AVG(stock_quantity), 2) AS average_stock_quantity,

    MIN(stock_quantity) AS minimum_stock,

    MAX(stock_quantity) AS maximum_stock

FROM products

GROUP BY category

ORDER BY total_available_stock DESC;


-- 41. Product Sales vs Current Inventory

SELECT
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(od.quantity), 0) AS total_units_sold,
    p.stock_quantity AS current_stock,

    CASE
        WHEN p.stock_quantity = 0 THEN 'Out of Stock'
        WHEN p.stock_quantity <= 20 THEN 'Low Stock'
        WHEN p.stock_quantity <= 50 THEN 'Medium Stock'
        ELSE 'Healthy Stock'
    END AS stock_status

FROM products p

LEFT JOIN (
    SELECT
        od.product_id,
        od.quantity
    FROM order_details od
    JOIN orders o
        ON od.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
) od
    ON p.product_id = od.product_id

GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.stock_quantity

ORDER BY total_units_sold DESC;

-- 42. Low Stock Products with Sales Performance

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.stock_quantity AS current_stock,

    COALESCE(SUM(od.quantity), 0) AS total_units_sold,

    ROUND(
        COALESCE(SUM(od.line_total), 0),
        2
    ) AS total_revenue

FROM products p

LEFT JOIN (
    SELECT
        od.product_id,
        od.quantity,
        od.line_total
    FROM order_details od
    JOIN orders o
        ON od.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
) od
    ON p.product_id = od.product_id

WHERE p.stock_quantity <= 50

GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.stock_quantity

ORDER BY total_units_sold DESC;


-- 43. Overall Inventory Value Analysis

SELECT
    COUNT(product_id) AS total_products,

    SUM(stock_quantity) AS total_available_units,

    ROUND(
        SUM(stock_quantity * cost_price),
        2
    ) AS total_inventory_cost_value,

    ROUND(
        SUM(stock_quantity * unit_price),
        2
    ) AS total_inventory_selling_value

FROM products;

-- 44. Category-wise Inventory Value Analysis

SELECT
    category,

    COUNT(product_id) AS total_products,

    SUM(stock_quantity) AS total_available_units,

    ROUND(
        SUM(stock_quantity * cost_price),
        2
    ) AS inventory_cost_value,

    ROUND(
        SUM(stock_quantity * unit_price),
        2
    ) AS inventory_selling_value

FROM products

GROUP BY category

ORDER BY inventory_cost_value DESC;

-- 45. Category-wise Inventory Gross Profit Potential

SELECT
    category,

    ROUND(
        SUM(stock_quantity * cost_price),
        2
    ) AS inventory_cost_value,

    ROUND(
        SUM(stock_quantity * unit_price),
        2
    ) AS inventory_selling_value,

    ROUND(
        SUM(stock_quantity * unit_price) -
        SUM(stock_quantity * cost_price),
        2
    ) AS potential_gross_profit,

    ROUND(
        (
            SUM(stock_quantity * unit_price) -
            SUM(stock_quantity * cost_price)
        ) * 100.0 /
        NULLIF(SUM(stock_quantity * unit_price), 0),
        2
    ) AS potential_gross_profit_margin_percentage

FROM products

GROUP BY category

ORDER BY potential_gross_profit DESC;

-- 46. Product Inventory Turnover Indicator

SELECT
    p.product_id,
    p.product_name,
    p.category,

    COALESCE(SUM(od.quantity), 0) AS total_units_sold,

    p.stock_quantity AS current_stock,

    ROUND(
        COALESCE(SUM(od.quantity), 0) * 1.0 /
        NULLIF(p.stock_quantity, 0),
        2
    ) AS sales_to_current_stock_ratio

FROM products p

LEFT JOIN (
    SELECT
        od.product_id,
        od.quantity
    FROM order_details od
    JOIN orders o
        ON od.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
) od
    ON p.product_id = od.product_id

GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.stock_quantity

ORDER BY sales_to_current_stock_ratio DESC NULLS LAST;

-- 47. Customer Lifetime Value Analysis

SELECT
    c.customer_id,

    c.first_name || ' ' || c.last_name AS customer_name,

    c.customer_segment,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(o.order_total), 2) AS customer_lifetime_revenue,

    ROUND(AVG(o.order_total), 2) AS average_order_value

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_status = 'Delivered'

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.customer_segment

ORDER BY customer_lifetime_revenue DESC

LIMIT 10;

-- 48. Customer Segment Revenue Contribution

SELECT
    c.customer_segment,

    COUNT(DISTINCT c.customer_id) AS total_customers,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(o.order_total), 2) AS total_revenue,

    ROUND(
        SUM(o.order_total) * 100.0 /
        (SELECT SUM(order_total)
         FROM orders
         WHERE order_status = 'Delivered'),
        2
    ) AS revenue_contribution_percentage

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_status = 'Delivered'

GROUP BY c.customer_segment

ORDER BY total_revenue DESC;

-- 49. Customer Purchase Frequency Analysis

SELECT
    order_frequency,

    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(DISTINCT customer_id)
         FROM orders
         WHERE order_status = 'Delivered'),
        2
    ) AS customer_percentage

FROM (
    SELECT
        customer_id,

        COUNT(order_id) AS order_frequency

    FROM orders

    WHERE order_status = 'Delivered'

    GROUP BY customer_id
) AS customer_orders

GROUP BY order_frequency

ORDER BY order_frequency;

-- 50. Repeat Customer Revenue Contribution

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,

    COUNT(customer_id) AS total_customers,

    SUM(total_orders) AS total_orders,

    ROUND(SUM(total_revenue), 2) AS total_revenue,

    ROUND(
        SUM(total_revenue) * 100.0 /
        (SELECT SUM(total_revenue) FROM customer_orders),
        2
    ) AS revenue_contribution_percentage

FROM customer_orders

GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END

ORDER BY total_revenue DESC;

-- 51. Customer Recency Analysis

SELECT
    c.customer_id,

    c.first_name || ' ' || c.last_name AS customer_name,

    MAX(o.order_timestamp)::DATE AS last_order_date,

    CURRENT_DATE - MAX(o.order_timestamp)::DATE AS days_since_last_order,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(o.order_total), 2) AS total_revenue

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_status = 'Delivered'

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name

ORDER BY days_since_last_order DESC

LIMIT 10;


-- 52. Customer RFM Segmentation

WITH customer_rfm AS (
    SELECT
        customer_id,
        MAX(order_timestamp)::DATE AS last_order_date,
        CURRENT_DATE - MAX(order_timestamp)::DATE AS recency_days,
        COUNT(order_id) AS frequency,
        SUM(order_total) AS monetary_value
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    customer_id,
    recency_days,
    frequency,
    ROUND(monetary_value, 2) AS monetary_value,

    CASE
        WHEN recency_days <= 30
             AND frequency >= 3
             AND monetary_value >= 50000
            THEN 'High Value Customer'

        WHEN recency_days <= 90
             AND frequency >= 2
            THEN 'Loyal Customer'

        WHEN recency_days > 180
            THEN 'At Risk Customer'

        ELSE 'Regular Customer'
    END AS customer_segment

FROM customer_rfm

ORDER BY recency_days ASC
LIMIT 20;



-- 53. Customer RFM Segment Summary

WITH customer_rfm AS (
    SELECT
        customer_id,
        CURRENT_DATE - MAX(order_timestamp)::DATE AS recency_days,
        COUNT(order_id) AS frequency,
        SUM(order_total) AS monetary_value
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

segmented_customers AS (
    SELECT
        customer_id,

        CASE
            WHEN recency_days <= 30
                 AND frequency >= 3
                 AND monetary_value >= 50000
                THEN 'High Value Customer'

            WHEN recency_days <= 90
                 AND frequency >= 2
                THEN 'Loyal Customer'

            WHEN recency_days > 180
                THEN 'At Risk Customer'

            ELSE 'Regular Customer'
        END AS customer_segment

    FROM customer_rfm
)

SELECT
    customer_segment,
    COUNT(customer_id) AS total_customers,

    ROUND(
        COUNT(customer_id) * 100.0 /
        (SELECT COUNT(*) FROM customer_rfm),
        2
    ) AS customer_percentage

FROM segmented_customers

GROUP BY customer_segment

ORDER BY total_customers DESC;


-- 54. Customer Segment Revenue Analysis

WITH customer_rfm AS (
    SELECT
        customer_id,

        CURRENT_DATE - MAX(order_timestamp)::DATE AS recency_days,

        COUNT(order_id) AS frequency,

        SUM(order_total) AS monetary_value

    FROM orders

    WHERE order_status = 'Delivered'

    GROUP BY customer_id
),

segmented_customers AS (
    SELECT
        customer_id,
        frequency,
        monetary_value,

        CASE
            WHEN recency_days <= 30 THEN 'Recent Customer'
            WHEN recency_days <= 90 THEN 'Active Customer'
            WHEN recency_days <= 180 THEN 'At Risk Customer'
            ELSE 'Inactive Customer'
        END AS customer_segment

    FROM customer_rfm
)

SELECT
    customer_segment,

    COUNT(customer_id) AS total_customers,

    SUM(frequency) AS total_orders,

    ROUND(SUM(monetary_value), 2) AS total_revenue,

    ROUND(AVG(monetary_value), 2) AS average_customer_revenue

FROM segmented_customers

GROUP BY customer_segment

ORDER BY total_revenue DESC;


-- 55. Monthly Active Customer Analysis

SELECT
    TO_CHAR(order_timestamp, 'YYYY-MM') AS order_month,

    COUNT(DISTINCT customer_id) AS active_customers,

    COUNT(order_id) AS total_orders,

    ROUND(SUM(order_total), 2) AS total_revenue

FROM orders

WHERE order_status = 'Delivered'

GROUP BY TO_CHAR(order_timestamp, 'YYYY-MM')

ORDER BY order_month;


-- 56. Monthly New vs Returning Customer Order Analysis

WITH customer_first_order AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_order_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    TO_CHAR(o.order_timestamp, 'YYYY-MM') AS order_month,

    COUNT(
        CASE
            WHEN DATE_TRUNC('month', o.order_timestamp) =
                 DATE_TRUNC('month', cfo.first_order_date)
            THEN 1
        END
    ) AS new_customer_orders,

    COUNT(
        CASE
            WHEN DATE_TRUNC('month', o.order_timestamp) >
                 DATE_TRUNC('month', cfo.first_order_date)
            THEN 1
        END
    ) AS returning_customer_orders,

    COUNT(o.order_id) AS total_orders

FROM orders o

JOIN customer_first_order cfo
    ON o.customer_id = cfo.customer_id

WHERE o.order_status = 'Delivered'

GROUP BY TO_CHAR(o.order_timestamp, 'YYYY-MM')

ORDER BY order_month;



-- 57. Monthly Returning Customer Order Percentage

WITH customer_first_order AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_order_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

monthly_customer_orders AS (
    SELECT
        TO_CHAR(o.order_timestamp, 'YYYY-MM') AS order_month,

        COUNT(
            CASE
                WHEN DATE_TRUNC('month', o.order_timestamp) =
                     DATE_TRUNC('month', cfo.first_order_date)
                THEN 1
            END
        ) AS new_customer_orders,

        COUNT(
            CASE
                WHEN DATE_TRUNC('month', o.order_timestamp) >
                     DATE_TRUNC('month', cfo.first_order_date)
                THEN 1
            END
        ) AS returning_customer_orders,

        COUNT(o.order_id) AS total_orders

    FROM orders o

    JOIN customer_first_order cfo
        ON o.customer_id = cfo.customer_id

    WHERE o.order_status = 'Delivered'

    GROUP BY TO_CHAR(o.order_timestamp, 'YYYY-MM')
)

SELECT
    order_month,
    new_customer_orders,
    returning_customer_orders,
    total_orders,

    ROUND(
        returning_customer_orders * 100.0 /
        NULLIF(total_orders, 0),
        2
    ) AS returning_customer_order_percentage

FROM monthly_customer_orders

ORDER BY order_month;



-- 58. Customer Cohort Analysis - Monthly First Purchase

WITH customer_cohorts AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_purchase_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    TO_CHAR(first_purchase_date, 'YYYY-MM') AS cohort_month,

    COUNT(customer_id) AS total_customers

FROM customer_cohorts

GROUP BY TO_CHAR(first_purchase_date, 'YYYY-MM')

ORDER BY cohort_month;

-- 59. Monthly Cohort Revenue Analysis

WITH customer_cohorts AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_purchase_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    TO_CHAR(cc.first_purchase_date, 'YYYY-MM') AS cohort_month,

    COUNT(DISTINCT cc.customer_id) AS total_customers,

    COUNT(o.order_id) AS total_orders,

    ROUND(SUM(o.order_total), 2) AS total_revenue,

    ROUND(
        SUM(o.order_total) /
        COUNT(DISTINCT cc.customer_id),
        2
    ) AS revenue_per_customer

FROM customer_cohorts cc

JOIN orders o
    ON cc.customer_id = o.customer_id

WHERE o.order_status = 'Delivered'

GROUP BY TO_CHAR(cc.first_purchase_date, 'YYYY-MM')

ORDER BY cohort_month;

-- 60. Cohort Repeat Purchase Analysis

WITH customer_cohorts AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_purchase_date,
        COUNT(order_id) AS total_orders
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    TO_CHAR(first_purchase_date, 'YYYY-MM') AS cohort_month,

    COUNT(customer_id) AS total_customers,

    COUNT(
        CASE
            WHEN total_orders > 1 THEN 1
        END
    ) AS repeat_customers,

    COUNT(
        CASE
            WHEN total_orders = 1 THEN 1
        END
    ) AS one_time_customers,

    ROUND(
        COUNT(
            CASE
                WHEN total_orders > 1 THEN 1
            END
        ) * 100.0 / COUNT(customer_id),
        2
    ) AS repeat_customer_percentage

FROM customer_cohorts

GROUP BY TO_CHAR(first_purchase_date, 'YYYY-MM')

ORDER BY cohort_month;

-- 61. 30-Day Repeat Purchase Analysis

WITH customer_first_order AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_order_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

customer_repeat_status AS (
    SELECT
        cfo.customer_id,

        cfo.first_order_date,

        COUNT(
            CASE
                WHEN o.order_timestamp > cfo.first_order_date
                 AND o.order_timestamp <=
                     cfo.first_order_date + INTERVAL '30 days'
                THEN 1
            END
        ) AS repeat_orders_within_30_days

    FROM customer_first_order cfo

    LEFT JOIN orders o
        ON cfo.customer_id = o.customer_id
       AND o.order_status = 'Delivered'

    GROUP BY
        cfo.customer_id,
        cfo.first_order_date
)

SELECT
    COUNT(customer_id) AS total_customers,

    COUNT(
        CASE
            WHEN repeat_orders_within_30_days > 0 THEN 1
        END
    ) AS customers_within_30_day_repeat,

    COUNT(
        CASE
            WHEN repeat_orders_within_30_days = 0 THEN 1
        END
    ) AS customers_without_30_day_repeat,

    ROUND(
        COUNT(
            CASE
                WHEN repeat_orders_within_30_days > 0 THEN 1
            END
        ) * 100.0 / COUNT(customer_id),
        2
    ) AS repeat_purchase_percentage

FROM customer_repeat_status

WHERE first_order_date <= CURRENT_DATE - INTERVAL '30 days';


-- 62. 60-Day Repeat Purchase Analysis

WITH customer_first_order AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_order_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

customer_repeat_status AS (
    SELECT
        cfo.customer_id,
        cfo.first_order_date,

        COUNT(
            CASE
                WHEN o.order_timestamp > cfo.first_order_date
                 AND o.order_timestamp <=
                     cfo.first_order_date + INTERVAL '60 days'
                THEN 1
            END
        ) AS repeat_orders_within_60_days

    FROM customer_first_order cfo

    LEFT JOIN orders o
        ON cfo.customer_id = o.customer_id
       AND o.order_status = 'Delivered'

    GROUP BY
        cfo.customer_id,
        cfo.first_order_date
)

SELECT
    COUNT(customer_id) AS total_customers,

    COUNT(
        CASE
            WHEN repeat_orders_within_60_days > 0 THEN 1
        END
    ) AS customers_within_60_day_repeat,

    COUNT(
        CASE
            WHEN repeat_orders_within_60_days = 0 THEN 1
        END
    ) AS customers_without_60_day_repeat,

    ROUND(
        COUNT(
            CASE
                WHEN repeat_orders_within_60_days > 0 THEN 1
            END
        ) * 100.0 / COUNT(customer_id),
        2
    ) AS repeat_purchase_percentage

FROM customer_repeat_status

WHERE first_order_date <= CURRENT_DATE - INTERVAL '60 days';

-- 63. 90-Day Repeat Purchase Analysis

WITH customer_first_order AS (
    SELECT
        customer_id,
        MIN(order_timestamp) AS first_order_date
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

customer_repeat_status AS (
    SELECT
        cfo.customer_id,
        cfo.first_order_date,

        COUNT(
            CASE
                WHEN o.order_timestamp > cfo.first_order_date
                 AND o.order_timestamp <=
                     cfo.first_order_date + INTERVAL '90 days'
                THEN 1
            END
        ) AS repeat_orders_within_90_days

    FROM customer_first_order cfo

    LEFT JOIN orders o
        ON cfo.customer_id = o.customer_id
       AND o.order_status = 'Delivered'

    GROUP BY
        cfo.customer_id,
        cfo.first_order_date
)

SELECT
    COUNT(customer_id) AS total_customers,

    COUNT(
        CASE
            WHEN repeat_orders_within_90_days > 0 THEN 1
        END
    ) AS customers_within_90_day_repeat,

    COUNT(
        CASE
            WHEN repeat_orders_within_90_days = 0 THEN 1
        END
    ) AS customers_without_90_day_repeat,

    ROUND(
        COUNT(
            CASE
                WHEN repeat_orders_within_90_days > 0 THEN 1
            END
        ) * 100.0 / COUNT(customer_id),
        2
    ) AS repeat_purchase_percentage

FROM customer_repeat_status

WHERE first_order_date <= CURRENT_DATE - INTERVAL '90 days';

-- 64. Average Time Between First and Second Purchase

WITH customer_orders AS (
    SELECT
        customer_id,
        order_timestamp,

        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_timestamp
        ) AS order_number

    FROM orders
    WHERE order_status = 'Delivered'
),

repeat_purchase_time AS (
    SELECT
        customer_id,

        MAX(
            CASE
                WHEN order_number = 1
                THEN order_timestamp
            END
        ) AS first_order_date,

        MAX(
            CASE
                WHEN order_number = 2
                THEN order_timestamp
            END
        ) AS second_order_date

    FROM customer_orders
    GROUP BY customer_id
    HAVING COUNT(*) >= 2
)

SELECT
    COUNT(customer_id) AS total_repeat_customers,

    ROUND(
        AVG(
            EXTRACT(
                EPOCH FROM (second_order_date - first_order_date)
            ) / 86400.0
        ),
        2
    ) AS average_days_to_second_purchase,

    MIN(
        second_order_date - first_order_date
    ) AS minimum_time_to_second_purchase,

    MAX(
        second_order_date - first_order_date
    ) AS maximum_time_to_second_purchase

FROM repeat_purchase_time;


-- 65. Repeat Purchase Time Distribution

WITH customer_orders AS (
    SELECT
        customer_id,
        order_timestamp,

        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_timestamp
        ) AS order_number

    FROM orders
    WHERE order_status = 'Delivered'
),

repeat_purchase_time AS (
    SELECT
        customer_id,

        MAX(
            CASE WHEN order_number = 1
            THEN order_timestamp END
        ) AS first_order_date,

        MAX(
            CASE WHEN order_number = 2
            THEN order_timestamp END
        ) AS second_order_date

    FROM customer_orders
    GROUP BY customer_id
    HAVING COUNT(*) >= 2
),

purchase_days AS (
    SELECT
        customer_id,

        EXTRACT(
            EPOCH FROM (second_order_date - first_order_date)
        ) / 86400.0 AS days_to_second_purchase

    FROM repeat_purchase_time
),

purchase_categories AS (
    SELECT
        customer_id,

        CASE
            WHEN days_to_second_purchase <= 30 THEN '0-30 Days'
            WHEN days_to_second_purchase <= 60 THEN '31-60 Days'
            WHEN days_to_second_purchase <= 90 THEN '61-90 Days'
            WHEN days_to_second_purchase <= 180 THEN '91-180 Days'
            ELSE 'Above 180 Days'
        END AS purchase_time_range,

        CASE
            WHEN days_to_second_purchase <= 30 THEN 1
            WHEN days_to_second_purchase <= 60 THEN 2
            WHEN days_to_second_purchase <= 90 THEN 3
            WHEN days_to_second_purchase <= 180 THEN 4
            ELSE 5
        END AS sort_order

    FROM purchase_days
)

SELECT
    purchase_time_range,
    COUNT(customer_id) AS total_customers

FROM purchase_categories

GROUP BY purchase_time_range, sort_order

ORDER BY sort_order;


-- 66. Customer Purchase Frequency and Revenue Analysis

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    total_orders AS purchase_frequency,

    COUNT(customer_id) AS total_customers,

    SUM(total_orders) AS total_orders,

    ROUND(SUM(total_revenue), 2) AS total_revenue,

    ROUND(AVG(total_revenue), 2) AS average_customer_revenue

FROM customer_orders

GROUP BY total_orders

ORDER BY total_orders;

-- 67. Customer Revenue Contribution by Purchase Frequency

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

frequency_revenue AS (
    SELECT
        total_orders AS purchase_frequency,
        COUNT(customer_id) AS total_customers,
        SUM(total_revenue) AS total_revenue
    FROM customer_orders
    GROUP BY total_orders
)

SELECT
    purchase_frequency,
    total_customers,
    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER (),
        2
    ) AS revenue_contribution_percentage

FROM frequency_revenue

ORDER BY purchase_frequency;

-- 68. High-Value Customer Analysis

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        c.customer_segment,
        COUNT(o.order_id) AS total_orders,
        SUM(o.order_total) AS total_revenue

    FROM customers c

    JOIN orders o
        ON c.customer_id = o.customer_id

    WHERE o.order_status = 'Delivered'

    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name,
        c.customer_segment
)

SELECT
    customer_id,
    customer_name,
    customer_segment,
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue

FROM customer_revenue

WHERE total_revenue >= 100000

ORDER BY total_revenue DESC;

-- 69. High-Value Customer Segment Analysis

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.customer_segment,
        COUNT(o.order_id) AS total_orders,
        SUM(o.order_total) AS total_revenue

    FROM customers c

    JOIN orders o
        ON c.customer_id = o.customer_id

    WHERE o.order_status = 'Delivered'

    GROUP BY
        c.customer_id,
        c.customer_segment
)

SELECT
    customer_segment,

    COUNT(customer_id) AS high_value_customers,

    SUM(total_orders) AS total_orders,

    ROUND(SUM(total_revenue), 2) AS total_revenue,

    ROUND(AVG(total_revenue), 2) AS average_customer_revenue

FROM customer_revenue

WHERE total_revenue >= 100000

GROUP BY customer_segment

ORDER BY total_revenue DESC;

-- 70. High-Value Customer Purchase Behaviour

WITH customer_revenue AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue

    FROM orders

    WHERE order_status = 'Delivered'

    GROUP BY customer_id
),

high_value_customers AS (
    SELECT
        customer_id,
        total_orders,
        total_revenue,

        CASE
            WHEN total_orders = 1 THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS customer_type

    FROM customer_revenue

    WHERE total_revenue >= 100000
)

SELECT
    customer_type,

    COUNT(customer_id) AS total_customers,

    SUM(total_orders) AS total_orders,

    ROUND(SUM(total_revenue), 2) AS total_revenue,

    ROUND(AVG(total_revenue), 2) AS average_customer_revenue

FROM high_value_customers

GROUP BY customer_type

ORDER BY total_revenue DESC;

-- 71. Customer Revenue Distribution

WITH customer_revenue AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

customer_categories AS (
    SELECT
        customer_id,
        total_orders,
        total_revenue,

        CASE
            WHEN total_revenue >= 100000 THEN 'High Value'
            WHEN total_revenue >= 50000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS revenue_category

    FROM customer_revenue
)

SELECT
    revenue_category,
    COUNT(customer_id) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(AVG(total_revenue), 2) AS average_customer_revenue

FROM customer_categories

GROUP BY revenue_category

ORDER BY
    CASE
        WHEN revenue_category = 'High Value' THEN 1
        WHEN revenue_category = 'Medium Value' THEN 2
        ELSE 3
    END;

   
-- 72. Cumulative Customer Revenue Concentration

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),

ranked_customers AS (
    SELECT
        customer_id,
        total_revenue,
        ROW_NUMBER() OVER (
            ORDER BY total_revenue DESC
        ) AS customer_rank,
        COUNT(*) OVER () AS total_customers
    FROM customer_revenue
)

SELECT
    'Top 10%' AS customer_group,
    COUNT(*) AS total_customers,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(
        SUM(total_revenue) * 100.0 /
        (SELECT SUM(total_revenue) FROM customer_revenue),
        2
    ) AS revenue_contribution_percentage
FROM ranked_customers
WHERE customer_rank <= CEIL(total_customers * 0.10)

UNION ALL

SELECT
    'Top 20%',
    COUNT(*),
    ROUND(SUM(total_revenue), 2),
    ROUND(
        SUM(total_revenue) * 100.0 /
        (SELECT SUM(total_revenue) FROM customer_revenue),
        2
    )
FROM ranked_customers
WHERE customer_rank <= CEIL(total_customers * 0.20)

UNION ALL

SELECT
    'Top 30%',
    COUNT(*),
    ROUND(SUM(total_revenue), 2),
    ROUND(
        SUM(total_revenue) * 100.0 /
        (SELECT SUM(total_revenue) FROM customer_revenue),
        2
    )
FROM ranked_customers
WHERE customer_rank <= CEIL(total_customers * 0.30);


-- 73. Repeat Purchase Rate by Acquisition Channel

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    c.acquisition_channel,
    COUNT(*) AS total_customers,

    COUNT(
        CASE WHEN co.total_orders > 1 THEN 1 END
    ) AS repeat_customers,

    COUNT(
        CASE WHEN co.total_orders = 1 THEN 1 END
    ) AS one_time_customers,

    ROUND(
        COUNT(CASE WHEN co.total_orders > 1 THEN 1 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_purchase_percentage

FROM customer_orders co

JOIN customers c
    ON co.customer_id = c.customer_id

GROUP BY c.acquisition_channel

ORDER BY repeat_purchase_percentage DESC;

-- 74. Revenue by Acquisition Channel

SELECT
    c.acquisition_channel,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.order_total), 2) AS total_revenue,

    ROUND(
        SUM(o.order_total) / COUNT(DISTINCT c.customer_id),
        2
    ) AS average_revenue_per_customer

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_status = 'Delivered'

GROUP BY c.acquisition_channel

ORDER BY total_revenue DESC;

-- 75. Revenue Contribution by Acquisition Channel

WITH channel_revenue AS (
    SELECT
        c.acquisition_channel,
        SUM(o.order_total) AS total_revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.acquisition_channel
)

SELECT
    acquisition_channel,
    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER (),
        2
    ) AS revenue_contribution_percentage

FROM channel_revenue

ORDER BY total_revenue DESC;

-- 76. Monthly Revenue Growth

WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_timestamp) AS sales_month,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY DATE_TRUNC('month', order_timestamp)
),

revenue_with_previous AS (
    SELECT
        sales_month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    TO_CHAR(sales_month, 'YYYY-MM') AS sales_month,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,

    ROUND(
        (total_revenue - previous_month_revenue)
        * 100.0 / NULLIF(previous_month_revenue, 0),
        2
    ) AS revenue_growth_percentage

FROM revenue_with_previous

ORDER BY sales_month;

-- 77. Monthly Order Growth

WITH monthly_orders AS (
    SELECT
        DATE_TRUNC('month', order_timestamp) AS sales_month,
        COUNT(order_id) AS total_orders
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY DATE_TRUNC('month', order_timestamp)
),

orders_with_previous AS (
    SELECT
        sales_month,
        total_orders,
        LAG(total_orders) OVER (
            ORDER BY sales_month
        ) AS previous_month_orders
    FROM monthly_orders
)

SELECT
    TO_CHAR(sales_month, 'YYYY-MM') AS sales_month,
    total_orders,
    previous_month_orders,

    ROUND(
        (total_orders - previous_month_orders)
        * 100.0 / NULLIF(previous_month_orders, 0),
        2
    ) AS order_growth_percentage

FROM orders_with_previous

ORDER BY sales_month;

-- 78. Monthly Average Order Value Trend

SELECT
    TO_CHAR(
        DATE_TRUNC('month', order_timestamp),
        'YYYY-MM'
    ) AS sales_month,

    COUNT(order_id) AS total_orders,

    ROUND(SUM(order_total), 2) AS total_revenue,

    ROUND(
        SUM(order_total) / COUNT(order_id),
        2
    ) AS average_order_value

FROM orders

WHERE order_status = 'Delivered'

GROUP BY DATE_TRUNC('month', order_timestamp)

ORDER BY DATE_TRUNC('month', order_timestamp);


-- 79. Monthly Revenue Growth vs Order Growth

WITH monthly_performance AS (
    SELECT
        DATE_TRUNC('month', order_timestamp) AS sales_month,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY DATE_TRUNC('month', order_timestamp)
),

growth_analysis AS (
    SELECT
        sales_month,
        total_orders,
        total_revenue,

        LAG(total_orders) OVER (
            ORDER BY sales_month
        ) AS previous_month_orders,

        LAG(total_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue

    FROM monthly_performance
)

SELECT
    TO_CHAR(sales_month, 'YYYY-MM') AS sales_month,
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        (total_orders - previous_month_orders)
        * 100.0 / NULLIF(previous_month_orders, 0),
        2
    ) AS order_growth_percentage,

    ROUND(
        (total_revenue - previous_month_revenue)
        * 100.0 / NULLIF(previous_month_revenue, 0),
        2
    ) AS revenue_growth_percentage

FROM growth_analysis
ORDER BY sales_month;


-- 80. Monthly Customer Activity

SELECT
    TO_CHAR(
        DATE_TRUNC('month', order_timestamp),
        'YYYY-MM'
    ) AS sales_month,

    COUNT(DISTINCT customer_id) AS active_customers,

    COUNT(order_id) AS total_orders,

    ROUND(
        COUNT(order_id)::NUMERIC /
        COUNT(DISTINCT customer_id),
        2
    ) AS orders_per_customer

FROM orders

WHERE order_status = 'Delivered'

GROUP BY DATE_TRUNC('month', order_timestamp)

ORDER BY DATE_TRUNC('month', order_timestamp);


-- 81. Monthly Customer Retention Rate

WITH monthly_customers AS (
    SELECT DISTINCT
        DATE_TRUNC('month', order_timestamp) AS sales_month,
        customer_id
    FROM orders
    WHERE order_status = 'Delivered'
),

retention AS (
    SELECT
        previous_month.sales_month + INTERVAL '1 month'
            AS sales_month,

        COUNT(DISTINCT previous_month.customer_id)
            AS previous_month_customers,

        COUNT(DISTINCT current_month.customer_id)
            AS retained_customers

    FROM monthly_customers previous_month

    LEFT JOIN monthly_customers current_month
        ON previous_month.customer_id = current_month.customer_id
        AND current_month.sales_month =
            previous_month.sales_month + INTERVAL '1 month'

    GROUP BY previous_month.sales_month
)

SELECT
    TO_CHAR(sales_month, 'YYYY-MM') AS sales_month,

    previous_month_customers,

    retained_customers,

    previous_month_customers - retained_customers
        AS customers_not_retained,

    ROUND(
        retained_customers * 100.0 /
        NULLIF(previous_month_customers, 0),
        2
    ) AS monthly_retention_percentage

FROM retention

ORDER BY sales_month;



-- 82. Monthly Customer Churn

WITH monthly_customers AS (
    SELECT DISTINCT
        DATE_TRUNC('month', order_timestamp) AS sales_month,
        customer_id
    FROM orders
    WHERE order_status = 'Delivered'
),

monthly_churn AS (
    SELECT
        previous_month.sales_month AS previous_month,

        COUNT(DISTINCT previous_month.customer_id)
            AS previous_month_customers,

        COUNT(DISTINCT current_month.customer_id)
            AS retained_customers

    FROM monthly_customers previous_month

    LEFT JOIN monthly_customers current_month
        ON previous_month.customer_id = current_month.customer_id
        AND current_month.sales_month =
            previous_month.sales_month + INTERVAL '1 month'

    GROUP BY previous_month.sales_month
)

SELECT
    TO_CHAR(previous_month, 'YYYY-MM') AS previous_month,

    previous_month_customers,

    retained_customers,

    previous_month_customers - retained_customers
        AS churned_customers,

    ROUND(
        (previous_month_customers - retained_customers)
        * 100.0 / NULLIF(previous_month_customers, 0),
        2
    ) AS monthly_churn_percentage

FROM monthly_churn

ORDER BY previous_month;


-- 83. Repeat Purchase Rate by Acquisition Channel

WITH customer_purchase AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    c.acquisition_channel,

    COUNT(*) AS total_customers,

    COUNT(
        CASE WHEN cp.total_orders > 1 THEN 1 END
    ) AS repeat_customers,

    COUNT(
        CASE WHEN cp.total_orders = 1 THEN 1 END
    ) AS one_time_customers,

    ROUND(
        COUNT(CASE WHEN cp.total_orders > 1 THEN 1 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_purchase_percentage

FROM customer_purchase cp

JOIN customers c
    ON cp.customer_id = c.customer_id

GROUP BY c.acquisition_channel

ORDER BY repeat_purchase_percentage DESC;


-- 84. Average Customer Revenue by Acquisition Channel

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    c.acquisition_channel,

    COUNT(cr.customer_id) AS total_customers,

    ROUND(
        SUM(cr.total_revenue),
        2
    ) AS total_revenue,

    ROUND(
        AVG(cr.total_revenue),
        2
    ) AS average_customer_revenue

FROM customers c

JOIN customer_revenue cr
    ON c.customer_id = cr.customer_id

GROUP BY c.acquisition_channel

ORDER BY average_customer_revenue DESC;

-- 85. Acquisition Channel Performance Summary

WITH customer_metrics AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders,
        SUM(order_total) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)

SELECT
    c.acquisition_channel,

    COUNT(*) AS total_customers,

    COUNT(
        CASE WHEN cm.total_orders > 1 THEN 1 END
    ) AS repeat_customers,

    ROUND(
        COUNT(CASE WHEN cm.total_orders > 1 THEN 1 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_purchase_percentage,

    ROUND(SUM(cm.total_revenue), 2) AS total_revenue,

    ROUND(AVG(cm.total_revenue), 2) AS average_customer_revenue

FROM customers c

JOIN customer_metrics cm
    ON c.customer_id = cm.customer_id

GROUP BY c.acquisition_channel

ORDER BY total_revenue DESC;