# 1) List the product id, product name, unit price and category name of all
# products. Order by category name and within that, by product name.
SELECT
	P.ProductID,
    P.ProductName,
    P.UnitPrice,
    C.CategoryName
FROM
	products P
    LEFT JOIN categories C ON (C.CategoryID = P.CategoryID)
ORDER BY
	C.CategoryName,
    P.ProductName;

# 2) List the product id, product name, unit price and supplier name of all
# products that cost more than $75. Order by product name.
SELECT
	P.ProductID,
    P.ProductName,
    P.UnitPrice,
    S.CompanyName
FROM
	products P
    LEFT JOIN suppliers S ON (P.SupplierID = S.SupplierID)
WHERE
	P.UnitPrice > 75
ORDER BY
	P.ProductName;

# 3)  List the product id, product name, unit price, category name, and supplier
# name of every product. Order by product name.
SELECT
	P.ProductID,
    P.ProductName,
    P.UnitPrice,
    S.CompanyName,
    C.CategoryName
FROM
	products P
    LEFT JOIN suppliers S ON (P.SupplierID = S.SupplierID)
    LEFT JOIN categories C ON (P.CategoryID = C.CategoryID)
ORDER BY
	P.ProductName;
    
# 4)  What is the product name(s) and categories of the most expensive
# products? HINT: Find the max price in a subquery and then use that in
# your more complex query that joins products with categories.
SELECT
	P.ProductName,
    C.CategoryID,
    C.CategoryName
FROM
	products P
    LEFT JOIN categories C ON (P.CategoryID = C.CategoryID)
WHERE
	P.UnitPrice = (
		SELECT
			MAX(UnitPrice)
		FROM
			products
		);
# 5) List the order id, ship name, ship address, and shipping company name of
# every order that shipped to Germany.
SELECT
	O.OrderID,
    O.ShipName,
    S.CompanyName,
    O.ShipCountry
FROM
	orders O
    LEFT JOIN shippers S ON (O.ShipVia = S.ShipperID)
WHERE
	O.ShipCountry = "Germany";
    
# 6) List the order id, order date, ship name, ship address of all orders that
# ordered "Sasquatch Ale"?
 SELECT
	O.OrderID,
    O.OrderDate,
    O.ShipName,
    O.ShipAddress,
    P.ProductName
FROM
	orders O
    LEFT JOIN `order details` OD ON (O.OrderID = OD.OrderID)
    LEFT JOIN products P ON (OD.ProductID = P.ProductID)
WHERE
	P.ProductName = "Sasquatch Ale";
     # NOTE: The orders and products table do not have any column in 
    # common, so we need to use the orderdetails table to bridge
    # between orders and products table. The order of the ON statements
    # matter for the query to run.
	


