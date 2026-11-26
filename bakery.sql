-- Maple Street Bakery's order database.
--
-- This script works: it builds the bakery's tables, keys, index and view, and adds a few rows.
-- But its names break the bakery's naming standard. Rename everything to the standard (README.md, "The standard"),
-- keep the script working, and run it again.
--
-- Running it starts over: it deletes the maple_street_bakery database (only that one) and builds it fresh.

DROP DATABASE IF EXISTS maple_street_bakery;
CREATE DATABASE maple_street_bakery;
USE maple_street_bakery;

-- One row per customer.
CREATE TABLE Customers (
    CustID INT NOT NULL PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    `E-mail` VARCHAR(255) NOT NULL,
    LastUpdate DATETIME NOT NULL
);

-- No two customers share an email address.
CREATE UNIQUE INDEX CustomerEmailIndex ON Customers (`E-mail`);

-- One row per order.
CREATE TABLE `Order` (
    OrderID INT NOT NULL PRIMARY KEY,
    CustID INT NOT NULL,
    Paid BOOLEAN NOT NULL,
    CONSTRAINT FK1 FOREIGN KEY (CustID) REFERENCES Customers (CustID)
);

-- One row per line of an order: a product, how many, and the price of one.
CREATE TABLE tbl_OrderLines (
    LineID INT NOT NULL PRIMARY KEY,
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Qty INT NOT NULL,
    UnitPrice DECIMAL(6, 2) NOT NULL,
    CONSTRAINT FK2 FOREIGN KEY (OrderID) REFERENCES `Order` (OrderID)
);

-- The kitchen looks up order lines by product many times a day.
CREATE INDEX ix1 ON tbl_OrderLines (Product);

-- The front counter's list of orders that haven't been paid yet.
CREATE VIEW vw_Unpaid AS
SELECT OrderID, CustID
FROM `Order`
WHERE Paid = FALSE;

-- A few rows, so the view has something to show.
INSERT INTO Customers (CustID, FirstName, `E-mail`, LastUpdate) VALUES
    (1, 'Maya', 'maya@example.com', '2026-11-20 09:00:00'),
    (2, 'Jordan', 'jordan@example.com', '2026-11-21 10:30:00');

INSERT INTO `Order` (OrderID, CustID, Paid) VALUES
    (101, 1, TRUE),
    (102, 1, FALSE),
    (103, 2, TRUE),
    (104, 2, FALSE);

INSERT INTO tbl_OrderLines (LineID, OrderID, Product, Qty, UnitPrice) VALUES
    (1, 101, 'Blueberry muffin', 4, 3.25),
    (2, 102, 'Sourdough loaf', 1, 6.50),
    (3, 103, 'Cinnamon roll', 2, 4.00),
    (4, 104, 'Croissant', 3, 3.75);

SELECT OrderID, CustID FROM vw_Unpaid ORDER BY OrderID;
