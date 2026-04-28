DECLARE @Products TABLE
(
    Id INT IDENTITY,
    Name NVARCHAR(100),
    Price DECIMAL(10,2),
    CreatedAt DATETIME2 DEFAULT SYSDATETIME()
);

INSERT INTO @Products(Name, Price)
VALUES
('Laptop',1200),
('Mouse',25),
('Keyboard',60),
('Monitor',300),
('Tablet',500);

SELECT * FROM @Products;


-- 1. DATETRUNC (Date Handling)
SELECT
    SYSDATETIME() AS CurrentDate,
    DATETRUNC(month, SYSDATETIME()) AS MonthStart;

-- 2. GENERATE_SERIES ( Set Generator)
SELECT value
FROM GENERATE_SERIES(1,5);

-- 3. STRING_SPLIT WITH ORDINAL
SELECT value, ordinal
FROM STRING_SPLIT('SQL,Server,Modern,Feature', ',', 1);

-- 4. APPROX_PERCENTILE_CONT
SELECT
    APPROX_PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY Price) AS MedianPrice
FROM @Products;

-- ⭐ 5. LEDGER TABLE (Moata Integrity)
CREATE TABLE LedgerDemo
(
    Id INT PRIMARY KEY,
    Amount DECIMAL(10,2)
)
WITH
(
    LEDGER = ON (APPEND_ONLY = ON)
);

INSERT INTO LedgerDemo VALUES (1,100);

SELECT * FROM LedgerDemo;

