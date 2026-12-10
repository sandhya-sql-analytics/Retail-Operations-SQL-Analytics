CREATE TABLE customers(
  custid INT IDENTITY(1,1)PRIMARY KEY,
  custname VARCHAR(60) NOT NULL,
  city VARCHAR(40) NOT NULL,
  segment VARCHAR (20) CHECK (segment in ('retail','corporate','VIP'))
  );



CREATE TABLE products(
  productid INT IDENTITY(1,1) PRIMARY KEY,
  productname VARCHAR(50) NOT NULL,
  category VARCHAR(40) NOT NULL,
  unitprice DECIMAL(10,2) NOT NULL
  );



CREATE TABLE orders(
  orderid INT IDENTITY(1001,1) PRIMARY KEY,
  custid INT FOREIGN KEY REFERENCES customers(custid),
  productid INT FOREIGN KEY REFERENCES products(productid),
  orderdate DATE NOT NULL,
  quantity INT NOT NULL,
  status VARCHAR(20) NOT NULL
  );







-- performance indexes
CREATE INDEX IX_orders_orderdate ON orders(orderdate)



insert into customers(custname,city,segment)
values 
  ('Karthik Rao', 'Hyderabad', 'VIP'),
('Sneha Reddy', 'Bengaluru', 'Corporate'),
('Manoj Kumar', 'Visakhapatnam', 'Retail'),
('Divya Nair', 'Chennai', 'VIP'),
('Praveen Varma', 'Hyderabad', 'Retail');




insert into products(productname,category,unitprice)
values
  ('ThinkPad Laptop', 'Electronics', 65000.00),
('27-Inch Monitor', 'Electronics', 18000.00),
('Ergonomic Chair', 'Furniture', 14000.00),
('Mechanical Keyboard', 'Accessories', 4500.00);


insert into orders(custid,productid,orderdate,quantity,status)
values
  (1, 1, '2026-01-10', 2, 'Delivered'),
(1, 2, '2026-02-14', 1, 'Delivered'),
(2, 1, '2026-02-20', 3, 'Delivered'),
(3, 3, '2026-03-05', 2, 'Delivered'),
(4, 2, '2026-03-18', 4, 'Delivered'),
(2, 4, '2026-04-02', 5, 'Cancelled'),
(4, 1, '2026-04-15', 1, 'Delivered');



--- business analytic queries

-- checking inactive customers

select c.custname,c.city,c.segment
from customers c
left join orders o 
on c.custid = o.custid
where o.orderid IS NULL


-- delivered revenue by the segment


select p.category , sum(o.quantity*p.unitprice) as totalrevenue
from products p
inner join orders o
on p.productid = o.productid
where status = 'delivered'
group by p.category
order by totalrevenue desc


--top spending customer per city

WITH cityspend AS(
  select c.custname,c.city,sum(o.quantity*p.unitprice) as totalspend,
  DENSE_RANK() OVER(PARTITION BY c.city order by sum(o.quantity*p.unitprice) desc) AS RNK
  from customers c
  inner join orders o on c.custid =o.custid
  inner join products p on p.productid=o.productid
  where o.status='delivered'
  group by c.custname,c.city
  )
select custname,city , totalspend
from cityspend
where RNK =1
GO



-- reporting view(vw_salessummary)


CREATE VIEW vw_salessummary
AS
  select o.orderid,o.orderdate,c.custname,c.city,c.segment,
p.productname,p.category,(o.quantity*p.unitprice) as totalrevenue,o.status
from orders o
inner join customers c on c.custid=o.custid
inner join products p on p.productid=o.productid
GO


--Parameterized Stored Procedure (sp_GetCityRevenue)


CREATE PROCEDURE sp_GetCityRevenue 
  @city VARCHAR(40)

AS
BEGIN
  select city , category , sum(totalrevenue) as totalrevenue,count(orderid) as totalorders
from vw_salessummary
where city=@city
AND status='delivered'
group by city, category
order by totalrevenue desc
END
GO













  
  
  
