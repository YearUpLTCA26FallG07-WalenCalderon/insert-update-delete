USE northwind;

-- (Template made by AI)
-- ==========================================
-- WORKBOOK 7 - INSERT, UPDATE AND DELETE
-- Author: Walen Calderon
-- ==========================================


-- 01. Add a new supplier.

INSERT INTO suppliers (
CompanyName,
ContactName,
ContactTitle,
Address,
City,
Region,
PostalCode,
Country,
Phone,
Fax
)

VALUES (
    'Caribbean Food Distributors',
    'Walen Calderon',
    'Sales Manager',
    '125 Main Street',
    'Perth Amboy',
    'NJ',
    '08861',
    'USA',
    '732-555-0100',
    NULL
);






-- 02. Add a new product provided
-- by that supplier.
INSERT INTO products (
	ProductName,
	SupplierID,
	CategoryID,
	QuantityPerUnit,
	UnitPrice,
	UnitsInStock,
	UnitsOnOrder,
	ReorderLevel,
	Discontinued
)
VALUES
(
 'Dominican Coffee',
    30,
    1,
    '12 bags x 500 g',
    15.99,
    100,
    0,
    20,
    0
);



-- 03. List all products and their suppliers.
SELECT *
FROM suppliers
JOIN products ON suppliers.SupplierID = products.SupplierID;


-- 04. Raise the price of your new product
-- by 15%.

UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductID = 78;


-- 05. List the products and prices
-- of all products from that supplier.
SELECT * FROM products WHERE SupplierID = 30;



-- 06. Delete the new product.
DELETE FROM products WHERE ProductID = 78;



-- 07. Delete the new supplier.
DELETE FROM suppliers WHERE SupplierID = 30;


-- 08. List all products.
SELECT * FROM products;


-- 09. List all suppliers.
SELECT * FROM suppliers;