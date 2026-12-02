----------------- DQL: STRING -----------------

-- LEN --
/*
Returns the number of characters, excluding trailing spaces.
*/
SELECT LEN('Data Engineering');

-- DATALENGTH --
/*
Returns the number of bytes.
Unlike LEN(), DATALENGTH() includes trailing spaces.
*/
SELECT DATALENGTH('SQL'); -- 3
SELECT DATALENGTH(N'SQL'); -- 6

-- LEFT & RIGHT --
SELECT LEFT('DATA ENGINEERING', 4);

SELECT RIGHT('DATA ENGINEERING', 11);

-- SUBSTRING --
/*
SUBSTRING(expression, start, length)
*/
SELECT SUBSTRING('DATA ENGINEERING', 5, 9);

-- CHARINDEX --
/* 
Finds the position of a substring.
If the substring is not found, it returns 0.

CHARINDEX ( substring_to_find, string_to_search)
*/
SELECT CHARINDEX('ENGINEERING', 'DATA ENGINEERING');

