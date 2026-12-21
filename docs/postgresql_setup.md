# PostgreSQL Setup and Reproducible Import

## Overview

This guide explains how to recreate the Commerce360
PostgreSQL database using the original Olist CSV files.

## Requirements

- PostgreSQL 19
- PostgreSQL psql command-line client
- Database: commerce360
- Login role: commerce360_user
- Original Olist CSV files
- Permission to create tables in the public schema

## Dataset

Brazilian E-Commerce Public Dataset by Olist:

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Place the following files inside data/raw/:

- olist_customers_dataset.csv
- olist_products_dataset.csv
- olist_orders_dataset.csv
- olist_order_items_dataset.csv
- olist_order_payments_dataset.csv

## Database Configuration

Local development configuration:

- Host: 127.0.0.1
- Port: 5433
- Database: commerce360
- User: commerce360_user

## Step 1: Create the Schema

Run sql/01_schema.sql using psql against a fresh database.

This script creates five relational tables with primary
keys and foreign keys.

## Step 2: Import the Dataset

Run sql/import_data.psql from the repository root.

The intended import order is:

1. customers
2. products
3. orders
4. order_items
5. payments

The import uses CSV headers and client-side COPY commands.

Import only into empty tables.

## Step 3: Validate the Data

Execute sql/02_data_validation.sql.

Expected row counts:

| Table | Expected Rows |
| --- | ---: |
| customers | 99,441 |
| products | 32,951 |
| orders | 99,441 |
| order_items | 112,650 |
| payments | 103,886 |
| Total | 548,369 |

## Step 4: Run SQL Analyses

Execute the analytical SQL files:

- sql/03_commercial_analysis.sql
- sql/04_monthly_trends.sql
- sql/05_product_categories.sql
- sql/06_geographic_analysis.sql
- sql/07_payment_analysis.sql

## Important Notes

- Never commit database passwords.
- Preserve the original CSV files.
- Do not import into populated tables.
- Monetary columns use PostgreSQL NUMERIC.
- Recorded payment totals are not verified accounting revenue.
- This guide is for a fresh database setup.