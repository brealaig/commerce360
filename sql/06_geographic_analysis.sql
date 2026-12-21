-- Commerce360 - Issue #7
-- Geographic Commercial Analysis
-- PostgreSQL 19
--
-- Population: delivered orders.
-- Geography: customer city and state.
-- Monetary values: BRL.
-- Grain: one row per delivered order before geographic grouping.
-- Read-only analysis.

BEGIN;
SET TRANSACTION READ ONLY;

-- =====================================================
-- 1. COMMERCIAL PERFORMANCE BY CUSTOMER STATE
-- =====================================================

WITH items_per_order AS (
    SELECT
        order_id,
        SUM(price) AS items_value_brl,
        SUM(freight_value) AS freight_value_brl
    FROM public.order_items
    GROUP BY order_id
),

delivered_orders AS (
    SELECT
        o.order_id,
        c.customer_state,
        c.customer_city,
        i.items_value_brl,
        i.freight_value_brl
    FROM public.orders AS o
    INNER JOIN public.customers AS c
        ON o.customer_id = c.customer_id
    INNER JOIN items_per_order AS i
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
),

state_performance AS (
    SELECT
        customer_state,
        COUNT(*) AS delivered_orders,
        SUM(items_value_brl) AS items_value_brl,
        SUM(freight_value_brl) AS freight_value_brl
    FROM delivered_orders
    GROUP BY customer_state
)

SELECT
    customer_state,
    delivered_orders,
    items_value_brl,
    freight_value_brl,

    ROUND(
        delivered_orders * 100.0
        / SUM(delivered_orders) OVER (),
        2
    ) AS orders_share_pct,

    ROUND(
        items_value_brl * 100.0
        / SUM(items_value_brl) OVER (),
        2
    ) AS items_value_share_pct

FROM state_performance
ORDER BY delivered_orders DESC, customer_state;


-- =====================================================
-- 2. TOP 15 CITIES BY DELIVERED-ORDER VOLUME
-- =====================================================

WITH items_per_order AS (
    SELECT
        order_id,
        SUM(price) AS items_value_brl
    FROM public.order_items
    GROUP BY order_id
),

delivered_orders AS (
    SELECT
        o.order_id,
        c.customer_state,
        c.customer_city,
        i.items_value_brl
    FROM public.orders AS o
    INNER JOIN public.customers AS c
        ON o.customer_id = c.customer_id
    INNER JOIN items_per_order AS i
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
)

SELECT
    customer_state,
    customer_city,
    COUNT(*) AS delivered_orders,
    SUM(items_value_brl) AS items_value_brl,
    ROUND(AVG(items_value_brl), 2) AS avg_items_value_brl

FROM delivered_orders
GROUP BY customer_state, customer_city
ORDER BY delivered_orders DESC, items_value_brl DESC
LIMIT 15;


-- =====================================================
-- 3. GEOGRAPHIC COVERAGE AND DATA VALIDATION
-- =====================================================

WITH items_per_order AS (
    SELECT
        order_id,
        SUM(price) AS items_value_brl,
        SUM(freight_value) AS freight_value_brl
    FROM public.order_items
    GROUP BY order_id
),

delivered_orders AS (
    SELECT
        o.order_id,
        c.customer_state,
        c.customer_city,
        i.items_value_brl,
        i.freight_value_brl
    FROM public.orders AS o
    INNER JOIN public.customers AS c
        ON o.customer_id = c.customer_id
    INNER JOIN items_per_order AS i
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'
)

SELECT
    COUNT(*) AS delivered_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_state) AS states,
    COUNT(DISTINCT customer_city) AS city_names,
    COUNT(DISTINCT (customer_state, customer_city))
        AS state_city_combinations,
    SUM(items_value_brl) AS items_value_brl,
    SUM(freight_value_brl) AS freight_value_brl,

    CASE
        WHEN COUNT(*) = 96478
         AND COUNT(DISTINCT order_id) = 96478
         AND COUNT(DISTINCT customer_state) = 27
         AND SUM(items_value_brl) = 13221498.11
         AND SUM(freight_value_brl) = 2198275.64
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation

FROM delivered_orders;

COMMIT;