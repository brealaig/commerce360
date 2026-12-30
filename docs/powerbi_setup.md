
# Commerce360 — Power BI Setup

## Overview

Commerce360 includes an interactive Power BI dashboard developed using the Brazilian E-Commerce Public Dataset by Olist.

The report analyzes commercial performance, product categories, delivery logistics, payment behavior, financial reconciliation, and geographic distribution.

## Technology Stack

- Power BI Desktop
- PostgreSQL
- Power Query
- DAX
- SQL
- Python and Pandas for analytical validation

## Prerequisites

1. Power BI Desktop installed.
2. PostgreSQL database initialized using the project's SQL setup instructions.
3. Olist source data imported into the required tables.
4. PostgreSQL connectivity configured in Power BI Desktop.

## Database Connection

The report was developed using a local PostgreSQL database.

Development configuration:

- Host: `127.0.0.1`
- Port: `5433`
- Database: `commerce360`

Database credentials are not stored in this documentation.

Other users must configure their own connection details and credentials.

## Data Model

The analytical model contains five tables:

- `customers`
- `orders`
- `order_items`
- `products`
- `payments`

Main relationships:

- `customers.customer_id` → `orders.customer_id`
- `orders.order_id` → `order_items.order_id`
- `orders.order_id` → `payments.order_id`
- `products.product_id` → `order_items.product_id`

The data model preserves the granularity of orders, items, and payment records.

Monetary reconciliation calculations are performed at the order level to avoid duplicated amounts.

## Dashboard Pages

### 1. Executive Overview

Commercial KPIs, delivered merchandise value, freight value, average order value, and monthly delivered-order trends.

### 2. Products & Categories

Top product categories by delivered merchandise value and delivered item count.

### 3. Logistics & Delivery

Average delivery time, on-time and late delivery rates, geographic punctuality comparisons, and monthly logistics trends.

### 4. Payments & Reconciliation

Payment methods, installment distributions, multiple payment records, and order-level financial reconciliation.

### 5. Geographic Analysis

Delivered orders and merchandise value across Brazilian states and cities.

Geographic fields represent customer locations.

## Analytical Validation

Key results were compared against the project's Pandas and PostgreSQL analyses.

| Metric | Reference |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Delivered Items Value | BRL 13,221,498.11 |
| Delivered Items Count | 110,197 |
| On-Time Deliveries | 89,936 |
| Late Deliveries | 6,534 |
| Payment Records | 103,886 |
| Comparable Delivered Orders | 96,477 |
| Exact Payment Matches | 95,908 |
| Reconciliation Classification Check | 0 |

These values apply to the unfiltered historical dataset.

## Refreshing the Report

1. Open the Power BI report or project.
2. Review the PostgreSQL data source settings.
3. Update the server, port, database, or credentials when necessary.
4. Confirm that the five required source tables are available.
5. Refresh the dataset.
6. Verify the key metrics against the reference results.

## Analytical Limitations

- The dataset contains historical Brazilian e-commerce activity.
- Merchandise value does not represent net accounting revenue.
- Payment reconciliation verifies recorded consistency, not accounting correctness.
- Delivery performance depends on the availability and quality of recorded dates.
- Geographic analyses use customer locations rather than seller or shipping-origin locations.
- Visual filters can change the displayed KPI results.

## Reproducibility

The report relies on the PostgreSQL data model prepared in the earlier stages of Commerce360.

See the repository's SQL documentation for database initialization and data import instructions.
