-------------------Source Dim_product
SELECT 
	ProductID AS product_id ,
	Name AS product_name,
	Color,
	ReorderPoint AS reorder_point,
	StandardCost AS standard_cost,
	ProductSubcategoryID,
	ProductModelID
FROM Production.Product
---------------------loukup ProductMode
SELECT
	pm.ProductModelID,
	pm.Name AS model_name,
	pd.Description AS Product_description
FROM [Production].[ProductModel] AS pm
	LEFT JOIN production.ProductModelProductDescriptionCulture AS pdi 
		ON pm.ProductModelID = pdi.ProductModelID
	LEFT JOIN [Production].[ProductDescription] AS pd
		ON pdi.ProductDescriptionID = pd.ProductDescriptionID
WHERE pdi.CultureID = 'en' OR pdi.CultureID IS null
UNION ALL
SELECT null,null,null

--------------------loukup ProductSubcategory and product catagory

SELECT
	psc.ProductSubcategoryID,
	psc.Name AS product_subcategory,
	pc.name AS product_category
FROM [Production].[ProductSubcategory] AS psc
	LEFT JOIN [Production].[ProductCategory] AS pc
		ON psc.ProductCategoryID = pc.ProductCategoryID
UNION ALL
SELECT null,null,null
---------------------------------------source Dim_Territory
select TerritoryID AS territory_id,
	Name AS territory_name,
	CountryRegionCode AS country_code
FROM Sales.SalesTerritory

---------------------------------loukup country code
select [country_id],
    [counttry_name] AS territory_country,
    [country_code],
    [country_region] AS territory_group
FROM [AdventureWorks2014].[dbo].[lookup_country]


------------------------------------fact sales--------
---source order header
SELECT
	SalesOrderID,
	SalesOrderNumber,
	CONVERT(date, OrderDate) AS OrderDate,
	CustomerID,
	TerritoryID,
	TaxAmt,
	Freight
FROM Sales.SalesOrderHeader
WHERE OnlineOrderFlag = 1
ORDER BY SalesOrderID
----------------------
---source order Detailes
﻿select SalesOrderID,
	SalesOrderDetailID,
	OrderQty,
	ProductID,
	UnitPrice,
	UnitPriceDiscount,
	LineTotal
FROM sales.SalesOrderDetail
ORDER BY SalesOrderID
------------------
--loukup Dim_customer
﻿select customer_key,
	customer_id
FROM dim_customer
WHERE is_current = 1
------------
--loukup Dim_Product
﻿select product_key,
	product_id,
	standard_cost
FROM dim_product
WHERE is_current = 1
-----------------------
--luokup Dim_territory
select territory_key,
	territory_id
FROM dim_territory
WHERE is_current = 1
--------------------
--loukup Dim_Date
select date_key AS order_date_key,
	full_date
FROM dim_date