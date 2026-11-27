use company;
#1) Shows the customer locations.

create view view_customer_locations as
select CustomerName, Address,City,PostalCode,Country from customers;

select * from view_customer_locations;

#2) Total quantity ordered for each product.

create view view_product_sales as
select p.ProductName,sum(Quantity) as TotalQuantities from orderdetails od
join products p on od.ProductId = p.ProductId
group by ProductName;

select * from view_product_sales
where TotalQuantities < 159;

#3) Countries With the Most Customers.

create view view_customer_country_count as
select Country,count(CustomerID) as TotalCustomers from customers
group by Country
order by TotalCustomers DESC;

select * from view_customer_country_count;

#4) Orders with Shipper Information.

create view view_order_shipper as
select o.OrderID, o.OrderDate, c.CustomerName,s.ShipperName from orders o
join customers c on c.CustomerID = o.CustomerID
join shippers s on s.ShipperID = o.ShipperID;

select ShipperName, Count(*) as TotalCount from view_order_shipper
group by ShipperName
order by TotalCount DESC;