# Project title: Fraud Transaction Report
# Objectives: The objective of this project is to use MySQL to analyse and uncover fraudulent transaction
# Total records(rows): 50,000
# Total field(columns): 21
# Key SQL keywords: WHEN, GROUP BY, SELECT, CASE, ORDER BY, COUNT(), ROUND, CONCAT and subsquries.
# Data limitation: 
# Approach: I first of all preview the first five rows of the data for inspection and proper understanding of the data.... I ran a query to check the structure of the data..... Check for duplicate
# missing values and standardizing all coumns.
# Data Source: Kaggle
# Presented by Bright Agbor


# This syntex is used to select a database
USE tjar;

# This will return the number of rows in the dataset
SELECT  count(transaction_id) AS number_of_row
FROM fraud_transaction_report;

# This syntex is used to review the first five rows of the data
SELECT *
FROM fraud_transaction_report
LIMIT 5;

# This query will return the strcture of the data - data type, keys, defult etc
DESCRIBE fraud_transaction_report;

# this query check for duplicate value in the dataset
SELECT *,
COUNT(*) AS duplicate_value
FROM fraud_transaction_report
GROUP BY Transaction_ID, User_ID, Transaction_Amount, Transaction_Type, Timestamp, Account_Balance, Device_Type, Location, 
Merchant_Category, IP_Address_Flag, Previous_Fraudulent_Activity, Daily_Transaction_Count, Avg_Transaction_Amount_7d, 
Failed_Transaction_Count_7d, Card_Type, Card_Age, Transaction_Distance, Authentication_Method, Risk_Score, Is_Weekend, Fraud_Label
HAVING COUNT(*)  > 1;

SELECT 
CONCAT('SELECT',GROUP_CONCAT(CONCAT('SUM(CASE WHEN `', COLUMN_NAME, '` IS NULL THEN 1 ELSE 0 END)
AS `', COLUMN_NAME, '_missing`')
SEPARATOR ', '),
' FROM fraud_transaction_report;'
    ) AS sql_query
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'fraud_transaction_report'
  AND TABLE_SCHEMA = DATABASE();
  
SELECT SUM(CASE WHEN `transaction_id` IS NULL THEN 1 ELSE 0 END) AS `transaction_id missing`, 
SUM(CASE WHEN `user_id` IS NULL THEN 1 ELSE 0 END) AS `missing user_id`, 
SUM(CASE WHEN `Transaction_Amount` IS NULL THEN 1 ELSE 0 END) AS `Transaction_Amount_missing`, 
SUM(CASE WHEN `Transaction_Type` IS NULL THEN 1 ELSE 0 END) AS `Transaction_Type_missing`, 
SUM(CASE WHEN `Timestamp` IS NULL THEN 1 ELSE 0 END) AS `Timestamp_missing`, 
SUM(CASE WHEN `Account_Balance` IS NULL THEN 1 ELSE 0 END) AS `Account_Balance_missing`, 
SUM(CASE WHEN `Device_Type` IS NULL THEN 1 ELSE 0 END) AS `Device_Type_missing`, 
SUM(CASE WHEN `Location` IS NULL THEN 1 ELSE 0 END) AS `Location_missing`, 
SUM(CASE WHEN `Merchant_Category` IS NULL THEN 1 ELSE 0 END) AS `Merchant_Category_missing`, 
SUM(CASE WHEN `IP_Address_Flag` IS NULL THEN 1 ELSE 0 END) AS `IP_Address_Flag_missing`, 
SUM(CASE WHEN `Previous_Fraudulent_Activity` IS NULL THEN 1 ELSE 0 END) AS `Previous_Fraudulent_Activity_missing`, 
SUM(CASE WHEN `Daily_Transaction_Count` IS NULL THEN 1 ELSE 0 END) AS `Daily_Transaction_Count_missing`, 
SUM(CASE WHEN `Avg_Transaction_Amount_7d` IS NULL THEN 1 ELSE 0 END) AS `Avg_Transaction_Amount_7d_missing`,
SUM(CASE WHEN `Card_Type` IS NULL THEN 1 ELSE 0 END) AS `Card_Type_missing`,
SUM(CASE WHEN `Card_Age` IS NULL THEN 1 ELSE 0 END) AS `Card_Age_missing`,
SUM(CASE WHEN `Transaction_Distance` IS NULL THEN 1 ELSE 0 END) AS `Transaction_Distance_missing`,
SUM(CASE WHEN `Authentication_Method` IS NULL THEN 1 ELSE 0 END) AS `PolicyNumber_missing`,
SUM(CASE WHEN `Risk_Score` IS NULL THEN 1 ELSE 0 END) AS `Risk_Score_missing`,
SUM(CASE WHEN `Is_Weekend` IS NULL THEN 1 ELSE 0 END) AS `is_Weekend_missing`,
SUM(CASE WHEN `Fraud_Label` IS NULL THEN 1 ELSE 0 END) AS `Fraud_label_missing`
FROM fraud_transaction_report;

# Normalize user_id column to proper case
UPDATE fraud_transaction_report
SET user_id = CONCAT(
    UPPER(LEFT(user_id, 1)),
    LOWER(SUBSTRING(user_id, 2))
);

# Normalize transaction_id column to proper case
UPDATE fraud_transaction_report
SET transaction_id = CONCAT(
    UPPER(LEFT(transaction_id, 1)),
    LOWER(SUBSTRING(transaction_id, 2))
);


# ANALYSIS    ANALYSIS    ANALYSIS 

# How many fraudters
SELECT 
COUNT(*) AS fraudulent_transaction
FROM fraud_transaction_report
WHERE fraud_label = 1;

# How much has been transfered
SELECT FORMAT (SUM(transaction_amount), 2) AS fraudulent_transaction_amount
FROM fraud_transaction_report
WHERE fraud_label = 1;

# How many fraudulent transaction 
SELECT SUM(daily_transaction_count) AS daily_transaction
FROM fraud_transaction_report
WHERE fraud_label = 1;

# What is the total amount of money available across all victims account before fraudulent transaction was made
SELECT FORMAT (SUM(account_balance), 2) AS available_balance
FROM fraud_transaction_report
WHERE fraud_label = 1;

# Which channel is frequently used for fraudulent transaction
SELECT transaction_type,
SUM(daily_transaction_count) AS count_of_transaction_type
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY transaction_type
ORDER BY count_of_transaction_type DESC;

# Which device is mostly used for transaction
SELECT device_type,
SUM(daily_transaction_count) AS count_of_device_type
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY device_type
ORDER BY count_of_device_type DESC;

# Which location is the epic center of fraudulent transaction
SELECT location, FORMAT (SUM(transaction_amount), 2) AS transaction_amount
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY location
ORDER BY SUM(transaction_amount) DESC;
# Tokyo is the epic center of fraudulent transaction. Merchants has lost 330,928.09 to fraudsters.

# Can we see the top 5 users with the highest transaction across all location
SELECT user_id, ROUND(SUM(transaction_amount), 2) AS transaction_amount
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY user_id
ORDER BY transaction_amount DESC
LIMIT 5;
#User ID 4856 has the highest amount of transaction across all location. This user has made transaction in all location except New York

# Can we see the top 5 users with the highest transaction amount and the location where those transaction was made
SELECT user_id, location, ROUND(SUM(transaction_amount), 2) AS transaction_amount
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY user_id, location
ORDER BY transaction_amount DESC
LIMIT 5;

# Can we see users with daily transactions and if their IP addresses were flagged to be suspious
SELECT user_id, SUM(daily_transaction_count) AS count_of_transaction,
COUNT(IP_address_flag) AS IP_address_flag
FROM fraud_transaction_report
WHERE fraud_label = 1 AND IP_address_flag = 1
GROUP BY user_id
ORDER BY count_of_transaction DESC
LIMIT 5;

# what time of the day are transaction made, how much was transfered and which transaction type was used
SELECT transaction_type, DATE_FORMAT(timestamp, '%H:%i') AS time, ROUND(SUM(transaction_amount),2) AS transaction_amount,
COUNT(timestamp) AS count_of_transaction
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY transaction_type, DATE_FORMAT(timestamp, '%H:%i')
ORDER BY transaction_amount DESC
LIMIT 5;

# Can we see monthly fraudulent transaction
SELECT MONTHNAME(timestamp) AS month_name,
ROUND(SUM(transaction_amount), 2) AS total_amount
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY MONTH(timestamp), MONTHNAME(TIMESTAMP)
ORDER BY MONTH(timestamp);

SELECT user_id, (avg_transaction_amount_7d) AS Avg_transaction_amt, count(IP_address_flag) AS IP_address
FROM fraud_transaction_report
WHERE fraud_label = 1 AND IP_address_flag = 1
GROUP BY user_id, avg_transaction_amt
ORDER BY avg_transaction_amt DESC
LIMIT 5;

AI
SELECT user_id, ROUND(AVG(avg_transaction_amount_7d), 2) AS avg_transaction_amt,
COUNT(IP_address_flag) AS IP_address
FROM fraud_transaction_report
WHERE fraud_label = 1 AND IP_address_flag = 1
GROUP BY user_id
ORDER BY avg_transaction_amt DESC
LIMIT 5;


SELECT user_id, ROUND(SUM(IP_address_flag), 2) AS IP_address_flag
FROM fraud_transaction_report
WHERE fraud_label = 1 AND IP_address_flag = 1
GROUP BY user_id
ORDER BY IP_address_flag DESC
LIMIT 5;

#
SELECT user_id, merchant_category, ROUND(SUM(transaction_amount), 2) AS transaction_amount
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY user_id, merchant_category
ORDER BY transaction_amount DESC
LIMIT 5;

# Which merchant category does the fraudusters target the most, how many times where they targeted, and how much have been transfered from their account
SELECT merchant_category,  ROUND(SUM(transaction_amount),2) AS transaction_amount,
COUNT(merchant_category) AS Number_of_time_targeted
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY merchant_category
ORDER BY transaction_amount DESC
LIMIT 5;

# Which authentification method is mostly used and how much has been transfered on each authentification method
SELECT authentication_method, ROUND(SUM(transaction_amount), 2) AS transaction_amount,
COUNT(authentication_method) AS number_of_useage
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY authentication_method
ORDER BY transaction_amount DESC;
# Biometric and Password were mostly use by users to transfer funds from victims account; making it the least safest.  
# However, PIN appears to be the safest authentication method with less usage

# Which card type is frequently used to commit fraud and how much has been transfered from each card
SELECT card_type, ROUND(SUM(transaction_amount), 2) AS transaction_amount,
COUNT(card_type) AS number_of_useage
FROM fraud_transaction_report
WHERE fraud_label = 1
GROUP BY card_type
ORDER BY number_of_useage DESC;
# Mastercard is mostly used by fraudster to transfer funds from victims account. However, Amex has the highest transaction amount

# Which user caries out fraudulent transaction on weekends, how much was transfered and at which location
SELECT user_id, location, ROUND(SUM(transaction_amount),2) AS transaction_amount
FROM fraud_transaction_report
WHERE fraud_label = 1 AND is_weekend = 1
GROUP BY user_id, location
ORDER BY transaction_amount DESC
LIMIT 5;

# Which user has commited fraud previously 
SELECT user_id,  SUM(previous_fraudulent_activity) AS previous_fraudulent_activity
FROM fraud_transaction_report
WHERE fraud_label = 1 AND previous_fraudulent_activity = 1
GROUP BY user_id
ORDER BY previous_fraudulent_activity
LIMIT 5;


SELECT 
    User_id AS original_value,
    CONCAT(
        UPPER(LEFT(user_id, 1)),
        LOWER(SUBSTRING(user_id, 2))
    ) AS formatted_value
FROM fraud_transaction_report;