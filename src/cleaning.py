from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

# =========================================================
# CUSTOMER CHURN ANALYSIS - DATA CLEANING AND EXPLORATION
# =========================================================

# Get the folder where this script is located
BASE_DIR = Path(__file__).resolve().parent

# Define project paths
RAW_FILE = BASE_DIR.parent / "data" / "raw" / "churn_data.csv"
PROCESSED_FILE = BASE_DIR.parent / "data" / "processed" / "churn_cleaned.csv"
VISUALS_DIR = BASE_DIR.parent / "visuals"

# Create output folders if they do not exist
PROCESSED_FILE.parent.mkdir(parents=True, exist_ok=True)
VISUALS_DIR.mkdir(parents=True, exist_ok=True)

# ---------------------------
# Load the raw dataset
# ---------------------------
df = pd.read_csv(RAW_FILE)

# ---------------------------
# Data cleaning and preparation
# ---------------------------

# Convert TotalCharges to numeric.
# Invalid or blank values will become NaN.
df["TotalCharges"] = pd.to_numeric(df["TotalCharges"], errors="coerce")

# Convert SeniorCitizen from 0/1 to No/Yes for easier reading
df["SeniorCitizen"] = df["SeniorCitizen"].map({1: "Yes", 0: "No"})

# Create a binary churn column:
# Yes = 1, No = 0
df["Churn_Binary"] = df["Churn"].map({"Yes": 1, "No": 0})

# Create tenure groups for customer segmentation
df["TenureGroup"] = pd.cut(
    df["tenure"],
    bins=[0, 12, 24, 48, 72],
    labels=["0-12 months", "13-24 months", "25-48 months", "49-72 months"],
    include_lowest=True
)

# Save the cleaned dataset
df.to_csv(PROCESSED_FILE, index=False)

# ---------------------------
# Overall KPI calculations
# ---------------------------

# Total number of customers
total_customers = len(df)

# Number of churned customers
churned_customers = df[df["Churn"] == "Yes"].shape[0]

# Churn rate
churn_rate = churned_customers / total_customers

# Average monthly charge
avg_monthly = df["MonthlyCharges"].mean()

# Average tenure
avg_tenure = df["tenure"].mean()

# Print KPI summary
print("=== OVERALL KPIs ===")
print(f"Total customers: {total_customers}")
print(f"Churned customers: {churned_customers}")
print(f"Churn rate: {churn_rate:.2%}")
print(f"Average monthly charge: ${avg_monthly:.2f}")
print(f"Average tenure: {avg_tenure:.2f}")

# ---------------------------
# Churn visualization
# ---------------------------

# Create a contract-level churn rate table.
# normalize='index' converts row counts into percentages.
contract_churn = pd.crosstab(df["Contract"], df["Churn"], normalize="index") * 100

# Plot churn rate by contract type
contract_churn.plot(kind="bar", figsize=(8, 5))
plt.title("Churn Rate by Contract Type")
plt.xlabel("Contract Type")
plt.ylabel("Percentage")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig(VISUALS_DIR / "churn_by_contract.png", bbox_inches="tight")
plt.show()

# ---------------------------
# Revenue at risk calculations
# ---------------------------

# Monthly revenue at risk = sum of MonthlyCharges for churned customers
revenue_at_risk = df[df["Churn"] == "Yes"]["MonthlyCharges"].sum()

print("\n=== REVENUE AT RISK ===")
print(f"Estimated monthly revenue at risk: ${revenue_at_risk:,.2f}")

# Revenue at risk by contract type
revenue_by_contract = (
    df[df["Churn"] == "Yes"]
    .groupby("Contract")["MonthlyCharges"]
    .sum()
    .reset_index(name="RevenueAtRisk")
    .sort_values(by="RevenueAtRisk", ascending=False)
)

print("\nRevenue at Risk by Contract Type:")
print(revenue_by_contract)

# Revenue at risk by internet service
revenue_by_internet = (
    df[df["Churn"] == "Yes"]
    .groupby("InternetService")["MonthlyCharges"]
    .sum()
    .reset_index(name="RevenueAtRisk")
    .sort_values(by="RevenueAtRisk", ascending=False)
)

print("\nRevenue at Risk by Internet Service:")
print(revenue_by_internet)

# Revenue at risk by tenure group
revenue_by_tenure = (
    df[df["Churn"] == "Yes"]
    .groupby("TenureGroup", observed=False)["MonthlyCharges"]
    .sum()
    .reset_index(name="RevenueAtRisk")
    .sort_values(by="RevenueAtRisk", ascending=False)
)

print("\nRevenue at Risk by Tenure Group:")
print(revenue_by_tenure)

# ---------------------------
# Save summary tables
# ---------------------------

revenue_by_contract.to_csv(BASE_DIR.parent / "data" / "processed" / "revenue_by_contract.csv", index=False)
revenue_by_internet.to_csv(BASE_DIR.parent / "data" / "processed" / "revenue_by_internet.csv", index=False)
revenue_by_tenure.to_csv(BASE_DIR.parent / "data" / "processed" / "revenue_by_tenure.csv", index=False)

print("\nFiles saved successfully:")
print(f"- Cleaned data: {PROCESSED_FILE}")
print(f"- Visuals folder: {VISUALS_DIR}")
print("- Revenue summary CSV files saved in data/processed/")