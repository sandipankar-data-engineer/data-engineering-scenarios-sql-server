
-- INSERT --
INSERT INTO [retail].[BUSINESS_PARTNER] VALUES
('Tata Consultancy Services',NULL,NULL,NULL,'TCS1234567',NULL,'Mumbai',NULL,'IN',15,'Y'),
('Infosys Limited',NULL,NULL,NULL,'INF1234567',NULL,'Bengaluru',NULL,'IN',12,'Y'),
('Siemens AG',NULL,NULL,NULL,'SIE1234567',NULL,'Munich',NULL,'DE',20,'Y'),
('Microsoft Corporation',NULL,NULL,NULL,'MIC1234567',NULL,'Redmond',NULL,'US',18,'Y'),
('Capgemini SE',NULL,NULL,NULL,'CAP1234567',NULL,'Paris',NULL,'FR',15,'Y'),
('HCL Technologies',NULL,NULL,NULL,'HCL1234567',NULL,'Noida',NULL,'IN',15,NULL);

INSERT INTO [retailStore].[retail].BUSINESS_PARTNER
(NAME1, VAT, COUNTRY, PARTNERSHIP_DURATION)
VALUES
('ABC Retail', 'VAT1234567', 'IN', 15);

-- UPDATE --
UPDATE [retail].[BUSINESS_PARTNER] 
SET [ACTIVE_STATUS] = 'X' WHERE [ACTIVE_STATUS] = 'Y';

-- DELETE --
DELETE FROM [retail].[BUSINESS_PARTNER] WHERE ACTIVE_STATUS IS NULL;

-- MERGE --
/*
The MERGE statement (often called an "UPSERT") allows you to conditionally insert, update, or delete records 
in a target table based on the results of a join with a source table—all in a single atomic transaction.
*/
MERGE [retail].[BUSINESS_PARTNER] AS t 
USING [retail].[secondaryBUSINESS_PARTNER] AS s
    ON t.[BPID] = s.[BPID]
WHEN MATCHED THEN 
    UPDATE SET
        t.NAME1 = s.NAME1,
        t.VAT = s.VAT,
        t.COUNTRY = s.COUNTRY,
        t.PARTNERSHIP_DURATION = s.PARTNERSHIP_DURATION
WHEN NOT MATCHED BY TARGET THEN 
    INSERT (NAME1, VAT, COUNTRY, PARTNERSHIP_DURATION)
    VALUES (s.NAME1, s.VAT, s.COUNTRY, s.PARTNERSHIP_DURATION)
WHEN NOT MATCHED BY SOURCE THEN 
    DELETE;
