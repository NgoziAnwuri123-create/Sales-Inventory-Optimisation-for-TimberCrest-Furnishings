-- General questions --- 
--- 1) What are the full details of all recorded orders, products, and property locations?--

Select * From orders;

Select * From products;

Select * From propertyinfo;

-- 2) What are the unique geographic locations (cities and states) where our customer properties are situated?

Select 
Distinct ("PropertyCity")
From propertyinfo;


Select 
DIstinct ("PropertyState")
from propertyinfo;


--- 3) What are the distinct categories of products currently offered in our catalog?--- 

Select 
Distinct("ProductCategory")
From products;

-- There are 5 unique product categories which are public areas, furnihsings, housekeeping, maintenanace 
-- and office supplies

-- Product Analysis Questions ---- 

-- 1) How many individual products are maintained within each specific product category?


Select "ProductCategory" , 
		Count("ProductCategory") as "Product count"
From products
Group by "ProductCategory";


-- 2) What are the top five high-ticket items by price point?

Select "ProductName", Sum("Price") as "New Price"
From products
Group by "ProductName"
Order by "New Price" DESC
Limit 5


-- 3) What is the average price of products within each category, rounded for financial reporting?

Select "ProductName", round(avg("Price"),2) as "Avg Price"
From products
Group by "ProductName"
Order by "Avg Price" DESC

-- 4) Which products in our inventory begin with the letter 'T' like function?

Select "ProductName"
From products
Where "ProductName" iLike 't%';


-- 5) Which products are identified as paper-based or contain "paper" in their description?

Select "ProductName"
From products
Where "ProductName" ILike '%paper%';


-- 6) Which specific items are positioned in our premium price bracket (above $200)?
Select "ProductName", Sum("Price") as "New Price"
From products
Group by "ProductName"
Having sum("Price") > 200
Order by "New Price" desc; 


-- 7) What are the three most affordable products available for order? -- 
Select "ProductName", Round(Avg("Price"),2) as "New Price"
From products
Group by "ProductName"
Having Avg("Price") = (Select Min("Price")From products)


-- 8) How does our inventory break down when segmented into "Premium" (Above 200) versus "Standard" (Below or Equal to 200) price tiers?

Select "ProductName", "Price",
Case When "Price" > 200 
	Then 'Premuim' 
	ELSE 'Standard'
	End as "price category"
From products;


-- Order and sales trend -- 
-- 1) What is the total volume of product units moved across the entire operation?

SELECT SUM("Quantity") as "Total Product Unit"
From ORDERS

--- 2) How does the total quantity ordered in 2016 compare to the performance in 2015?
SELECT Extract(Year from("OrderDate")), 
	   Sum("Quantity")
From ORDERS
Group by Extract(Year from("OrderDate"))

-- version 2 -- 
SELECT Extract(Year from("OrderDate")), 
		Sum("Quantity")
From ORDERS
Where Extract(Year from("OrderDate")) in (2015,2016)
Group by Extract(Year from("OrderDate"))


-- 3) What is the specific order history and activity for high-priority Properties 1, 10, and 20?

Select * 
From orders
Where "PropertyID" in (1,10,20)



