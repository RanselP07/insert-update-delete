/* 1. Add a new supplier */
INSERT INTO suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage)
VALUES ('Dave Warehouse', 'Dave Dykes', 'Pit Boss', 'Boat', 'South Europe', 'Ocean', '11223', 'Spain', 'Radio', null, null);

/*CHECK*/
SELECT *
FROM suppliers;

/* 2. Add a new product provided by that supplier */
INSERT INTO products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice)
    VALUE ('JAVA & SQL', 30, 7, '1 - JAVA SQL concept', 10);

/*CHECK*/
SELECT *
FROM products;

/* 3. List all products and their suppliers. */
SELECT ProductName, CompanyName
FROM products INNER JOIN suppliers
                         ON products.SupplierID = suppliers.SupplierID;

/* 4. Raise the price of your new product by 15%. */
UPDATE products
SET UnitPrice = (UnitPrice + (UnitPrice * .15))
WHERE SupplierID = 30;

/*CHECK*/
SELECT SupplierID, UnitPrice
FROM products
WHERE SupplierID = 30;

/* 5. List the products and prices of all products from that supplier. */
SELECT *
FROM products;

/* 6. Delete the new product. */
DELETE FROM products
WHERE ProductID = 78;

/* 7. Delete the new supplier. */
DELETE FROM suppliers
WHERE SupplierID = 30;

/* 8. List all products */
SELECT *
FROM products;

/* 9. List all suppliers. */
SELECT *
FROM suppliers;