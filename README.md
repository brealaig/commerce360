
# Commerce360

**Commercial Intelligence and Predictive Analytics Platform for E-Commerce**

Commerce360 is an end-to-end data analytics portfolio project focused on transforming historical e-commerce data into reliable business insights through exploratory data analysis, relational databases, SQL analytics, and interactive Business Intelligence dashboards.

The project is developed incrementally, with Machine Learning, API development, and cloud deployment planned for subsequent stages.

## 1. Project Overview

E-commerce platforms generate large volumes of data related to orders, customers, products, payments, and deliveries.

Analyzing these data requires consistent preparation, reliable relationships, reproducible calculations, and interpretable business indicators.

Commerce360 addresses three main challenges:

- **Commercial Intelligence:** Understanding purchasing trends, merchandise value, product performance, and geographic distribution.
- **Logistics Analytics:** Measuring delivery times, evaluating punctuality, and identifying potential operational issues.
- **Predictive Analytics:** Developing and evaluating models to estimate delivery delay risk.

The current implementation includes Python-based exploratory analysis, PostgreSQL integration, SQL analytics, and a five-page Power BI dashboard.

## 2. Project Objectives

- Explore and validate historical e-commerce datasets.
- Identify missing values, duplicates, anomalies, and integrity issues.
- Create a relational database using PostgreSQL.
- Develop reproducible SQL queries for business analysis.
- Design and validate commercial and logistics KPIs.
- Build interactive Power BI dashboards.
- Reconcile analytical results across Python, SQL, and DAX.
- Develop delivery delay prediction models in a future stage.
- Prepare predictive services for eventual API integration and deployment.

## 3. Dataset

**Brazilian E-Commerce Public Dataset by Olist**

Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains approximately 100,000 historical orders from a Brazilian e-commerce marketplace, covering 2016–2018.

The source includes order, customer, product, seller, payment, review, and delivery information.

### Relational Data

The current PostgreSQL implementation integrates five source tables:

| Table | Records |
|---|---:|
| customers | 99,441 |
| orders | 99,441 |
| order_items | 112,650 |
| products | 32,951 |
| payments | 103,886 |
| **Total** | **548,369** |

### Data Integrity

The relational model was validated to verify:

- Primary key consistency.
- Foreign key relationships.
- Referential integrity.
- Duplicate and missing identifier checks.
- Correct order, item, and payment granularity.
- Safe aggregations across one-to-many relationships.

The original source files are not redistributed through this repository.

## 4. Technology Stack

### Implemented

| Area | Technologies |
|---|---|
| Programming | Python |
| Data Analysis | Pandas, NumPy |
| Visualization | Matplotlib |
| Interactive Analysis | JupyterLab |
| Relational Database | PostgreSQL |
| SQL Analytics | SQL, JOIN, CTE, aggregations, window functions |
| Business Intelligence | Power BI Desktop |
| Data Modeling | Power Query, DAX, relational relationships |
| Version Control | Git, GitHub |

### Planned

| Area | Technologies |
|---|---|
| Machine Learning | Scikit-learn |
| Predictive API | FastAPI |
| Containerization | Docker |
| Cloud Deployment | Microsoft Azure |
| Automation | GitHub Actions |

Planned technologies are not presented as completed implementations.

## 5. Analytical Architecture

Commerce360 follows an incremental analytical workflow:

```text
Olist CSV Dataset
       |
       v
Python / Pandas
Exploration, Cleaning, Validation
       |
       v
PostgreSQL
Relational Modeling and SQL Analysis
       |
       v
Power BI
Data Model, DAX, Interactive Dashboards
       |
       v
Business Insights and KPI Validation

       |
       v
Future: Machine Learning
Delivery Delay Prediction
       |
       v
Future: FastAPI and Cloud Deployment
```

The analytical workflow emphasizes reproducibility, data quality, and consistency between tools.

## 6. Project Structure

The main repository areas are organized as follows:

```text
commerce360/
|
|-- data/
|   `-- raw/                  # Original dataset files (not tracked)
|
|-- notebooks/                # Python exploratory and analytical notebooks
|
|-- sql/                      # PostgreSQL setup and analytical SQL scripts
|
|-- powerbi/                  # Power BI report or project files
|
|-- docs/
|   |-- powerbi_setup.md      # Power BI setup and analytical documentation
|   `-- screenshots/
|       |-- 01_executive-overview.png
|       |-- 02_products-categories.png
|       |-- 03_logistics-delivery.png
|       |-- 04_payments-reconciliation.png
|       `-- 05_geographic-analysis.png
|
|-- .gitignore
|-- README.md
`-- requirements.txt
```

Additional scripts and notebooks are maintained in their corresponding project directories.

## 7. Exploratory Data Analysis

The initial analytical stage focused on understanding the data and validating its structure.

### Main Activities

- Dataset inspection and profiling.
- Data type validation.
- Missing value analysis.
- Duplicate detection.
- Order status distribution analysis.
- Timestamp processing.
- Delivery duration calculations.
- Delivery deadline compliance evaluation.
- Exploratory statistical summaries and visualizations.

### Logistics Findings

The delivery performance analysis identified 96,470 delivered orders with comparable delivery dates.

| Metric | Result |
|---|---:|
| Average delivery time | 12.56 days |
| Median delivery time | 10.22 days |
| 90th percentile | 23.10 days |
| 95th percentile | 29.07 days |
| 99th percentile | 46.05 days |
| Early deliveries | 91.89% |
| On-time deliveries on the estimated date | 1.34% |
| Late deliveries | 6.77% |
| Delivery deadline compliance | 93.23% |

Delivery deadline compliance includes orders arriving before or on the estimated delivery date.

The distribution of delivery durations is right-skewed, with a relatively small number of orders experiencing substantially longer delivery times.

These findings describe historical data and should not be interpreted as current operational performance.

## 8. PostgreSQL and SQL Analytics

The second major development stage integrated the selected Olist datasets into PostgreSQL.

### Implemented Components

- Relational database setup.
- Source data import procedures.
- Primary and foreign key validation.
- Referential integrity checks.
- SQL queries for commercial and logistics indicators.
- Payment and merchandise value reconciliation.
- Analytical comparisons against Python results.

### Data Model

The core relationships are:

```text
customers (1) ---- (1) orders
                         |
                         +---- (N) order_items
                         |             |
                         |             +---- (1) products
                         |
                         +---- (N) payments
```

The database design preserves the distinction between orders, order items, and payment records.

For calculations involving both items and payments, values are aggregated at the order level to prevent row multiplication caused by direct joins between detail tables.

## 9. Power BI — Business Intelligence Dashboard

Commerce360 includes a five-page interactive Power BI report developed from the PostgreSQL relational database.

The dashboard provides business indicators across commercial activity, product performance, logistics, payment consistency, and geographic distribution.

### 9.1 Executive Overview

![Executive Overview](docs/screenshots/01_executive_overview.png)

**Purpose:** Provide an executive summary of commercial performance.

Main indicators and visualizations:

- Total orders.
- Delivered orders.
- Delivered merchandise value.
- Delivered freight value.
- Average delivered order value.
- Monthly delivered order trends.
- Geographic filtering by customer state.

### 9.2 Products & Categories

![Products and Categories](docs/screenshots/02_products_categories.png)

**Purpose:** Compare product category performance by value and volume.

Main indicators and visualizations:

- Delivered merchandise value.
- Delivered item count.
- Top 10 product categories by delivered merchandise value.
- Top 10 product categories by delivered item volume.

Category rankings distinguish commercial value from item quantity.

### 9.3 Logistics & Delivery

![Logistics and Delivery](docs/screenshots/03_logistics_delivery.png)

**Purpose:** Evaluate delivery performance and identify geographic differences in punctuality.

Main indicators and visualizations:

- Average delivery time.
- On-time deliveries.
- Late deliveries.
- On-time delivery rate.
- Late delivery rate.
- Delivery punctuality by customer state.
- States ranked by late delivery rate.
- Monthly average delivery time.

Delivery punctuality is calculated using delivered orders with comparable actual and estimated delivery dates.

### 9.4 Payments & Reconciliation

![Payments and Reconciliation](docs/screenshots/04_payments_reconciliation.png)

**Purpose:** Analyze payment behavior and verify monetary consistency between recorded payments and order totals.

Main indicators and visualizations:

- Payment record count.
- Distinct orders with payments.
- Recorded payment value.
- Payment value by payment method.
- Credit card installment distribution.
- Orders with multiple payment records.
- Orders using multiple payment methods.
- Orders with repeated payment methods.
- Comparable delivered orders.
- Exact monetary matches.
- Small and larger payment discrepancies.
- Net recorded payment difference.
- Reconciliation classification control.

Monetary reconciliation is calculated at the order level to avoid duplicated values.

### 9.5 Geographic Analysis

![Geographic Analysis](docs/screenshots/05_geographic_analysis.png)

**Purpose:** Analyze the geographic concentration of delivered orders and merchandise value.

Main indicators and visualizations:

- Delivered orders by customer state.
- Delivered merchandise value by customer state.
- Top 10 cities by delivered orders.
- Geographic coverage across Brazilian states and the Federal District.

City-state combinations are used to distinguish locations sharing the same city name.

Geographic analysis is based on customer locations, not seller or shipping-origin locations.

## 10. Validated Business Indicators

Power BI measures were compared against the existing Python and PostgreSQL analyses.

The following values correspond to the unfiltered historical dataset.

### Commercial Performance

| Indicator | Value |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Delivered Items Value | BRL 13,221,498.11 |
| Delivered Freight Value | BRL 2,198,275.64 |
| Average Delivered Order Value | BRL 137.04 |
| Delivered Items Count | 110,197 |

### Logistics

| Indicator | Value |
|---|---:|
| Average Delivery Time | 12.56 days |
| On-Time Deliveries | 89,936 |
| Late Deliveries | 6,534 |
| On-Time Delivery Rate | 93.23% |
| Late Delivery Rate | 6.77% |

### Payments

| Indicator | Value |
|---|---:|
| Payment Records | 103,886 |
| Orders with Payments | 99,440 |
| Recorded Payment Value | BRL 16,008,872.12 |
| Orders with Multiple Payment Records | 2,961 |
| Orders with Multiple Payment Methods | 2,246 |
| Orders with Repeated Payment Method | 715 |

### Payment Reconciliation

| Indicator | Value |
|---|---:|
| Comparable Delivered Orders | 96,477 |
| Exact Payment Matches | 95,908 |
| Differences Within One Cent | 270 |
| Differences Over One Cent | 299 |
| Reconciliation Classification Check | 0 |
| Net Payment Difference | BRL 2,831.48 |

Reconciliation classification:

```text
Exact matches                   95,908
Differences within one cent        270
Differences over one cent          299
--------------------------------------
Comparable delivered orders     96,477

Unclassified comparable orders       0
```

Approximately 99.41% of comparable delivered orders show exact agreement between recorded payment amounts and item-plus-freight totals after cent-level rounding.

This indicates consistency under the implemented reconciliation criteria, not independent confirmation of accounting correctness.

## 11. Getting Started

### 11.1 Requirements

- Git
- Python and pip
- JupyterLab
- PostgreSQL
- Power BI Desktop (Windows)

### 11.2 Clone the Repository

```powershell
git clone https://github.com/brealaig/commerce360.git
cd commerce360
```

### 11.3 Create a Python Virtual Environment

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

### 11.4 Install Python Dependencies

```powershell
python -m pip install -r requirements.txt
```

### 11.5 Obtain the Dataset

1. Download the Olist dataset from Kaggle.
2. Extract the original CSV files.
3. Create `data/raw/` if necessary.
4. Place the original CSV files in the corresponding local data directory.

The original dataset is not included in the repository.

### 11.6 Run Exploratory Notebooks

```powershell
jupyter lab
```

Open and execute the analytical notebooks in the documented order.

### 11.7 Configure PostgreSQL

Initialize the database using the SQL scripts and setup documentation available in the repository.

The development environment uses:

```text
Host:     127.0.0.1
Port:     5433
Database: commerce360
```

These settings describe the local development environment and may differ on another machine.

Database credentials must be configured separately and must not be committed to Git.

### 11.8 Open Power BI

1. Open the report or project stored in `powerbi/`.
2. Review the PostgreSQL connection settings.
3. Configure the local database server and credentials.
4. Confirm the required tables are available.
5. Refresh the data.
6. Compare the main KPIs with the validation reference tables above.

For further details, see:

[Power BI Setup and Reproducibility](docs/powerbi_setup.md)

## 12. Development Roadmap

### Completed Analytical Stages

- [x] Project initialization and environment setup.
- [x] Initial exploratory data analysis.
- [x] Temporal and logistics analysis.
- [x] Commercial data exploration.
- [x] PostgreSQL relational data integration.
- [x] SQL analytics and data validation.
- [x] Five-page Power BI dashboard development.
- [x] DAX measures and reconciliation checks.
- [x] Dashboard visual organization.

### Current Work

- [ ] Finalize Power BI repository integration.
- [ ] Complete reproducibility documentation.
- [ ] Review and merge the Business Intelligence Pull Request.

### Upcoming Stages

- [ ] Define the delivery delay prediction problem and prediction time.
- [ ] Build a leakage-safe Machine Learning dataset.
- [ ] Perform feature engineering and temporal data splitting.
- [ ] Train and compare baseline classification models.
- [ ] Evaluate models using imbalance-aware metrics.
- [ ] Analyze predictive errors and model interpretability.
- [ ] Prepare reproducible inference pipelines.
- [ ] Develop a predictive API using FastAPI.
- [ ] Explore Docker containerization and Azure deployment.

## 13. Next Stage — Machine Learning

The next development stage will focus on predicting whether an order is likely to arrive after its estimated delivery date.

The task is planned as a supervised binary classification problem.

### Planned Methodology

1. Define the prediction point and available information.
2. Construct one observation per order.
3. Prevent data leakage from future delivery events.
4. Analyze class imbalance and feature distributions.
5. Create chronological training, validation, and test partitions.
6. Implement reproducible preprocessing pipelines.
7. Train baseline and candidate classification models.
8. Evaluate precision, recall, F1, PR-AUC, and ROC-AUC.
9. Analyze errors and model behavior across business segments.
10. Document results, limitations, and reproducibility.

No predictive model performance claims are made before training and validation are completed.

## 14. Data and Project Limitations

- This is an educational and portfolio project using public historical data.
- The project is not affiliated with or commissioned by Olist.
- Original datasets are not redistributed in this repository.
- Monetary values are expressed in Brazilian reais (BRL).
- Delivered merchandise value is not equivalent to net accounting revenue.
- Delivery indicators depend on the availability and validity of recorded timestamps.
- Geographic indicators represent customer locations.
- Payment reconciliation measures consistency among recorded values, not confirmed accounting accuracy.
- Data source configuration and credentials must be provided by each user.
- Report filters may change the values displayed in Power BI.
- Historical findings should not be interpreted as current commercial performance.

## 15. Repository and Documentation

Repository:

https://github.com/brealaig/commerce360

Additional setup and analytical documentation can be found in the `docs/`, `sql/`, and `notebooks/` directories.

---

**Commerce360 — From Raw Data to Business Intelligence and Predictive Analytics.**
