CREATE DATABASE IF NOT EXISTS telco_churn;
use telco_churn;

select * from telco_customers;

-- What is the overall customer churn rate ?

SELECT
    COUNT(*) AS total_customer,
    SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,
    (SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) / COUNT(*)) * 100 AS churn_rate
FROM telco_customers;


-- 	Which contract type has the highest churn rate?

SELECT
    COUNT(*) AS total_customer,
    contract,
    SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,
    (SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) / COUNT(*)) * 100 AS churn_rate
FROM telco_customers group by contract order by churn_rate desc limit 1;


-- Q3. Which payment method has the highest churn?


SELECT
    COUNT(*) AS total_customer,
    paymentmethod,
    SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,
    (SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) / COUNT(*)) * 100 AS churn_rate
FROM telco_customers group by paymentmethod order by churn_rate desc limit 1;


-- 	How does tenure affect customer churn?

select  count(tenure),
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,
    SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,
    (SUM(CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END) / COUNT(*)) * 100 AS churn_rate
    from telco_customers group by tenure_group order by churn_rate desc;
    
    
-- 	Which internet service has the highest churn?

select internetservice, count(customerid) from telco_customers group by internetservice;

select internetservice, round(sum(case when churn = 'Yes' then 1 else 0 end)/ count(*) *100,2) as churn_rate from telco_customers group by internetservice order by churn_rate desc;


-- 	What is the average monthly charge of churned customers? 

select churn, round(avg(monthlycharges),2) as avg_monthly_charges from telco_customers where churn= 'Yes' group by churn order by churn desc;


-- How many customers have left in each gender group?

select gender, sum(case when churn = "yes" then 1 else 0 end) as gender_group from telco_customers group by gender order by gender_group desc;


-- 	Which customer group needs more retention attention?
SELECT
    SeniorCitizen,
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) / COUNT(*) * 100,
        2
    ) AS churn_rate

FROM telco_customers
GROUP BY SeniorCitizen
ORDER BY churn_rate DESC;


-- -----------------------

SELECT
    'Gender' AS category,
    gender AS customer_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS churn_rate
FROM telco_customers
GROUP BY gender

UNION ALL

SELECT
    'Contract',
    contract,
    COUNT(*),
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END),
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2)
FROM telco_customers
GROUP BY contract

UNION ALL

SELECT
    'Internet Service',
    InternetService,
    COUNT(*),
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END),
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2)
FROM telco_customers
GROUP BY InternetService

ORDER BY churn_rate DESC;
