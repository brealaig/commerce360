-- Commerce360 - Issue #7
-- PostgreSQL Relational Data Validation
-- Read-only queries against the original Olist tables.

BEGIN;
SET TRANSACTION READ ONLY;

-- 1. Dataset row counts

SELECT
    'customers' AS dataset,
    COUNT(*) AS actual_rows,
    99441 AS expected_rows
FROM public.customers

UNION ALL

SELECT 'products', COUNT(*), 32951
FROM public.products

UNION ALL

SELECT 'orders', COUNT(*), 99441
FROM public.orders

UNION ALL

SELECT 'order_items', COUNT(*), 112650
FROM public.order_items

UNION ALL

SELECT 'payments', COUNT(*), 103886
FROM public.payments;


-- 2. Primary key uniqueness

SELECT
    'orders' AS dataset,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_keys
FROM public.orders

UNION ALL

SELECT
    'customers',
    COUNT(*),
    COUNT(DISTINCT customer_id)
FROM public.customers

UNION ALL

SELECT
    'products',
    COUNT(*),
    COUNT(DISTINCT product_id)
FROM public.products

UNION ALL

SELECT
    'order_items',
    COUNT(*),
    COUNT(DISTINCT (order_id, order_item_id))
FROM public.order_items

UNION ALL

SELECT
    'payments',
    COUNT(*),
    COUNT(DISTINCT (order_id, payment_sequential))
FROM public.payments;


-- 3. Foreign key reference validation

SELECT
    'orders -> customers' AS relationship,
    COUNT(*) AS orphan_records
FROM public.orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM public.customers c
    WHERE c.customer_id = o.customer_id
)

UNION ALL

SELECT
    'order_items -> orders',
    COUNT(*)
FROM public.order_items i
WHERE NOT EXISTS (
    SELECT 1
    FROM public.orders o
    WHERE o.order_id = i.order_id
)

UNION ALL

SELECT
    'order_items -> products',
    COUNT(*)
FROM public.order_items i
WHERE NOT EXISTS (
    SELECT 1
    FROM public.products p
    WHERE p.product_id = i.product_id
)

UNION ALL

SELECT
    'payments -> orders',
    COUNT(*)
FROM public.payments p
WHERE NOT EXISTS (
    SELECT 1
    FROM public.orders o
    WHERE o.order_id = p.order_id
);


-- 4. Order relationship completeness

SELECT
    (
        SELECT COUNT(*)
        FROM public.orders o
        WHERE NOT EXISTS (
            SELECT 1
            FROM public.order_items i
            WHERE i.order_id = o.order_id
        )
    ) AS orders_without_items,

    (
        SELECT COUNT(*)
        FROM public.orders o
        WHERE NOT EXISTS (
            SELECT 1
            FROM public.payments p
            WHERE p.order_id = o.order_id
        )
    ) AS orders_without_payments;


-- 5. Selected commercial indicators

WITH checks AS (
    SELECT
        'Delivered orders' AS metric,
        COUNT(*)::NUMERIC AS actual,
        96478::NUMERIC AS expected
    FROM public.orders
    WHERE order_status = 'delivered'

    UNION ALL

    SELECT
        'All recorded payments',
        SUM(payment_value),
        16008872.12
    FROM public.payments

    UNION ALL

    SELECT
        'Delivered items value',
        SUM(i.price),
        13221498.11
    FROM public.order_items i
    JOIN public.orders o
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'

    UNION ALL

    SELECT
        'Delivered freight value',
        SUM(i.freight_value),
        2198275.64
    FROM public.order_items i
    JOIN public.orders o
        ON o.order_id = i.order_id
    WHERE o.order_status = 'delivered'

    UNION ALL

    SELECT
        'Delivered recorded payments',
        SUM(p.payment_value),
        15422461.77
    FROM public.payments p
    JOIN public.orders o
        ON o.order_id = p.order_id
    WHERE o.order_status = 'delivered'
)
SELECT
    metric,
    actual,
    expected,
    CASE
        WHEN actual = expected THEN 'PASS'
        ELSE 'FAIL'
    END AS validation
FROM checks;

COMMIT;