----------------- DQL: GROUP BY & Aggregate Functions -----------------

-- GROUP BY --
/*
The GROUP BY clause allows you to arrange the rows of a query in groups. GROUP BY clause produces 
a group for each combination of the values in the columns listed in the GROUP BY clause.
It is commonly used with aggregate functions.

Notes:
	* Every non-aggregated SELECT column must generally appear in GROUP BY.
	* GROUP BY produces one result row per group.
	* Aggregate functions operate on each group.
	* NULL values are grouped together.
*/

SELECT COUNTRY, COUNT(*) AS COUNT_PER_COUNTRY, COUNT(ACTIVE_STATUS) AS ACTIVE_STATUS_COUNT
FROM retail.BUSINESS_PARTNER GROUP BY COUNTRY;

-- HAVING --
/*
HAVING filters groups after aggregation.
*/

SELECT COUNTRY, COUNT(*) AS COUNT_PER_COUNTRY
FROM retail.BUSINESS_PARTNER GROUP BY COUNTRY HAVING COUNT(*) > 5;

-- Aggregate Functions: COUNT --
/*
Counts rows or non-NULL values.
COUNT(*): Counts all rows
COUNT(column): Counts non-NULL values
COUNT(DISTINCT column): Counts unique non-NULL values
*/

SELECT COUNT(DISTINCT COUNTRY)
FROM retail.BUSINESS_PARTNER;

-- Aggregate Functions: SUM --
SELECT COUNTRY, SUM(PARTNERSHIP_DURATION) AS SUM_PER_COUNTRY
FROM retail.BUSINESS_PARTNER GROUP BY COUNTRY;

-- Aggregate Functions: AVG --
SELECT COUNTRY, AVG(PARTNERSHIP_DURATION) AS SUM_PER_COUNTRY
FROM retail.BUSINESS_PARTNER GROUP BY COUNTRY;

-- Aggregate Functions: MAX --
SELECT COUNTRY, MAX(PARTNERSHIP_DURATION) AS SUM_PER_COUNTRY
FROM retail.BUSINESS_PARTNER GROUP BY COUNTRY;

-- Aggregate Functions: MIN --
SELECT COUNTRY, MIN(PARTNERSHIP_DURATION) AS SUM_PER_COUNTRY
FROM retail.BUSINESS_PARTNER GROUP BY COUNTRY;