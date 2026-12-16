-- Commerce360 | Issue #7
-- PostgreSQL 19 | Relational schema for five Olist CSV datasets
-- Run against database commerce360 as commerce360_user.
-- Defines table structure only; it does not import records.

BEGIN;

-- 1. Customers: one row per customer_id (not per unique individual).
CREATE TABLE public.customers (
    customer_id              VARCHAR(32) PRIMARY KEY,
    customer_unique_id       VARCHAR(32) NOT NULL,
    customer_zip_code_prefix VARCHAR(5)  NOT NULL,
    customer_city            TEXT        NOT NULL,
    customer_state           VARCHAR(2)  NOT NULL
);

-- 2. Products: product attributes may be missing.
-- Keep the source spelling "lenght" for direct CSV import.
CREATE TABLE public.products (
    product_id                 VARCHAR(32) PRIMARY KEY,
    product_category_name      TEXT,
    product_name_lenght        INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty         INTEGER,
    product_weight_g           INTEGER,
    product_length_cm          INTEGER,
    product_height_cm          INTEGER,
    product_width_cm           INTEGER
);

-- 3. Orders: each order references an existing customer record.
-- The source CSV timestamps do not contain timezone offsets.
CREATE TABLE public.orders (
    order_id                      VARCHAR(32) PRIMARY KEY,
    customer_id                   VARCHAR(32) NOT NULL,
    order_status                  TEXT        NOT NULL,
    order_purchase_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    order_approved_at             TIMESTAMP WITHOUT TIME ZONE,
    order_delivered_carrier_date  TIMESTAMP WITHOUT TIME ZONE,
    order_delivered_customer_date TIMESTAMP WITHOUT TIME ZONE,
    order_estimated_delivery_date TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
);

-- 4. Order items: order_id repeats; (order_id, order_item_id) is unique.
-- seller_id is not a foreign key: sellers is out of scope for Issue #7.
CREATE TABLE public.order_items (
    order_id            VARCHAR(32) NOT NULL,
    order_item_id       INTEGER     NOT NULL,
    product_id          VARCHAR(32) NOT NULL,
    seller_id           VARCHAR(32) NOT NULL,
    shipping_limit_date TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    price               NUMERIC(12, 2) NOT NULL,
    freight_value       NUMERIC(12, 2) NOT NULL,
    CONSTRAINT pk_order_items
        PRIMARY KEY (order_id, order_item_id),
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id),
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
);

-- 5. Payments: multiple payment records may belong to one order.
CREATE TABLE public.payments (
    order_id             VARCHAR(32) NOT NULL,
    payment_sequential   INTEGER     NOT NULL,
    payment_type         TEXT        NOT NULL,
    payment_installments INTEGER     NOT NULL,
    payment_value        NUMERIC(12, 2) NOT NULL,
    CONSTRAINT pk_payments
        PRIMARY KEY (order_id, payment_sequential),
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
);

COMMIT;
