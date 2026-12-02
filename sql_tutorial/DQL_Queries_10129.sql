----------------- DQL -----------------
/* 
DQL stands for Data Query Language. It is used to retrieve, filter, aggregate, 
transform, and analyze data stored in relational databases.
*/

--- General SELECT Syntax ---
SELECT [DISTINCT] [TOP (n) [PERCENT] [WITH TIES]]
       column1,
       column2,
       expression AS alias
FROM table_name
[JOIN another_table ON condition]
[WHERE condition]
[GROUP BY column1, column2]
[HAVING aggregate_condition]
[ORDER BY column1 [ASC | DESC]]
[OFFSET n ROWS]
[FETCH NEXT n ROWS ONLY];

/*
Processing Order
1. FROM
2. ON
3. JOIN
4. WHERE
5. GROUP BY
6. HAVING
7. SELECT
8. DISTINCT
9. ORDER BY
10. TOP / OFFSET / FETCH
*/

-- SELECT --
SELECT * FROM retail.BUSINESS_PARTNER;
SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER;

-- SELECT DISTINCT --
SELECT DISTINCT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER;

-- ORDER BY --
/* 
Sorts the output result

ORDER BY [ASC|DESC] - ASC by default
*/

SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER ORDER BY PARTNERSHIP_DURATION DESC;

-- TOP -- 
/*
TOP limits the number or percentage of rows returned.

TOP n [PERCENT|WITH TIES]
*/
SELECT TOP 3 BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER ORDER BY PARTNERSHIP_DURATION DESC;

-- OFFSET & FETCH --
/*
OFFSET & FETCH are used for pagination
OFFSET - specifies the number of rows to skip
FETCH - specifies the number of rows to return

OFFSET offset_row_count {ROW | ROWS}
FETCH {FIRST | NEXT} fetch_row_count {ROW | ROWS} ONLY

Note: 
    * You must use the OFFSET and FETCH clauses with the ORDER BY clause. Otherwise, you encounter an error.
    * Operationally there is no difference betweem FIRST or NEXT, output remains same.

*/
SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER 
ORDER BY BPID
OFFSET 5 ROWS
FETCH NEXT 10 ROWS ONLY;

-- WHERE -- 
/*
WHERE filters individual rows before grouping and aggregation.
*/
SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER WHERE PARTNERSHIP_DURATION > 20;


-- Logical Operators --
SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER WHERE PARTNERSHIP_DURATION > 20 AND COUNTRY = 'US';

SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER WHERE PARTNERSHIP_DURATION > 20 OR COUNTRY = 'US';

SELECT BPID, NAME1, VAT, PARTNERSHIP_DURATION 
FROM retail.BUSINESS_PARTNER WHERE NOT COUNTRY = 'US';

-- WHERE and NULL --
SELECT COUNT(*) FROM retail.BUSINESS_PARTNER
WHERE ACTIVE_STATUS IS NULL;

SELECT COUNT(*) FROM retail.BUSINESS_PARTNER
WHERE ACTIVE_STATUS IS NOT NULL;

