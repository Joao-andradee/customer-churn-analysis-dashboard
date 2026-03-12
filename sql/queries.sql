-- =========================================================
-- Customer Churn Analysis
-- Exploratory SQL queries for churn KPIs and segmentation
-- Compatible with MySQL
-- =========================================================

USE customer_churn_db;

/* Query 1: Overall churn rate */

SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM churn_data;

/* Query 2: Churn by contract type */

SELECT 
	Contract,
    COUNT(*) AS total_customers,
    SUM(
		CASE
			WHEN Churn = 'Yes' THEN 1
			ELSE 0
        END
	) AS churned_customers,
    ROUND(
		100.0 * SUM(
			CASE 
				WHEN Churn = 'Yes' THEN 1
				ELSE 0
            END
		)/ COUNT(*),2
	) AS churn_rate_pct
FROM churn_data
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

/* Query 3: Churn by payment method */

SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM churn_data
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

/* Query 4: Revenue at risk */

SELECT
    ROUND(SUM(MonthlyCharges), 2) AS monthly_revenue_at_risk
FROM churn_data
WHERE Churn = 'Yes';

/* Query 5: Churn by tenure bucket */

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE 
			WHEN Churn = 'Yes' THEN 1 
            ELSE 0 
		END
	) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE 
			WHEN Churn = 'Yes' THEN 1 
            ELSE 0 
            END
            ) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM churn_data
GROUP BY tenure_group
ORDER BY churn_rate_pct DESC;

/* Query 6: Revenue at risk by contract type */
SELECT
    Contract,
    ROUND(SUM(MonthlyCharges), 2) AS revenue_at_risk
FROM churn_data
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY revenue_at_risk DESC;

/* Query 7: Revenue at risk by internet service */

SELECT
    InternetService,
    ROUND(SUM(MonthlyCharges), 2) AS revenue_at_risk
FROM churn_data
WHERE Churn = 'Yes'
GROUP BY InternetService
ORDER BY revenue_at_risk DESC;

/* Query 8: Revenue at risk by tenure group */

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    ROUND(SUM(MonthlyCharges), 2) AS revenue_at_risk
FROM churn_data
WHERE Churn = 'Yes'
GROUP BY tenure_group
ORDER BY revenue_at_risk DESC;
