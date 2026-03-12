# Customer Churn Analysis Dashboard

End-to-end customer churn analysis project built with **Python, MySQL, and Power BI** to identify high-risk customer segments, measure revenue at risk, and support data-driven retention strategies.

---

## Project Overview

Customer churn is a major challenge for subscription-based businesses because it directly affects revenue and customer lifetime value. This project analyzes customer churn patterns in a telecom dataset to answer four key business questions:

- Which customers are most likely to churn?
- What factors are associated with churn?
- How much revenue is at risk?
- What actions can help improve retention?

This project combines **data cleaning in Python**, **exploratory analysis in SQL**, and **interactive reporting in Power BI**.

---

## Business Objective

The objective of this report is to analyze customer churn behavior, identify high-risk segments, estimate the financial impact of churn, and provide actionable insights to improve customer retention.

---

## Tools Used

- **Python** — data cleaning, feature engineering, KPI analysis
- **Pandas** — data transformation and preparation
- **Matplotlib** — exploratory visualization
- **MySQL** — database creation and SQL analysis
- **Power BI** — dashboard development and storytelling
- **Chiclet Slicer** — custom slicer visual used in Power BI for navigation and filtering

---

## Dataset

This project uses the **Telco Customer Churn** dataset, which contains customer-level information such as:

- Demographics
- Account details
- Contract type
- Internet and phone services
- Billing information
- Churn status

Main fields used in the analysis include:

- `tenure`
- `Contract`
- `InternetService`
- `PaymentMethod`
- `MonthlyCharges`
- `TotalCharges`
- `Churn`

---

## Project Structure

```text
customer_churn_analysis/
│
├── data/
│   ├── raw/
│   │   └── churn_data.csv
│   └── processed/
│       ├── churn_cleaned.csv
│       ├── revenue_by_contract.csv
│       ├── revenue_by_internet.csv
│       └── revenue_by_tenure.csv
│
├── sql/
│   ├── creation_database.sql
│   └── queries.sql
│
├── src/
│   └── cleaning.py
│
├── visuals/
│   ├── 0.Home Page.png
│   ├── 1.Executive Summary.png
│   ├── 2.Customer Segmentation.png
│   ├── 3.Revenue at risk.png
│   ├── 4.Retention Insights.png
│
├── customer_churn_analysis.pbix
└── README.md 
```
---

## Data Preparation

The raw dataset was cleaned in Python before being loaded into MySQL and used in Power BI.

Main preprocessing steps:
- Converted `TotalCharges` to numeric
- Mapped `SeniorCitizen` from `0/1` to `No/Yes`
- Created `Churn_Binary` field
- Created `TenureGroup` for customer segmentation
- Exported cleaned data for SQL and dashboard use

---

## SQL Analysis

SQL was used to support the business analysis and validate dashboard insights.

Main SQL analyses included:
- Overall churn rate
- Churn by contract type
- Churn by payment method
- Revenue at risk
- Churn by tenure group
- Revenue at risk by contract type
- Revenue at risk by internet service
- Revenue at risk by tenure group

---

## Power BI Dashboard

The Power BI report was designed to tell a clear business story across five main sections.

### 1. Home Page
Introduces the report objective and summarizes what each dashboard tab covers.

### 2. Executive Summary
Provides a high-level view of the main KPIs, including:
- Total Customers
- Churned Customers
- Churn Rate
- Monthly Revenue at Risk
- Average Monthly Charges
- Average Tenure

### 3. Customer Segmentation
Explores churn behavior across:
- Gender
- Senior citizen status
- Partner and dependents
- Payment method
- Service-related dimensions

### 4. Revenue at Risk
Highlights the financial impact of churn and shows which segments contribute most to revenue loss.

### 5. Retention Insights
Summarizes key churn drivers, top high-risk segments, and business recommendations to improve retention.

### Power BI Features Used
- KPI cards
- Bar and column charts
- Donut chart
- Table visuals
- Key Influencers visual
- Chiclet Slicer for interactive navigation and filtering

---

## Key Insights

- Customers on **month-to-month contracts** have the highest churn risk.
- Customers with **shorter tenure** are significantly more likely to churn.
- **Fiber optic** customers show higher revenue exposure among churned segments.
- Customers without **Tech Support** or **Online Security** are more likely to leave.
- Revenue at risk is concentrated in a small number of high-risk customer groups.

---

## Business Recommendations

- Encourage month-to-month customers to move to longer-term contracts.
- Strengthen onboarding and engagement for customers in their first 12 months.
- Bundle support-related services for at-risk customers.
- Offer targeted retention incentives to high-value churn-risk segments.

---

## Dashboard Preview

### Home Page
![Home Page](visuals/0.Home Page.png)

### Executive Summary
![Executive Summary](visuals/1.Executive Summary.png)

### Customer Segmentation
![Customer Segmentation](visuals/2.Customer Segmentation.png)

### Revenue at Risk
![Revenue at Risk](visuals/3.Revenue at risk.png)

### Retention Insights
![Retention Insights](visuals/4.Retention Insights.png)

---

## Notes
- The Power BI report uses the Chiclet Slicer custom visual.
- If the slicer does not render correctly, Power BI may prompt you to enable or import the custom visual.
- Update local file paths in SQL scripts if needed before running imports locally.

## Contact
For questions or collaboration, connect with me on LinkedIn.
