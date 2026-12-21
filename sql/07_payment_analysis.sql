-- Commerce360 - Issue #7
-- Payment Methods and Reconciliation Analysis
-- PostgreSQL 19
--
-- Payment totals are recorded values, not verified revenue.
-- Comparisons are performed at order level.
-- Monetary values are expressed in BRL.

BEGIN;
SET TRANSACTION READ ONLY;

-- =====================================================
-- 1. PAYMENT METHOD DISTRIBUTION
-- =====================================================

WITH method_performance AS (
    SELECT
        payment_type,
        COUNT(*) AS payment_records,
        COUNT(DISTINCT order_id) AS distinct_orders,
        SUM(payment_value) AS payment_value_brl
    FROM public.payments
    GROUP BY payment_type
)

SELECT
    payment_type,
    payment_records,
    distinct_orders,
    payment_value_brl,

    ROUND(
        100.0 * payment_records
        / SUM(payment_records) OVER (),
        2
    ) AS records_share_pct,

    ROUND(
        100.0 * payment_value_brl
        / NULLIF(SUM(payment_value_brl) OVER (), 0),
        2
    ) AS payment_value_share_pct

FROM method_performance
ORDER BY payment_value_brl DESC, payment_type;


-- =====================================================
-- 2. CREDIT CARD INSTALLMENT DISTRIBUTION
-- =====================================================

SELECT
    payment_installments,
    COUNT(*) AS payment_records,
    COUNT(DISTINCT order_id) AS distinct_orders,
    SUM(payment_value) AS payment_value_brl,
    ROUND(AVG(payment_value), 2)
        AS avg_payment_record_value_brl

FROM public.payments

WHERE payment_type = 'credit_card'

GROUP BY payment_installments
ORDER BY payment_installments;


-- =====================================================
-- 3. MULTIPLE PAYMENT RECORDS PER ORDER
-- =====================================================

WITH payments_per_order AS (
    SELECT
        order_id,
        COUNT(*) AS payment_records,
        COUNT(DISTINCT payment_type) AS distinct_methods,
        SUM(payment_value) AS payment_value_brl
    FROM public.payments
    GROUP BY order_id
)

SELECT
    COUNT(*) AS orders_with_payments,

    COUNT(*) FILTER (
        WHERE payment_records > 1
    ) AS orders_with_multiple_payment_records,

    COUNT(*) FILTER (
        WHERE payment_records > 1
          AND distinct_methods > 1
    ) AS multi_record_orders_with_multiple_methods,

    COUNT(*) FILTER (
        WHERE payment_records > 1
          AND distinct_methods = 1
    ) AS multi_record_orders_with_one_method,

    MAX(payment_records) AS max_payment_records_per_order

FROM payments_per_order;


-- =====================================================
-- 4. DELIVERED-ORDER PAYMENT RECONCILIATION
-- =====================================================

WITH items_per_order AS (
    SELECT
        order_id,
        SUM(price) AS items_value_brl,
        SUM(freight_value) AS freight_value_brl
    FROM public.order_items
    GROUP BY order_id
),

payments_per_order AS (
    SELECT
        order_id,
        SUM(payment_value) AS payment_value_brl
    FROM public.payments
    GROUP BY order_id
),

reconciliation AS (
    SELECT
        o.order_id,
        i.items_value_brl,
        i.freight_value_brl,
        p.payment_value_brl,

        p.payment_value_brl
        - (i.items_value_brl + i.freight_value_brl)
            AS difference_brl

    FROM public.orders AS o

    INNER JOIN items_per_order AS i
        ON o.order_id = i.order_id

    LEFT JOIN payments_per_order AS p
        ON o.order_id = p.order_id

    WHERE o.order_status = 'delivered'
)

SELECT
    COUNT(*) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE payment_value_brl IS NULL
    ) AS orders_without_payment,

    COUNT(difference_brl) AS comparable_orders,

    COUNT(*) FILTER (
        WHERE difference_brl = 0
    ) AS exact_matches,

    COUNT(*) FILTER (
        WHERE difference_brl <> 0
          AND ABS(difference_brl) <= 0.01
    ) AS matches_within_one_cent,

    COUNT(*) FILTER (
        WHERE ABS(difference_brl) > 0.01
    ) AS differences_over_one_cent,

    SUM(difference_brl) AS net_difference_brl

FROM reconciliation;


-- =====================================================
-- 5. PAYMENT DATA VALIDATION
-- =====================================================

WITH payment_checks AS (
    SELECT
        COUNT(*) AS payment_records,
        COUNT(DISTINCT order_id) AS orders_with_payments,
        SUM(payment_value) AS total_payment_value,

        COUNT(*) FILTER (
            WHERE payment_type = 'credit_card'
              AND payment_installments = 0
        ) AS zero_installment_credit_card_records

    FROM public.payments
)

SELECT
    payment_records,
    orders_with_payments,
    total_payment_value,
    zero_installment_credit_card_records,

    CASE
        WHEN payment_records = 103886
         AND orders_with_payments = 99440
         AND total_payment_value = 16008872.12
         AND zero_installment_credit_card_records = 2
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation

FROM payment_checks;

COMMIT;