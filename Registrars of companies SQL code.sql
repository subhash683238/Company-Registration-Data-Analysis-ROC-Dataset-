SELECT * FROM company_data.`registrars of companies`;


SELECT COUNT(*) FROM company_data.`registrars of companies`;


### 1,Example SELECT queries
-- Query 1: Select all companies registered in 'karnataka'
SELECT 
    CIN, 
    CompanyName, 
    CompanyRegistrationDate, 
    CompanyStatus
FROM `registrars of companies`
WHERE CompanyStateCode = 'karnataka'
LIMIT 15;

SELECT CompanySubCategory, COUNT(*) AS companydata
FROM `registrars of companies`
GROUP BY CompanySubCategory
ORDER BY companydata DESC;

SELECT 
      Listingstatus,
      COUNT(*) AS Total_Companies,
      SUM(AuthorizedCapital) AS Total_AuthorizedCapital,
      SUM(PaidupCapital) AS Total_Paidup_Capital
      FROM `registrars of companies`
      GROUP BY ListingStatus;

SELECT 
      CompanyClass,
      COUNT(*) AS Total_Companies,
      SUM(AuthorizedCapital) AS Total_AuthorizedCapital,
      SUM(PaidupCapital) AS Total_Paidup_Capital
      FROM `registrars of companies`
      GROUP BY CompanyClass;

### b) Company Status Analysis
SELECT 
    CompanyStatus,
    COUNT(*) as count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM `registrars of companies`), 2) as percentage,
    SUM(AuthorizedCapital) as total_AuthorizedCapital,
    SUM(PaidupCapital) as total_PaidupCapital
FROM `registrars of companies`
GROUP BY CompanyStatus
ORDER BY count DESC
limit 10;


### 8. Average Capital by Company Category
SELECT 
    CompanyCategory,
    AVG(AuthorizedCapital) AS AvgAuthorizedCapital,
    AVG(PaidupCapital) AS AvgPaidupCapital,
    COUNT(*) AS CompanyCount
FROM `registrars of companies`
GROUP BY CompanyCategory
ORDER BY AvgAuthorizedCapital DESC;

-- Query 1: Select all companies registered in 'karnataka'
SELECT CIN, CompanyName, CompanyRegistrationDate, CompanyStatus
FROM `registrars of companies`
WHERE CompanyStateCode = 'karnataka'
limit 10 ;

-- Query 2: Find all 'Public' companies with 'Active' status
SELECT CIN, CompanyName, AuthorizedCapital, PaidupCapital
FROM `registrars of companies`
WHERE CompanyClass = 'Public' AND CompanyStatus = 'Active'
limit 15 ;


-- Query 3: Count the number of companies by their 'CompanyStatus'
SELECT CompanyStatus, COUNT(*) AS NumberOfCompanies
FROM `registrars of companies`
GROUP BY CompanyStatus
ORDER BY NumberOfCompanies DESC;

-- Query 4: Find companies with AuthorizedCapital greater than 1,000,000
SELECT CompanyName, AuthorizedCapital, Listingstatus
FROM `registrars of companies`
WHERE AuthorizedCapital > 1000000
ORDER BY AuthorizedCapital DESC
limit 10 ;

-- Query 5: Find companies in "Finance" industrial classification
SELECT CIN, CompanyName, CompanyStatus
FROM `registrars of companies`
WHERE CompanyIndustrialClassification = 'Finance'
LIMIT 10;

-- Query 6: List all companies that are 'Listed'
SELECT CIN, CompanyName, AuthorizedCapital, PaidupCapital
FROM `registrars of companies`
WHERE Listingstatus = 'Listed';

-- Query 7: Get the top 10 companies by PaidupCapital
SELECT CIN, CompanyName, PaidupCapital
FROM `registrars of companies`
ORDER BY PaidupCapital DESC
LIMIT 10; -- Syntax for LIMIT might vary (e.g., TOP 5 for SQL Server)

-- 2. Capital Investment Insights SQL Queries

-- Query 8: Total Company Capital by State                                                                     
SELECT CompanyStateCode, COUNT(*) AS Total_Companies
FROM `registrars of companies`
WHERE CompanyStateCode = 'karnataka'
GROUP BY CompanyStateCode
ORDER BY Total_Companies DESC;                                                              
                                                                    
-- Query 9: Total Paid-up Capital by Industrial Classification
-- Shows the sum of paid-up capital, grouped by industrial classification.
SELECT CompanyIndustrialClassification, SUM(PaidupCapital) AS TotalPaidupCapital
FROM `registrars of companies`
GROUP BY CompanyIndustrialClassification
ORDER BY TotalPaidupCapital DESC;

-- Query 11: Average Authorized and Paid-up Capital for 'Public' vs 'Private' companies
-- Compares the average capital amounts between public and private companies.
SELECT CompanyClass,
       AVG(AuthorizedCapital) AS AverageAuthorizedCapital,
       AVG(PaidupCapital) AS AveragePaidupCapital
FROM `registrars of companies`
WHERE CompanyClass IN ('Public', 'Private') -- Filter for only Public and Private classes
GROUP BY CompanyClass;

-- Query 12: Companies with the highest ratio of Paid-up to Authorized Capital
-- Identifies companies that have utilized a large portion of their authorized capital.
-- Excludes companies with zero authorized capital to avoid division by zero errors.
SELECT CompanyName,
       AuthorizedCapital,
       PaidupCapital,
       (CAST(PaidupCapital AS REAL) / AuthorizedCapital) * 100 AS PaidupToAuthorizedRatioPercentage
FROM `registrars of companies`
WHERE AuthorizedCapital > 0 -- Avoid division by zero
ORDER BY PaidupToAuthorizedRatioPercentage DESC
LIMIT 10; -- Show top 10 companies


-- Query 13: Companies with a significant difference between Authorized and Paid-up Capital (potential for future investment)
-- Lists companies where authorized capital is much larger than paid-up capital.
-- This might indicate capacity for raising more capital.
SELECT CompanyName,
       AuthorizedCapital,
       PaidupCapital,
       (AuthorizedCapital - PaidupCapital) AS CapitalDifference
FROM `registrars of companies`
WHERE (AuthorizedCapital - PaidupCapital) > 10000000 -- Example threshold: difference > 10 million
ORDER BY CapitalDifference DESC
LIMIT 10;

-- Query 14: Distribution of companies by ranges of Authorized Capital
-- Categorizes companies into different buckets based on their authorized capital.
SELECT
    CASE
        WHEN AuthorizedCapital < 100000 THEN '01. < 1 Lakh'
        WHEN AuthorizedCapital >= 100000 AND AuthorizedCapital < 1000000 THEN '02. 1 Lakh to < 10 Lakhs'
        WHEN AuthorizedCapital >= 1000000 AND AuthorizedCapital < 10000000 THEN '03. 10 Lakhs to < 1 Crore'
        WHEN AuthorizedCapital >= 10000000 AND AuthorizedCapital < 100000000 THEN '04. 1 Crore to < 10 Crores'
        WHEN AuthorizedCapital >= 100000000 AND AuthorizedCapital < 1000000000 THEN '05. 10 Crores to < 100 Crores'
        ELSE '06. >= 100 Crores'
    END AS AuthorizedCapitalRange,
    COUNT(*) AS NumberOfCompanies,
    SUM(AuthorizedCapital) AS TotalAuthorizedInRange,
    AVG(AuthorizedCapital) AS AvgAuthorizedInRange
FROM `registrars of companies`
GROUP BY AuthorizedCapitalRange
ORDER BY AuthorizedCapitalRange;

-- Query 15: Distribution of companies by ranges of Paid-up Capital
-- Categorizes companies into different buckets based on their paid-up capital.
SELECT
    CASE
        WHEN PaidupCapital < 100000 THEN '01. < 1 Lakh'
        WHEN PaidupCapital >= 100000 AND PaidupCapital < 1000000 THEN '02. 1 Lakh to < 10 Lakhs'
        WHEN PaidupCapital >= 1000000 AND PaidupCapital < 10000000 THEN '03. 10 Lakhs to < 1 Crore'
        WHEN PaidupCapital >= 10000000 AND PaidupCapital < 100000000 THEN '04. 1 Crore to < 10 Crores'
        WHEN PaidupCapital >= 100000000 AND PaidupCapital < 1000000000 THEN '05. 10 Crores to < 100 Crores'
        ELSE '06. >= 100 Crores'
    END AS PaidupCapitalRange,
    COUNT(*) AS NumberOfCompanies,
    SUM(PaidupCapital) AS TotalPaidupInRange,
    AVG(PaidupCapital) AS AvgPaidupInRange
FROM `registrars of companies`
GROUP BY PaidupCapitalRange
ORDER BY PaidupCapitalRange;

-- Query 16: Top 10 States by Average Paid-up Capital per Company
-- Shows which states have companies with higher average paid-up capital.
SELECT
    CompanyStateCode,
    COUNT(*) AS NumberOfCompanies,
    AVG(PaidupCapital) AS AveragePaidupCapital,
    SUM(PaidupCapital) AS TotalPaidupCapitalInState
FROM `registrars of companies`
GROUP BY CompanyStateCode
HAVING COUNT(*) > 10 -- Consider states with a minimum number of companies for more meaningful averages
ORDER BY AveragePaidupCapital DESC;


-- Query 17: Capitalization Status: Percentage of Authorized Capital Utilized
-- Shows how much of the authorized capital is paid up, for active companies.
SELECT
    CompanyName,
    AuthorizedCapital,
    PaidupCapital,
    CASE
        WHEN AuthorizedCapital > 0 THEN (CAST(PaidupCapital AS REAL) / AuthorizedCapital) * 100
        ELSE 0 -- Or NULL, depending on how you want to represent this
    END AS PercentCapitalUtilized
FROM `registrars of companies`
WHERE CompanyStatus = 'Active' AND AuthorizedCapital > 0
ORDER BY PercentCapitalUtilized DESC
LIMIT 15;