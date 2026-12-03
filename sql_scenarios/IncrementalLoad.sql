--------------------------------INCREMENTAL LOAD--------------------------------
/*
An incremental load in SQL is an ETL (Extract, Transform, Load) technique that transfers only new or 
modified records from a source table to a target table, rather than reloading the entire dataset every time.

Key characteristics:
* It can use timestamps, identity columns, watermarks, CDC, or Change Tracking.
* It does not inherently determine whether a change should be inserted, updated, or historized in the target.

Incremental Load Techniques:
Timestamp-Based - Uses CreatedDate, ModifiedDate, or other timestamp columns to identify new and modified records. - INSERT, UPDATE
Key/Sequencial ID-Based - Uses an increasing numeric ID or ID column to identify newly inserted records. - INSERT
Watermark-Based - Maintains the last succesfully processed value to determine the next extraction range. - INSERT, UPDATE, DELETE
Composite Watermark-Based - Uses multiple columns, typically timestamp and primary key, to identify changes and handle duplicate timestamp values. - INSERT, UPDATE
Soft Delete-Based - Uses a deletion indicator such as IsDeleted along with modification timestamps to identify deleted records. - INSERT, UPDATE, DELETE 
*/

-- Timestamp-Based Incremental Load --
/*
The idea is to compare source records' timestamps against the timestamp of the previous load timestamp.
Suppose the previous successful load happened at 2026-12-02 10:00:00, all the records that are created 
and modified after the previous load will get extracted.
Simple Implementation:

SELECT *
FROM dbo.<table>
WHERE ModifiedDate > @LastLoadTimestamp;

Expected Framework:
Source Table - PRIMARY_KEY, CREATED_DATE, MODIFIED_DATE - Identify new and modified records.
Target Table - PRIMARY KEY & business col.s
Control Table - LAST_LOAD_TIMESTAMP - Capture current extraction boundary

Source Table Metadata:
CREATE TABLE dbo.SourceTable
(
    <business_cols>

    CreatedDate DATETIME2(3),
    ModifiedDate DATETIME2(3)
);

Control Table Metadata:
CREATE TABLE dbo.ETL_Control
(
    Table VARCHAR(100) PRIMARY KEY,
    LastLoadTimestamp DATETIME2(3)
);
*/

-- Source Business Table -- 
CREATE TABLE dbo.SRC_CUSTOMER
(
CUST_ID VARCHAR(4) PRIMARY KEY,
NAME VARCHAR(256),
CITY VARCHAR(256),

CreatedDate DATETIME2(3),
ModifiedDate DATETIME2(3)
);

-- Target Business Table --
CREATE TABLE dbo.TGT_CUSTOMER
(
CUST_ID VARCHAR(4) PRIMARY KEY,
NAME VARCHAR(256),
CITY VARCHAR(256)
);

-- Control Table --
CREATE TABLE dbo.ETL_Control
(
    TableName VARCHAR(100) PRIMARY KEY,
    LastLoadTimestamp DATETIME2(3)
);

-- Auxillary Code --

INSERT INTO master.dbo.SRC_CUSTOMER
SELECT * FROM [STAGING].[STG].[CUSTOMER_STG] WHERE CREATEDATE = CAST('2026-11-28 12:39:23.0000000' AS datetime2);

SELECT * FROM master.dbo.SRC_CUSTOMER;


-- Implementation --

-- Declaring Timestamp based variables
DECLARE @LastLoadTimestamp DATETIME2(3);
DECLARE @CurrentLoadTimestamp DATETIME2(3);

-- Fetching the LastLoadTimestamp from the Control table and store it in LastLoadTimestamp variable
