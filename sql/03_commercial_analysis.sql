-- Commerce360 - Issue #7
-- SQL Business Analysis
-- PostgreSQL 19
-- Read-only commercial queries

BEGIN;
SET TRANSACTION READ ONLY;

-- =====================================================
-- 1. ORDER STATUS DISTRIBUTION
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS order_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM public.orders),
        2
    ) AS order_share_pct
FROM public.orders
GROUP BY order_status
ORDER BY order_count DESC;


-- =====================================================
-- 2. DELIVERED ORDER COMMERCIAL INDICATORS
-- =====================================================

SELECT
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    COUNT(*) AS delivered_items,
    SUM(i.price) AS items_value_brl,
    SUM(i.freight_value) AS freight_value_brl,
    ROUND(
        SUM(i.price) /
        COUNT(DISTINCT o.order_id),
        2
    ) AS avg_items_value_per_order_brl
FROM public.orders AS o
INNER JOIN public.order_items AS i
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered';

-- =====================================================
-- 3. MONTHLY COMMERCIAL PERFORMANCE
-- =====================================================

-- First, aggregate item values at order level.
-- This prevents row multiplication and preserves
-- one record per order.

WITH items_per_order AS (
    SELECT
        order_id,
        SUM(price) AS items_value_brl,
        SUM(freight_value) AS freight_value_brl
    FROM public.order_items
    GROUP BY order_id
),

-- Next, aggregate delivered orders by purchase month.

monthly_performance AS (
    SELECT
        DATE_TRUNC(
            'month',
            o.order_purchase_timestamp
        )::DATE AS purchase_month,

        COUNT(*) AS delivered_orders,

        SUM(i.items_value_brl) AS items_value_brl,

        SUM(i.freight_value_brl) AS freight_value_brl,

        ROUND(
            AVG(i.items_value_brl),
            2
        ) AS avg_items_value_brl

    FROM public.orders AS o

    INNER JOIN items_per_order AS i
        ON o.order_id = i.order_id

    WHERE o.order_status = 'delivered'

    GROUP BY
        DATE_TRUNC(
            'month',
            o.order_purchase_timestamp
        )::DATE
)

SELECT
    purchase_month,
    delivered_orders,
    items_value_brl,
    freight_value_brl,
    avg_items_value_brl

FROM monthly_performance

ORDER BY purchase_month;

COMMIT;