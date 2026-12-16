-- Commerce360 - Issue #7
-- Monthly Commercial Trends
-- PostgreSQL 19
--
-- Analysis grain: one row per purchase month.
-- Population: orders classified as delivered.
-- Values: recorded item prices and freight charges.
-- No accounting revenue assumptions.

BEGIN;
SET TRANSACTION READ ONLY;

-- =====================================================
-- 1. MONTHLY DELIVERED-ORDER PERFORMANCE
-- =====================================================

WITH items_per_order AS (

    -- Aggregate item values before joining orders.
    -- Result: one row per order.

    SELECT
        order_id,
        SUM(price) AS items_value_brl,
        SUM(freight_value) AS freight_value_brl

    FROM public.order_items

    GROUP BY order_id
)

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

ORDER BY purchase_month;

COMMIT;