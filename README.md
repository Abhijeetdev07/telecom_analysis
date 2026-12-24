# Telecom Customer Churn Analysis

An end-to-end data analytics project analyzing customer attrition in a telecommunications dataset (`7,043` customers, `21` features) to identify high-risk segments, quantify monthly revenue at risk, and provide actionable retention recommendations.

---

## Business Problem

Customer churn directly reduces recurring revenue and increases acquisition costs. The goal of this project is to understand **who is leaving, when they leave, and which service or billing factors drive attrition**—so retention teams can intervene early with targeted offers.

---

## Project Workflow & Tech Stack

1. **Data Cleaning & EDA — Python (`Pandas`, `NumPy`, `Matplotlib`, `Seaborn`)** ([python.ipynb](python.ipynb))
   - Standardized all `21` column names, converted `totalcharges` to numeric, and imputed `11` zero-tenure missing values with `0`.
   - Consolidated redundant service categories (`No phone service` / `No internet service` → `No`) and verified zero duplicates or IQR outliers.
   - Performed univariate, bivariate, and correlation analysis (`tenure` vs. `totalcharges` correlation: `0.83`).
   - Exported the cleaned dataset to [telcom_churn_clean.csv](telcom_churn_clean.csv).

2. **Automated ETL — Python to MySQL (`SQLAlchemy`, `PyMySQL`, `.env`)**
   - Automated ingestion of all `7,043` cleaned records directly into MySQL (`telco_churn.telco_customers`), eliminating manual CSV imports.
   - Stored database credentials securely via `.env` (excluded from Git via `.gitignore`).

3. **SQL Business Analysis — MySQL** ([bus_Q.sql](bus_Q.sql))
   - Wrote SQL queries to evaluate overall churn rate, contract types, payment methods, tenure cohorts, internet services, average monthly charges, and senior citizen segments.

4. **Interactive BI Dashboard — Power BI (`DAX`, KPI Cards, Charts, Slicers)** ([powerbi_dashboard_guide.md](powerbi_dashboard_guide.md))
   - Built a single-page interactive dashboard featuring `6` KPI cards, `6` analytical visuals, custom DAX measures (`Churn Rate %`, `Monthly Revenue Lost`, `Avg Tenure Churned`), calculated columns (`Tenure Group`, `Senior Status`), and `6` interactive slicers with a **Clear all slicers** reset button.

---

## Key Dashboard Findings

| Metric / Segment | Result |
| :--- | :--- |
| **Total Customers** | **7,043** |
| **Churned Customers** | **1,869** (**26.54%** overall churn rate) |
| **Monthly Revenue Lost (At Risk)** | **$139.13K** *(out of $456.12K total monthly revenue)* |
| **Avg Monthly Charge (Churned)** | **$74.44** *(vs. $64.76 overall)* |
| **Avg Tenure (Churned)** | **17.98 months** *(vs. 32.37 overall)* |
| **Tenure 0–12 Months** | **47.44%** churn rate (vs. **9.51%** at 49–72 months) |
| **Contract Type** | **Month-to-month** drives **42.71%** churn (`1,655` customers) vs. **2.83%** on Two-year |
| **Payment Method** | **Electronic check** shows **45.29%** churn (`1,071` customers) |
| **Internet & Tech Support** | **Fiber optic without Tech Support** reaches **49.37%** churn (vs. **22.63%** with Tech Support) |
| **High-Risk Demographics** | Senior citizens without partners/dependents churn at **49.20%** |

---

## Actionable Recommendations

- **Strengthen First-Year Onboarding:** Target customers in their **0–12 month** window (`47.44%` churn) with proactive check-ins and early loyalty perks.
- **Incentivize Long-Term Contracts:** Offer migration incentives from **Month-to-month** (`42.71%` churn) to **1-year or 2-year** plans.
- **Bundle Tech Support with Fiber Optic:** Promote discounted `Tech Support` and `Online Security` add-ons to Fiber optic subscribers to reduce churn from **49.37%** toward **22.63%**.
- **Encourage Auto-Pay Adoption:** Provide small billing credits to shift **Electronic check** users (`45.29%` churn) onto automatic bank/card payments.

---

## Project Structure

```text
├── Telco_Customer_Churn_Dataset  (3).csv   # Raw dataset (7,043 rows × 21 cols)
├── python.ipynb                            # Cleaning, EDA, CSV export & MySQL ETL
├── telcom_churn_clean.csv                  # Cleaned dataset ready for SQL / Power BI
├── bus_Q.sql                               # MySQL queries answering business questions
├── powerbi_dashboard_guide.md              # Power BI DAX, KPI & layout specification
├── .gitignore                              # Excludes .env and internal notes
└── README.md                               # Project documentation
```

---

## How to Run Locally

1. Clone the repository and install Python dependencies (`pandas`, `numpy`, `matplotlib`, `seaborn`, `sqlalchemy`, `pymysql`).
2. Create a `.env` file with your local MySQL settings:
   ```env
   MYSQL_USER=root
   MYSQL_PASSWORD=your_password
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DATABASE=telco_churn
   ```
3. Create the database in MySQL (`CREATE DATABASE IF NOT EXISTS telco_churn;`) and run [python.ipynb](python.ipynb) to clean the data and load `telco_customers`.
4. Run [bus_Q.sql](bus_Q.sql) in MySQL Workbench and connect Power BI Desktop to `telco_churn.telco_customers` (or [telcom_churn_clean.csv](telcom_churn_clean.csv)).
