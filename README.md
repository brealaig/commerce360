# Commerce360

**Commercial Intelligence and Predictive Analytics Platform for E-Commerce**

Commerce360 is a data analytics project focused on transforming historical e-commerce data into actionable business insights through exploratory data analysis, logistics performance evaluation, business intelligence, and predictive modeling.

The project follows an incremental development approach, progressively incorporating data analytics, data engineering, Machine Learning, and cloud technologies.

## 1. Problem Statement

E-commerce companies generate large volumes of information related to customers, orders, products, payments, and deliveries.

However, extracting valuable insights from this information requires reliable data processing, analytical methodologies, and appropriate visualization tools.

Commerce360 addresses three main analytical challenges:

- **Commercial Performance:** Understanding sales patterns and customer behavior.
- **Logistics Performance:** Evaluating delivery times, identifying inconsistencies, and measuring delivery deadline compliance.
- **Predictive Analytics:** Developing models to estimate the risk of delivery delays.

## 2. Project Objectives

The main objective is to develop an end-to-end data analytics solution that supports business decision-making using historical e-commerce data.

Specific objectives include:

1. Explore, clean, and validate historical datasets.
2. Analyze commercial and logistics performance.
3. Develop relevant business performance indicators.
4. Create interactive Business Intelligence dashboards.
5. Build and evaluate Machine Learning models for delivery delay prediction.
6. Implement reproducible data processing workflows.
7. Deploy predictive services using containerization and cloud technologies.

## 3. Dataset

**Brazilian E-Commerce Public Dataset by Olist**

Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains approximately 100,000 historical orders from a Brazilian e-commerce platform, covering the period from 2016 to 2018.

It includes information about orders, customers, products, sellers, payments, reviews, and deliveries.

The original dataset is preserved without modifications and is not included in this repository.

## 4. Technologies

### Currently Used

- **Python 3.13:** Data processing and analysis.
- **Pandas:** Data manipulation, transformation, and validation.
- **NumPy:** Numerical operations.
- **Matplotlib:** Data visualization.
- **JupyterLab:** Interactive analytical notebooks.
- **Git & GitHub:** Version control and project management.

### Planned Technologies

- **PostgreSQL:** Relational database management and SQL analysis.
- **Power BI:** Interactive dashboards and business intelligence.
- **Scikit-learn:** Machine Learning and predictive modeling.
- **FastAPI:** Predictive model API development.
- **Docker:** Application containerization.
- **Microsoft Azure:** Cloud deployment and infrastructure.
- **GitHub Actions:** Continuous integration and deployment.

## 5. Project Structure

```text
commerce360/
├── data/
│   └── raw/                       # Original datasets (not tracked)
├── notebooks/
│   ├── 01_exploration.ipynb       # Initial exploratory data analysis
│   ├── 02_logistics-analysis.ipynb # Timestamp and data quality analysis
│   └── 03_delivery-time-analysis.ipynb   # Delivery performance analysis
├── .gitignore
├── README.md
└── requirements.txt
```

## 6. Current Progress

### Issue #1 — Initial Data Exploration

**Completed and merged.**

The initial exploratory analysis covered:

- Dataset structure and dimensions.
- Column identification and data types.
- Missing values and duplicate records.
- Order status distribution.
- Initial data quality assessment.

**Key finding:** The orders dataset contains 99,441 records, with no missing or duplicate `order_id` values.

### Issue #2 — Temporal Analysis and Logistics Performance

**Analysis developed; integration pending.**

The analysis covers:

- Timestamp conversion and validation.
- Chronological inconsistency detection.
- Delivery time calculations.
- Delivery deadline classification.
- Statistical analysis and data visualization.

#### Preliminary Results

The delivery performance analysis included **96,470 valid delivered orders**.

| Metric | Result |
|---|---:|
| Average delivery time | 12.56 days |
| Median delivery time | 10.22 days |
| 90th percentile | 23.10 days |
| 95th percentile | 29.07 days |
| 99th percentile | 46.05 days |
| Early deliveries | 91.89% |
| On-time deliveries | 1.34% |
| Late deliveries | 6.77% |
| Delivery deadline compliance | 93.23% |

The analysis identified a right-skewed distribution of delivery times.

Additionally, 306 orders (0.32% of analyzed deliveries) required more than 60 days for delivery, of which 302 were classified as late.

These results are based on historical delivered orders with valid timestamps and do not represent the performance of all orders or current operations.

## 7. Getting Started

### Prerequisites

- Python 3.13
- Git
- A compatible Python package manager (`pip`)

### Clone the Repository

```powershell
git clone <repository-url>
cd commerce360
```

Replace `<repository-url>` with the HTTPS URL of this repository.

### Create a Virtual Environment

```powershell
python -m venv .venv
```

### Activate the Environment (Windows PowerShell)

```powershell
.\.venv\Scripts\Activate.ps1
```

### Install Dependencies

```powershell
python -m pip install -r requirements.txt
```

### Download the Dataset

1. Download the dataset from the Olist Kaggle page.
2. Extract the CSV files.
3. Create the `data/raw/` directory if it does not exist.
4. Place the original CSV files inside `data/raw/`.

### Launch JupyterLab

From the project root:

```powershell
jupyter lab
```

Open the notebooks in the `notebooks/` directory and execute their cells in order.

## 8. Development Roadmap

- [x] Initial environment setup and exploratory data analysis.
- [ ] Temporal analysis and logistics performance — pending final integration.
- [ ] Commercial analytics and relational data exploration.
- [ ] PostgreSQL integration and SQL analysis.
- [ ] Power BI dashboard development.
- [ ] Delivery delay prediction using Machine Learning.
- [ ] Data processing automation and model deployment.
- [ ] Docker containerization and Azure cloud deployment.

## 9. Data and Project Limitations

This project uses historical public data for educational and portfolio development purposes.

The analysis does not represent a commercial engagement with Olist.

The original datasets are maintained locally, and their redistribution is subject to the dataset's applicable terms.

Predictive capabilities, business intelligence dashboards, and cloud deployment will be implemented in future development stages.

---

**Commerce360 — From Raw Data to Business Intelligence and Predictive Analytics.**
- Docker
- Azure

## Status

Project in initialization phase.
