-- 1. View entire dataset
SELECT * 
FROM marketing_campaign_cleaned;

-- 2. Select specific columns
SELECT id, age, income, education, marital_status
FROM marketing_campaign_cleaned;

-- 3. Customers older than 50
SELECT * 
FROM marketing_campaign_cleaned
WHERE age > 50;

-- 4. Married customers with income above 60,000
SELECT *
FROM marketing_campaign_cleaned
WHERE marital_status = 'Married' 
  AND income > 60000;

-- 5. Top 10 highest incomes
SELECT id, age, income
FROM marketing_campaign_cleaned
ORDER BY income DESC
LIMIT 10;

-- 6. Average income by education level
SELECT education, AVG(income) AS avg_income
FROM marketing_campaign_cleaned
GROUP BY education;

-- 7. Count of customers per marital status
SELECT marital_status, COUNT(*) AS total_customers
FROM marketing_campaign_cleaned
GROUP BY marital_status;

-- 8. Total spending per customer
SELECT id,
       (mntwines + mntfruits + mntmeatproducts + mntfishproducts + mntsweetproducts + mntgoldprods) AS total_spent
FROM marketing_campaign_cleaned
ORDER BY total_spent DESC;

-- 9. Customers in specific education categories
SELECT *
FROM marketing_campaign_cleaned
WHERE education IN ('PhD', 'Master');

-- 10. Customers with income between 50k and 70k
SELECT *
FROM marketing_campaign_cleaned
WHERE income BETWEEN 50000 AND 70000;

-- 11. Customers with above-average income
SELECT *
FROM marketing_campaign_cleaned
WHERE income > (SELECT AVG(income) FROM marketing_campaign_cleaned);

-- 12. Create a view for high-income customers
CREATE OR REPLACE VIEW high_income_customers AS
SELECT id, age, income, education, marital_status
FROM marketing_campaign_cleaned
WHERE income > 70000;
