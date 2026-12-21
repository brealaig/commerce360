# Commerce360

**Commercial Intelligence and Predictive Analytics for E-Commerce**

Commerce360 is an incremental data analytics portfolio project that transforms historical Brazilian e-commerce data into reproducible analyses and business insights. The current work covers exploratory data analysis, logistics performance, relational data integrity, commercial trends, product categories, customer geography, and payment methods.

Future stages will introduce SQL, business intelligence dashboards, predictive modeling, and deployment. These capabilities are **planned, not yet implemented**.

## 1. Problem Statement

E-commerce platforms generate data about orders, customers, products, payments, and deliveries. Making reliable business decisions from these data requires understanding their quality, relationships, analytical granularity, and limitations.

Commerce360 addresses three related challenges:

- **Data reliability:** Identify missing values, chronological anomalies, invalid keys, and potentially misleading joins.
- **Commercial and logistics performance:** Measure delivery outcomes, order activity, category contribution, geographic distribution, and recorded payments.
- **Predictive analytics (planned):** Develop and evaluate models that estimate the risk of late delivery.

## 2. Project Objectives

1. Explore and validate historical e-commerce data without altering the raw sources.
2. Build reproducible datasets and avoid row multiplication when combining one-to-many relationships.
3. Analyze delivery times, deadlines, order volumes, item values, product categories, customer locations, and payments.
4. Communicate findings with clearly defined metrics, visualizations, and limitations.
5. Extend the project with PostgreSQL, Power BI, machine learning, APIs, and cloud deployment in subsequent stages.

## 3. Dataset

**Brazilian E-Commerce Public Dataset by Olist**  
Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The public dataset contains approximately 100,000 orders recorded between 2016 and 2018 and includes related tables for customers, order items, products, payments, sellers, reviews, and delivery information.

The analyses developed so far primarily use these five CSV files:

- `olist_orders_dataset.csv`
- `olist_customers_dataset.csv`
- `olist_order_items_dataset.csv`
- `olist_products_dataset.csv`
- `olist_order_payments_dataset.csv`

Raw CSV files are kept in `data/raw/`, are excluded from version control, and are not redistributed with this repository.

## 4. Technology Stack

**Currently used:** Python 3.13, Pandas, NumPy, Matplotlib, JupyterLab, Git, and GitHub.

**Planned:** PostgreSQL, Power BI, Scikit-learn, FastAPI, Docker, Microsoft Azure, and GitHub Actions.

## 5. Project Structure and Notebooks

```text
commerce360/
├── data/
│   └── raw/                  # Original Olist CSV files (Git-ignored)
├── notebooks/                # Numbered analyses, 01 through 08
├── .gitignore
├── README.md
└── requirements.txt
```

The notebooks are organized by analytical purpose and should be executable independently, with source data loaded from `../data/raw/`:

| Notebook | Analysis | Focus |
|---|---|---|
| 01 | Initial Exploration | Dataset structure, missing values, order statuses, and initial quality checks |
| 02 | Logistics Analysis | Timestamp conversion, chronological consistency, and anomalies |
| 03 | Delivery Time Analysis | Delivery duration, distribution, and deadline compliance |
| 04 | Relational Integrity Verification | Primary/foreign keys, cardinality, joins, and missing relationships |
| 05 | Monthly Commercial Trends | Order-level integration, commercial KPIs, and monthly trends |
| 06 | Product Category Analysis | Item volume, monetary contribution, category rankings, and missing labels |
| 07 | Geographic Analysis | Delivered orders and item values by customer state and city |
| 08 | Payment Methods Analysis | Payment methods, installments, multiple records, and reconciliation |

The numbering denotes a recommended learning sequence, not a runtime dependency between notebooks.

## 6. Progress and Key Findings

### Issue #1 — Initial Data Exploration

**Status: Completed and merged.**

- Examined **99,441 orders**.
- Confirmed that `order_id` has no missing or duplicate values.
- Investigated missing timestamps, order statuses, and potential status–timestamp exceptions.

### Issue #2 — Temporal Analysis and Logistics Performance

**Status: Completed and merged.**

The delivery-time analysis used **96,470 delivered orders with a valid delivery timestamp**.

| Metric | Result |
|---|---:|
| Mean delivery time | 12.56 days |
| Median delivery time | 10.22 days |
| 90th percentile | 23.10 days |
| 95th percentile | 29.27 days |
| 99th percentile | 46.05 days |
| Early deliveries | 91.89% |
| On-time deliveries | 1.34% |
| Late deliveries | 6.77% |
| Delivery deadline compliance | 93.23% |

Delivery times were right-skewed. **306 deliveries** took more than 60 days; **302** of these were classified as late. Deadline classification compares calendar dates, not exact hours.

### Issue #3 — Commercial Analytics and Relational Data Exploration

**Status: Analyses developed; clean execution, final documentation review, and Pull Request pending.**

#### Relational integrity

- Validated candidate primary keys and four evaluated foreign-key relationships across five tables, with no missing or orphan keys in those checks.
- Verified one-to-one and one-to-many cardinalities and tested joins without unintended row multiplication.
- Identified **775 orders without item records** and **one delivered order without payment records**.

#### Commercial activity and monthly trends

- Built an order-level commercial dataset preserving **99,441 unique orders**.
- Identified **96,478 delivered orders (97.02%)**.
- Delivered-order item value: **BRL 13,221,498.11**, excluding freight.
- Associated freight value: **BRL 2,198,275.64**.
- Average item value per delivered order: **BRL 137.04**.
- Recorded payments associated with delivered orders: **BRL 15,422,461.77**; these are not independently verified revenue.
- **November 2017** had the highest purchase-month delivered-order volume (**7,289**) and item value (**BRL 987,765.37**) within the analyzed cohort.

#### Product categories

- Analyzed **110,197 item records** associated with delivered orders.
- `cama_mesa_banho` led by item volume (**10,953** items).
- `beleza_saude` led by recorded item value (**BRL 1,233,131.72**).
- The top ten categories by item value accounted for **62.43%** of delivered-order item value.
- **1,537 items (1.39%)** lacked category labels, representing **BRL 170,726.63 (1.29%)** of item value; these records were retained as `unknown`.

#### Customer geography

- Analyzed **27 Brazilian federative units** and **4,272 distinct state–city combinations** in delivered orders.
- São Paulo state (SP) accounted for **40,501 delivered orders (41.98%)**.
- São Paulo city (SP) accounted for **15,045 delivered orders (15.59%)**.
- Regional order counts and average item values differ; these figures do not represent per-capita demand or unique-person counts.

#### Payment methods and reconciliation

- Examined **103,886 payment records** for **99,440 orders**, totaling **BRL 16,008,872.12** across all order statuses.
- Credit cards accounted for **73.92% of payment records** and **78.34% of recorded payment value**.
- **2,961 orders** had multiple payment records: **2,246** used two distinct methods and **715** repeated a single method.
- Among **96,477 delivered orders with payment records**, **95,908** matched item-plus-freight values exactly at cent precision, **270** differed by one cent, and **299** differed by more than one cent.
- **99.69%** of these comparable orders matched within one cent. Their net payment-minus-item-and-freight difference was **BRL 2,831.48**.

**Interpretation:** `payment_value`, item `price`, and `freight_value` describe different measures. Recorded payments do not, by themselves, confirm settlement, refunds, profitability, or accounting revenue. Some orders use multiple payment records or methods, so payment rows must not be counted as unique orders.

## 7. Getting Started (Windows PowerShell)

### Prerequisites

- Python 3.13 and `pip`
- Git
- JupyterLab (installed through the project dependencies)

### Clone and set up

```powershell
git clone <repository-url>
cd commerce360
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
```

Replace `<repository-url>` with this repository's HTTPS URL.

### Prepare the data

1. Download the Olist dataset from the Kaggle source linked above.
2. Extract the relevant original CSV files into `data/raw/`.
3. Keep the original filenames unchanged; the notebooks resolve them relative to their `notebooks/` directory.

### Run notebooks

From the project root, with the virtual environment active:

```powershell
jupyter lab
```

Open a notebook from `notebooks/`, restart its kernel, and run all cells. The notebooks are designed to be independent; executing an earlier notebook is not required to define variables for a later one.

## 8. Development Roadmap

- [x] Development environment and initial exploratory analysis — Issue #1.
- [x] Temporal quality and delivery performance — Issue #2.
- [x] Relational verification and commercial analysis notebooks — Issue #3 (analysis developed).
- [ ] Final notebook execution, README verification, PR, and merge — Issue #3.
- [ ] PostgreSQL integration and SQL analysis.
- [ ] Interactive Power BI dashboards.
- [ ] Machine learning for delivery-delay prediction.
- [ ] Reproducible pipelines and predictive APIs.
- [ ] Docker, cloud deployment, and CI/CD.

## 9. Methodological and Data Limitations

- The project uses historical public data for education and portfolio development; it is not a commercial engagement with Olist.
- Analytical populations are defined explicitly. For example, delivered-order item values exclude canceled or unavailable orders, while some payment-method analyses include all order statuses.
- A delivered status is a useful operational proxy, not proof of settled payment or recognized revenue.
- Order-item price excludes freight; payment totals and item-plus-freight totals are assessed separately.
- `customer_id` identifies an order-associated customer record; it must not automatically be interpreted as a unique individual.
- Data quality anomalies and missing relationships are documented rather than silently repaired or removed.
- Recorded geographic activity cannot establish market share, causality, regional purchasing power, or per-capita demand.
- SQL pipelines, dashboards, predictive models, and deployment are future work, not completed features.

---

**Commerce360 — From Raw Data to Business Intelligence and Predictive Analytics.**

<!-- commerce360-postgresql -->

## PostgreSQL Integration

Commerce360 includes a PostgreSQL relational database
implementation of the original Olist e-commerce dataset.

The SQL analyses reproduce selected business metrics
previously explored using Python and Pandas.

### Database Structure

The implementation contains five related tables:

- `customers`
- `products`
- `orders`
- `order_items`
- `payments`

The database uses primary keys, foreign keys, PostgreSQL
`NUMERIC` monetary columns, and the original Olist identifiers.

### Reproducible Setup

See the [PostgreSQL setup guide](docs/postgresql_setup.md)
for the complete database creation, CSV import, and
validation instructions.

The main scripts are:

| File | Purpose |
| --- | --- |
| [01_schema.sql](sql/01_schema.sql) | Define relational tables and constraints |
| [import_data.psql](sql/import_data.psql) | Import the original CSV files |
| [02_data_validation.sql](sql/02_data_validation.sql) | Validate data integrity and reference metrics |
| [03_commercial_analysis.sql](sql/03_commercial_analysis.sql) | Analyze overall commercial performance |
| [04_monthly_trends.sql](sql/04_monthly_trends.sql) | Analyze monthly commercial trends |
| [05_product_categories.sql](sql/05_product_categories.sql) | Analyze product categories |
| [06_geographic_analysis.sql](sql/06_geographic_analysis.sql) | Analyze customer geography |
| [07_payment_analysis.sql](sql/07_payment_analysis.sql) | Analyze payments and reconciliation |

### Data Validation

The PostgreSQL import was validated against the Pandas
reference analysis.

| Dataset | Imported Rows |
| --- | ---: |
| Customers | 99,441 |
| Products | 32,951 |
| Orders | 99,441 |
| Order items | 112,650 |
| Payments | 103,886 |
| **Total** | **548,369** |

The checks also confirmed primary-key uniqueness,
referential integrity, and selected commercial indicators.

Recorded payment amounts are not treated as verified
accounting revenue.

The original CSV files must be obtained separately from
the [Olist public dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
