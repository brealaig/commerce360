-- Commerce360 - Issue #7
-- Product Category Commercial Analysis
-- PostgreSQL 19
--
-- Population: delivered orders.
-- Grain: order-item records.
-- Monetary values: BRL, excluding freight.
-- Read-only analysis.

BEGIN;
SET TRANSACTION READ ONLY;

-- =====================================================
-- 1. TOP 10 CATEGORIES BY RECORDED ITEM VALUE
-- =====================================================

WITH delivered_items AS (

    SELECT
        i.order_id,
        i.price,

        COALESCE(
            p.product_category_name,
            'unknown'
        ) AS product_category

    FROM public.order_items AS i

    INNER JOIN public.orders AS o
        ON i.order_id = o.order_id

    INNER JOIN public.products AS p
        ON i.product_id = p.product_id

    WHERE o.order_status = 'delivered'
),

category_performance AS (

    SELECT
        product_category,

        COUNT(*) AS item_count,

        COUNT(DISTINCT order_id) AS distinct_orders,

        SUM(price) AS items_value_brl

    FROM delivered_items

    GROUP BY product_category
)

SELECT
    product_category,
    item_count,
    distinct_orders,
    items_value_brl,

    ROUND(
        items_value_brl * 100.0 /
        (
            SELECT SUM(items_value_brl)
            FROM category_performance
        ),
        2
    ) AS value_share_pct

FROM category_performance

ORDER BY items_value_brl DESC

LIMIT 10;


-- =====================================================
-- 2. TOP 10 CATEGORIES BY ITEM VOLUME
-- =====================================================

SELECT
    COALESCE(
        p.product_category_name,
        'unknown'
    ) AS product_category,

    COUNT(*) AS item_count,

    COUNT(DISTINCT i.order_id) AS distinct_orders,

    SUM(i.price) AS items_value_brl

FROM public.order_items AS i

INNER JOIN public.orders AS o
    ON i.order_id = o.order_id

INNER JOIN public.products AS p
    ON i.product_id = p.product_id

WHERE o.order_status = 'delivered'

GROUP BY
    COALESCE(
        p.product_category_name,
        'unknown'
    )

ORDER BY item_count DESC

LIMIT 10;


-- =====================================================
-- 3. CATEGORY COVERAGE AND VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS delivered_items,

    COUNT(DISTINCT i.order_id) AS delivered_orders,

    COUNT(
        DISTINCT COALESCE(
            p.product_category_name,
            'unknown'
        )
    ) AS category_groups,

    COUNT(*) FILTER (
        WHERE p.product_category_name IS NULL
    ) AS items_without_category,

    COALESCE(
        SUM(i.price) FILTER (
            WHERE p.product_category_name IS NULL
        ),
        0
    ) AS unknown_category_value_brl,

    SUM(i.price) AS total_items_value_brl

FROM public.order_items AS i

INNER JOIN public.orders AS o
    ON i.order_id = o.order_id

INNER JOIN public.products AS p
    ON i.product_id = p.product_id

WHERE o.order_status = 'delivered';

COMMIT;