use bank_analytics

CREATE TABLE BankingTransactions (
    CustomerID TEXT,  -- Assuming it follows UUID format
    CustomerName VARCHAR(255),
    AccountNumber BIGINT,
    TransactionDate DATE,
    TransactionType VARCHAR(10) ,
    Amount NUMERIC(15,2),
    Balance NUMERIC(15,2),
    Description TEXT,
    Branch VARCHAR(255),
    TransactionMethod VARCHAR(50),
    Currency VARCHAR(10),
    BankName VARCHAR(255)
);

select * from bankingtransactions;

select sum(amount) as credit_amount 
	from BankingTransactions
	where transactionmethod = 'Credit Card'; -- 1-Total Credit Amount
    
    
    select sum(amount) as Debit_amount 
	from BankingTransactions
	where transactionmethod = 'Debit Card'; -- 2-Total Debit Amount

select 
    sum(case when TransactionType = 'Credit' then Amount else 0 end) 
    / sum(case when TransactionType = 'Debit' then Amount else 0 end)
    as credit_to_debit_ratio
from BankingTransactions; -- 3 Credit to Debit Ratio:

select 
    sum(case when TransactionType = 'Credit' then Amount else 0 end) 
    - sum(case when TransactionType = 'Debit' then Amount else 0 end)
    as net_transaction_amount
from BankingTransactions;-- 4 Net Transaction Amount

select 
    count(customerid) - sum(balance)
    as Account_Activity_Ratio
from BankingTransactions;-- 5 Account Activity Ratio:


SELECT 
    DATE(transactiondate) AS day,
    COUNT(*) AS total_transactions
FROM bankingtransactions
GROUP BY day
ORDER BY day; -- 6 Transaction per day


SELECT 
    YEAR(transactiondate) AS year,
    WEEK(transactiondate, 1) AS week_number, -- mode 1: week starts on Monday
    COUNT(*) AS total_transactions
FROM bankingtransactions
GROUP BY year, week_number
ORDER BY year, week_number; -- 6 Transacios per week 


SELECT 
    YEAR(transactiondate) AS year,
    MONTH(transactiondate) AS month,
    COUNT(*) AS total_transactions
FROM bankingtransactions
GROUP BY year, month
ORDER BY year, month; -- 6 Transactions per month


select branch, sum(amount) as total_transaction_amount
	from BankingTransactions
	group by branch; -- 7 Total Transaction Amount by Branch
    
SELECT BankName, SUM(Amount) AS Transaction_Volume
FROM bankingtransactions
GROUP BY BankName
ORDER BY Transaction_Volume DESC; -- 8 Transaction Volume by Bank

SELECT TransactionMethod, 
    COUNT(*) AS Total_Transactions
FROM bankingtransactions
GROUP BY TransactionMethod
ORDER BY Total_Transactions DESC; -- 9 Transaction Method Distribution by Count

SELECT TransactionMethod, 
    COUNT(*) AS Total_Transactions,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM bankingtransactions)), 2) AS Percentage
FROM bankingtransactions
GROUP BY TransactionMethod
ORDER BY Percentage DESC; -- 9 Transaction Method Distribution by Percentage

WITH monthly_totals AS (
    SELECT 
        Branch,
        DATE_FORMAT(transactiondate, '%Y-%m') AS txn_month,
        SUM(Amount) AS total_amount
    FROM bankingtransactions
    GROUP BY Branch, txn_month
),
growth_calc AS (
    SELECT 
        Branch,
        txn_month,
        total_amount,
        LAG(total_amount) OVER (PARTITION BY Branch ORDER BY txn_month) AS prev_month_amount
    FROM monthly_totals
)
SELECT 
    Branch,
    txn_month,
    total_amount,
    prev_month_amount,
    ROUND(((total_amount - prev_month_amount) / prev_month_amount) * 100, 2) AS percent_growth
FROM growth_calc
WHERE prev_month_amount IS NOT NULL
ORDER BY Branch, txn_month; -- 10 Branch Transaction Growth(ChatGPT)

SELECT Branch, CustomerName, TransactionType, Amount, TransactionDate,
    CASE 
        WHEN Amount > 100000 THEN 'High-Risk'
        WHEN TransactionType = 'Withdrawal' AND Amount > 50000 THEN 'High-Risk'
        WHEN TransactionType = 'Deposit' AND Amount > 200000 THEN 'High-Risk'
        ELSE 'Normal'
    END AS Risk_Flag
FROM bankingtransactions; -- 11 High-Risk Transaction Flag

SELECT date_format(TransactionDate, '%Y-%m') AS txn_month, COUNT(*) AS high_risk_txn_count
FROM bankingtransactions
WHERE Amount > 100000
    OR (TransactionType = 'Withdrawal' AND Amount > 50000)
    OR (TransactionType = 'Deposit' AND Amount > 200000)
GROUP BY txn_month
ORDER BY txn_month; -- 12 Suspicious Transaction Frequency per month


















