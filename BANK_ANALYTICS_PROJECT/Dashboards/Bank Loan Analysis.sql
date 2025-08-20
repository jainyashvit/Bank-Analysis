CREATE DATABASE IF NOT EXISTS bank_analytics;

use bank_analytics

CREATE TABLE BankLoan (
    State_Abbr VARCHAR(10),
    Account_ID VARCHAR(20) PRIMARY KEY,
    Age VARCHAR(10),
    BH_Name VARCHAR(100),
    Bank_Name VARCHAR(50),
    Branch_Name VARCHAR(50),
    Caste VARCHAR(20),
    Center_Id FLOAT,
    City VARCHAR(50),
    Client_id INT,
    Client_Name VARCHAR(100),
    Close_Client VARCHAR(10),
    Closed_Date VARCHAR(20),
    Credif_Officer_Name VARCHAR(100),
    Dateof_Birth VARCHAR(20),
    Disb_By VARCHAR(50),
    Disbursement_Date VARCHAR(20),
    Disbursement_Date_Years VARCHAR(10),
    Gender_ID VARCHAR(10),
    Home_Ownership VARCHAR(50),
    Loan_Status VARCHAR(50),
    Loan_Transferdate VARCHAR(20),
    NextMeetingDate VARCHAR(20),
    Product_Code VARCHAR(50),
    Grrade VARCHAR(10),
    Sub_Grade VARCHAR(10),
    Product_Id VARCHAR(20),
    Purpose_Category VARCHAR(100),
    Region_Name VARCHAR(100),
    Religion VARCHAR(20),
    Verification_Status VARCHAR(50),
    State_Abbr_2 VARCHAR(10),
    State_Name VARCHAR(50),
    Tranfer_Logic VARCHAR(50),
    Is_Delinquent_Loan VARCHAR(10),
    Is_Default_Loan VARCHAR(10),
    Age_T FLOAT,
    Delinq_2_Yrs INT,
    Application_Type VARCHAR(50),
    Loan_Amount INT,
    Funded_Amount INT,
    Funded_Amount_Inv FLOAT,
    Term VARCHAR(20),
    Int_Rate FLOAT,
    Total_Pymnt FLOAT,
    Total_Pymnt_inv FLOAT,
    Total_Rec_Prncp FLOAT,
    Total_Fees FLOAT,
    Total_Rrec_int FLOAT,
    Total_Rec_Late_fee FLOAT,
    Recoveries FLOAT,
    Collection_Recovery_fee FLOAT
);


select * From bankloan;

LOAD DATA LOCAL INFILE 'F:\ExcelrR\Projects\Bank Analyics P936\Bank Analytics\Bankloan'
INTO TABLE bankloan
FIELDS TERMINATED BY ',' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



SELECT SUM(LOAN_AMOUNT) AS TOTAL_LOAN_AMOUNT FROM bank_analytics.bankloan ;-- 1 TOTAL LOAN AMOUNT

SELECT COUNT(Account_ID) AS TOTAL_LOANS FROM BANKLOAN; -- 2 TOTAL LOANS


SELECT SUM(Total_Rec_Prncp + Total_Rrec_int) AS Total_Collection FROM BankLoan; -- 3 TOTAL COLLECTION


SELECT SUM(TOTAL_RREC_INT) AS TOTAL_INTERST FROM BANKLOAN; -- 4 TOTAL RECIVED LOAN INTERST AMOUNT

select 
	branch_name, 
	sum(total_pymnt) as total_Revenue
	from bankloan 
	group by branch_name 
	order by sum(loan_amount) desc; -- 5 BRANCHWISE REVENUE

select 
	state_name,
	sum(loan_amount) as Total_amount
	from bankloan 
	group by state_name
	order by sum(loan_amount) desc; -- 6 STATE WISE LOAN 

select 
	religion, 
	count(account_id) as NO_Of_Loans,
	sum(loan_amount) as total_loans 
	from bankloan
	group by religion
	order by sum(loan_amount) desc; -- 7 RELIGION WISE LOAN 

select product_id ,
	product_code,
	purpose_category,
	sum(loan_amount) as total_loan_amount
	from bankloan
	group by product_id ,product_code, purpose_category 
	order by sum(loan_amount) desc;   -- 8 PRODUCT GROUP-WISE LOAN 

SELECT 
    DATE_FORMAT(STR_TO_DATE(`Disbursement_Date`, '%d-%m-%Y'), '%Y-%m') AS Disbursement_Month,
    SUM(`Loan_Amount`) AS Total_Disbursed
FROM 
    BankLoan
GROUP BY 
    Disbursement_Month
ORDER BY 
    Disbursement_Month; -- 9 DISBURSEMENT TREND


select grrade,
	sum(loan_amount) as total_loan_amount
	from bankloan
	group by grrade
	order by sum(loan_amount) desc -- 10 GRADE-WISE LOAN 

select count(is_default_loan)
	from bankloan
	where is_default_loan = 'Y';-- 11 DEFAULT LOAN COUNT 

select count(is_delinquent_loan) as deliqueint_loans from bankloan 
	where is_delinquent_loan = 'Y'-- 12 DELINQUENT CLIENT COUNT


SELECT 
    (COUNT(CASE WHEN total_rec_prncp < total_pymnt_inv THEN 1 END) * 100.0) -- Over due loans
    / COUNT(*) AS delinquent_loan_rate
    FROM bankloan; -- 13 DELINQUENT LOAN RATE


SELECT 
    (COUNT(CASE WHEN is_default_loan = 'Y' THEN 1 END) * 100.0) 
    / COUNT(*) AS default_loan_rate
FROM Bankloan; -- 14 DEFAULT LOAN RATE


select loan_status, sum(loan_amount)
	from bankloan 
	where is_delinquent_loan = 'Y'and loan_status = 'Active Loan'
	group by loan_status; -- 15 LOAN STATUS-WISE LOAN


select age, sum(loan_amount)as total_loanamount 
	from bankloan 
	group by age; -- 16 AGE GROUP-WISE LOAN 

select loan_status, count(account_id)
	from bankloan
	where loan_status = 'Fully Paid'
	group by loan_status; -- 17 LOAN MATURITY

select verification_status,count(verification_status) as Not_verified_loans
	from bankloan
	where verification_status = 'Not Verified'
	group by verification_status; -- 18 NO VERIFIED LOANS 
