create database project;
select * from project.customers;
select * from project.suppliers;
select * from project.products;
select * from project.order_details;
select * from project.orders;
select * from project.reviews;

-- task 3
-- Retrieve all customers from a specific city
select * from project.customers where city = "Bettyport";

-- Fetch all products under the "Fruits" category.
select * from project.products where Category="Fruits";

-- task 4
-- Add a unique constraint for Name.
Alter table project.customers add constraint uq_Name unique(Name);

-- Task 5: 
-- Insert 3 new rows into the Products table using INSERT statements.
insert into project.products(ProductID,ProductName,Category,SubCategory,PricePerUnit,StockQuantity,SupplierID) values
("0006000b-74cb-44a2-91ed-699aa31c5c6c","prinkles","snacks","sub_snacks-5",70,50,"900b1426-05bb-424f-ac3e-bd1c47eeae7f"),
("0007000b-74cb-44a2-91ed-699aa31d5d8d","choco chip","snacks","sub_snacks-5",100,75,"800b1426-05bb-424f-ac3e-bd1c47eeae7f"),
("0005000b-74cb-44a2-91ed-699aa31c5c9c","lays","snacks","sub_snacks-5",100,50,"700b1426-05bb-424f-ac3e-bd1c47eeae7f");

-- Task 6: 
-- Update the stock quantity of a product where ProductID matches a specific ID.
update project.products 
set StockQuantity = 100
where ProductID = "0006853b-74cb-44a2-91ed-699aa31c5b5b";

-- Task 7: 
-- Delete a supplier from the Suppliers table where their city matches a specific value.
set sql_safe_updates=0;
delete from project.suppliers where city="South Ana";

-- Task 8: 
-- Use SQL constraints to:
--  Add a CHECK constraint to ensure that ratings in the Reviews table are between 1 and 5.
alter  table project.reviews
add constraint ratings
check (rating between 1 and 5);

-- Add a DEFAULT constraint for the PrimeMember column in the Customers table (default value: "No").
alter table project.customers alter column PrimeMember
set default 'No';

-- Task 9: 
-- Write queries using:
-- WHERE clause to find orders placed after 2024-01-01.
select * from project.orders where OrderDate>2024-01-01;

-- HAVING clause to list products with average ratings greater than 4.
select ProductID,avg(rating) as avg_ratings from project.reviews
group by productID
 having avg(rating)>4;
 
 -- GROUP BY and ORDER BY clauses to rank products by total sales.
 select ProductID, sum(Quantity*UnitPrice-Discount) as totalsales
 from project.order_details
 group by productID
 order by totalsales desc;
 
 -- task 10
 -- Calculate each customer's total spending.
 select customerID,sum(OrderAmount+DeliveryFee-DiscountApplied) as totalamount
 from project.orders
 group by customerID; 
 
 -- Rank customers based on their spending.
select c.name,c.customerID,sum(o.OrderAmount + o.DeliveryFee - o.DiscountApplied) as  total_spending,
rank() over(order by sum(o.OrderAmount + o.DeliveryFee - o.DiscountApplied) desc) as  cus_rank from project.orders as o
join project.customers c
on c.CustomerID=o.CustomerID
group by CustomerID; 

-- Identify customers who have spent more than ₹5,000.
select c.name,c.customerID,sum(o.OrderAmount + o.DeliveryFee - o.DiscountApplied) as totalspending from project.orders o 
join project.customers c 
on c.CustomerID=o.CustomerID
group by c.name,c.CustomerID 
having totalspending>5000
order by totalspending asc;

-- Task 11: 
-- Use SQL to:
-- Join the Orders and OrderDetails tables to calculate total revenue per order.
select o1.OrderID,sum(quantity * UnitPrice - Discount) as total from project.orders o1
join project.order_details o2
on o1.orderID=o2.orderID
group by o1.orderID,o2.OrderID
order by total desc;

-- Identify customers who placed the most orders in a specific time period.
select customerID,orderdate,count(orderID) as totalorders
from project.orders
where orderDate ='2025-01-01'
group by CustomerID
order by totalorders desc;

-- Find the supplier with the most products in stock.
select* from project.Suppliers;
select* from project.products; 
select SupplierID,sum(StockQuantity) as totalstock from project.products 
group by SupplierID
order by totalstock desc limit 1;

-- Task 12:
-- Normalize the Products table to 3NF:
-- Separate product categories and subcategories into a new table.
create table project.product_categories((vera_id varchar(100),
 product_id varchar(100),
 product_category varchar(100),
 vera_color varchar(100));
delete project.product_categories;
drop project.product_categories;

create table project.product_category(vera_id varchar(100),
 product_id varchar(100),
 product_category varchar(100),
 vera_color varchar(100));
insert into project.product_category values
("1a","1","0006853b-74cb-44a2-91ed-699aa31c5b5b","sub-bakery"),
("2a","2","0219aafa-5dbc-4d92-acd9-8a78b4158651","sub-dairy"),
("3a","3","0297061c-1241-4540-ac99-ac6a44fa507e","sub-bakery"),
("4a","4","02c7c358-da33-4586-8e32-5e459b7394fc","sub-snacks"),
("5a","5","030ff542-d5f3-4387-9654-90ae0e38702c","sub-meat"),
("6a","6","04c600c0-b84f-4de8-a71e-205528c610eb","sub-fruits"),
("7a","7","04d0f4ba-ccde-47d9-b846-ad470b5048fc","sub-snacks"),
("8a","8","05765892-c750-44cc-96e2-31fa53d42cb2","sub-vegetables"),
("9a","9","059541ff-a15f-4d6d-8a5b-860bbae25715","sub-snacks"),
("10a","10","0628599d-2f51-46a8-ab5e-7e54a383ca44","sub-vegetables");


select * from project.product_categories;
delete from project.product_categories;
insert into project.product_categories
(Category,SubCategory) 
select distinct Category,SubCategory from project.products;

-- Create foreign keys to maintain relationships.

-- Task 13: Write a subquery to:
-- Identify the top 3 products based on sales revenue.
select p.ProductID,p.ProductName,sum(od.Quantity * od.UnitPrice - od.Discount) as sal_re from project.order_details as od
join project.products as p
on p.ProductID = od.ProductID
group by p.ProductID,p.ProductName
order by sal_re desc
limit 3;

-- Find customers who haven’t placed any orders yet.
select c.Name,o.OrderId from project.orders as o
join project.customers as c
on c.CustomerID = o.CustomerID
where o.CustomerID = null;

-- Task 14: Provide actionable insights:
-- Which cities have the highest concentration of Prime members?
select City,count(PrimeMember) from project.customers
where PrimeMember ="Yes"
group by City
order by count(Primemember) desc;

-- What are the top 3 most frequently ordered categories?
select Category,count(Category) as total_quantity_ordered from project.products
group by Category
order by total_quantity_ordered desc
limit 3 ;
	


