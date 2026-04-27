-- =====================================================================
-- Business_DB  -- Data Mining Course / Database Task
-- Author : Omar Ammar  (Information Systems, Mansoura)
-- Tested : MySQL 8 / MariaDB 10 (also runs on SQL Server with minimal change)
-- =====================================================================

-- ---------------------------------------------------------------------
-- TASK 1 : Create the database
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS Business_DB;
CREATE DATABASE Business_DB
       CHARACTER SET utf8mb4
       COLLATE utf8mb4_unicode_ci;
USE Business_DB;

-- ---------------------------------------------------------------------
-- TASK 1 : Tables  (PK / CHECK constraints inline)
-- ---------------------------------------------------------------------

-- 2. Product
CREATE TABLE Product (
    Product_ID      INT             PRIMARY KEY,
    Product_Name    VARCHAR(100)    NOT NULL,
    Category        VARCHAR(50),
    Unit_Price      DECIMAL(10,2)   NOT NULL CHECK (Unit_Price     >= 0),
    Stock_Quantity  INT             NOT NULL CHECK (Stock_Quantity >= 0)
);

-- 3. Customers
CREATE TABLE Customers (
    Customer_ID      INT            PRIMARY KEY,
    Customer_Name    VARCHAR(100)   NOT NULL,
    City             VARCHAR(50),
    Contact_Number   VARCHAR(20),
    Total_Purchases  DECIMAL(12,2)  DEFAULT 0
);

-- 4. Sales (FK + CHECK)
CREATE TABLE Sales (
    Sale_ID         INT            PRIMARY KEY,
    Product_ID      INT            NOT NULL,
    Customer_ID     INT            NOT NULL,
    Quantity_Sold   INT            NOT NULL CHECK (Quantity_Sold >= 0),
    Unit_Price      DECIMAL(10,2)  NOT NULL CHECK (Unit_Price    >= 0),
    Total_Sale      DECIMAL(12,2)  NOT NULL CHECK (Total_Sale    >= 0),
    Sale_Date       DATE           NOT NULL,
    CONSTRAINT fk_sales_product
        FOREIGN KEY (Product_ID)  REFERENCES Product(Product_ID),
    CONSTRAINT fk_sales_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

-- 5. Purchases
CREATE TABLE Purchases (
    Purchase_ID         INT            PRIMARY KEY,
    Supplier_Name       VARCHAR(100)   NOT NULL,
    Product_ID          INT            NOT NULL,
    Quantity_Purchased  INT            NOT NULL CHECK (Quantity_Purchased >= 0),
    Unit_Cost           DECIMAL(10,2)  NOT NULL CHECK (Unit_Cost          >= 0),
    Total_Cost          DECIMAL(12,2)  NOT NULL CHECK (Total_Cost         >= 0),
    Purchase_Date       DATE           NOT NULL,
    CONSTRAINT fk_purchases_product
        FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

-- 6. Expenses
CREATE TABLE Expenses (
    Expense_ID    INT            PRIMARY KEY,
    Expense_Type  VARCHAR(50),
    Amount        DECIMAL(12,2)  NOT NULL CHECK (Amount >= 0),
    Date          DATE,
    Notes         VARCHAR(255)
);

-- ---------------------------------------------------------------------
-- TASK 2 : Foreign-key relationships
-- (already inline above; the explicit ALTER versions below are required
--  by the assignment statements 7-9 — keep them as documentation.)
-- ---------------------------------------------------------------------
-- 7. Sales(Product_ID)  -> Product(Product_ID)
-- ALTER TABLE Sales
--     ADD CONSTRAINT fk_sales_product
--     FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID);
--
-- 8. Sales(Customer_ID) -> Customers(Customer_ID)
-- ALTER TABLE Sales
--     ADD CONSTRAINT fk_sales_customer
--     FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID);
--
-- 9. Purchases(Product_ID) -> Product(Product_ID)
-- ALTER TABLE Purchases
--     ADD CONSTRAINT fk_purchases_product
--     FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID);

-- ---------------------------------------------------------------------
-- TASK 3 : Insert sample data
-- ---------------------------------------------------------------------
INSERT INTO Product VALUES
 (1,  'iPhone 15',      'Phones',      45000, 30),
 (2,  'Galaxy S24',     'Phones',      38000, 18),
 (3,  'AirPods Pro',    'Accessories', 7500,  80),
 (4,  'MacBook Air M3', 'Laptops',     65000, 12),
 (5,  'Dell XPS 13',    'Laptops',     58000, 8),
 (6,  'USB-C Cable',    'Accessories', 250,   500),
 (7,  'Logitech Mouse', 'Accessories', 850,   120),
 (8,  'iPad Air',       'Tablets',     32000, 25),
 (9,  'Samsung Tab S9', 'Tablets',     27000, 9),
 (10, 'Anker Charger',  'Accessories', 1200,  60);

INSERT INTO Customers (Customer_ID, Customer_Name, City, Contact_Number) VALUES
 (1, 'Omar Ammar',    'Mansoura', '01000000001'),
 (2, 'Aya Nabil',     'Cairo',    '01000000002'),
 (3, 'Mohamed Tarek', 'Mansoura', '01000000003'),
 (4, 'Sara Hassan',   'Alex',     '01000000004'),
 (5, 'Ahmed Mostafa', 'Cairo',    '01000000005'),
 (6, 'Nour Khaled',   'Mansoura', '01000000006');

-- 12. Insert a sales record (Total_Sale = Quantity_Sold × Unit_Price)
INSERT INTO Sales (Sale_ID, Product_ID, Customer_ID,
                   Quantity_Sold, Unit_Price, Total_Sale, Sale_Date) VALUES
 (101, 1, 1,  2, 45000, 2*45000,  '2026-01-05'),
 (102, 3, 2,  4, 7500,  4*7500,   '2026-01-08'),
 (103, 4, 3,  1, 65000, 1*65000,  '2026-01-12'),
 (104, 2, 1,  1, 38000, 1*38000,  '2026-02-03'),
 (105, 6, 4, 50, 250,   50*250,   '2026-02-09'),
 (106, 8, 5,  2, 32000, 2*32000,  '2026-02-18'),
 (107, 7, 2,  6, 850,   6*850,    '2026-03-01'),
 (108, 5, 3,  1, 58000, 1*58000,  '2026-03-07'),
 (109, 10,6, 10, 1200,  10*1200,  '2026-03-15'),
 (110, 1, 4,  1, 45000, 1*45000,  '2026-03-22');

INSERT INTO Purchases (Purchase_ID, Supplier_Name, Product_ID,
                       Quantity_Purchased, Unit_Cost, Total_Cost,
                       Purchase_Date) VALUES
 (201, 'Apple Egypt',   1,  50,  35000, 50*35000,  '2025-12-01'),
 (202, 'Samsung Egypt', 2,  40,  29000, 40*29000,  '2025-12-05'),
 (203, 'Apple Egypt',   3, 200, 5000,  200*5000,   '2025-12-10'),
 (204, 'Apple Egypt',   4,  20,  52000, 20*52000,  '2025-12-15'),
 (205, 'Dell Egypt',    5,  15,  45000, 15*45000,  '2025-12-18'),
 (206, 'Generic Co.',   6,1000, 120,   1000*120,   '2025-12-22'),
 (207, 'Logitech ME',   7, 300, 600,   300*600,    '2026-01-05'),
 (208, 'Apple Egypt',   8,  50,  25000, 50*25000,  '2026-01-12');

INSERT INTO Expenses (Expense_ID, Expense_Type, Amount, Date, Notes) VALUES
 (301, 'Rent',         15000, '2026-01-01', 'Shop monthly rent'),
 (302, 'Salaries',     25000, '2026-01-05', 'Monthly payroll'),
 (303, 'Electricity',   3500, '2026-01-10', 'Utility'),
 (304, 'Marketing',     4000, '2026-01-15', 'Facebook ads'),
 (305, 'Cleaning',       800, '2026-01-20', 'Cleaning service'),
 (306, 'Rent',         15000, '2026-02-01', 'Shop monthly rent'),
 (307, 'Salaries',     25000, '2026-02-05', 'Monthly payroll'),
 (308, 'Marketing',     6000, '2026-02-15', 'Google ads (high)');

-- =====================================================================
-- TASK 4 : Queries
-- =====================================================================

-- 13. Products with low stock
SELECT * FROM Product WHERE Stock_Quantity < 10;

-- 14. Sales between two dates
SELECT * FROM Sales
 WHERE Sale_Date BETWEEN '2026-01-01' AND '2026-03-31';

-- 15. Customers from a specific city
SELECT * FROM Customers WHERE City = 'Mansoura';

-- 16. Expenses where Amount > 2000
SELECT * FROM Expenses WHERE Amount > 2000;

-- 17. JOIN  — Product details + Sales
SELECT p.Product_Name,
       s.Quantity_Sold,
       s.Total_Sale,
       s.Sale_Date
  FROM Sales   s
  JOIN Product p ON s.Product_ID = p.Product_ID;

-- 18. JOIN  — Customer total purchases
SELECT c.Customer_Name,
       SUM(s.Total_Sale) AS Total_Purchases
  FROM Sales     s
  JOIN Customers c ON s.Customer_ID = c.Customer_ID
 GROUP BY c.Customer_Name
 ORDER BY Total_Purchases DESC;

-- 19. JOIN  — Purchases with product names
SELECT pu.Supplier_Name,
       p.Product_Name,
       pu.Total_Cost
  FROM Purchases pu
  JOIN Product   p ON pu.Product_ID = p.Product_ID;

-- 20. Stock value
SELECT Product_Name,
       (Unit_Price * Stock_Quantity) AS Stock_Value
  FROM Product
 ORDER BY Stock_Value DESC;

-- 21. Total revenue
SELECT SUM(Total_Sale) AS Total_Revenue FROM Sales;

-- 22. Total expenses
SELECT SUM(Amount)     AS Total_Expenses FROM Expenses;

-- ---------------------------------------------------------------------
-- Bonus: keep Customers.Total_Purchases in sync with Sales (optional)
-- ---------------------------------------------------------------------
UPDATE Customers c
   SET Total_Purchases = (
        SELECT IFNULL(SUM(s.Total_Sale),0)
          FROM Sales s
         WHERE s.Customer_ID = c.Customer_ID);
