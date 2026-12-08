#creating tables from csv files
CREATE TABLE customers AS
SELECT *
FROM read_csv_auto('customers.csv');

CREATE TABLE targets AS
SELECT *
FROM read_csv_auto('targets.csv');

#looking up the data
SELECT *
FROM customers
LIMIT 5;

SELECT *
FROM targets
LIMIT 5;

#looking up the table's structure
DESCRIBE customers;
DESCRIBE targets;

#the shape of the data
SELECT
    'customers' AS table_name,
    COUNT(*) AS number_of_rows
FROM customers

UNION ALL

SELECT
    'targets',
    COUNT(*)
FROM targets;

#we check how many transactions we have, if there are any transcactions with missing or invalid amount
  SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT step) AS unique_steps,
    MIN(step) AS first_step,
    MAX(step) AS last_step,
    COUNT(*) FILTER (WHERE amount IS NULL) AS missing_amount,
    COUNT(*) FILTER (WHERE amount <= 0) AS non_positive_amount
FROM customers;
  
#how amount of transactions work
SELECT
    ROUND(MIN(amount), 2) AS min_amount,
    ROUND(AVG(amount), 2) AS avg_amount,
    ROUND(MEDIAN(amount), 2) AS median_amount,
    ROUND(MAX(amount), 2) AS max_amount,
    ROUND(STDDEV(amount), 2) AS std_amount
FROM customers;

#more about the category of transactions
SELECT
    category,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount
FROM customers
GROUP BY category
ORDER BY total_amount DESC;

