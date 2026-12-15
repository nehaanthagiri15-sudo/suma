create table capstone_sales_staging(
order_id int,
order_date date,
customer_id int,
product_sku varchar(50),
units_sold int,
gross_revenue varchar(50),
shipping_city varchar(100)
);
insert into capstone_sales_staging
values
(101,'2026-01-15',1001,'p101',2,'1500','peddapally'),
(102,'2026-02-16',1002,'p102',3,'1600','karimnagar'),
(103,'2026-03-17',1003,'p103',4,'2000','hyderabad'),
(104,'2026-04-18',1004,'p104',5,'2200','warangal'),
(105,'2026-05-19',1005,'p105',6,'2400','karimnagar'),
(106,'2026-06-20',1006,'p106',7,'2600','warangal'),
(107,'2026-07-21',1007,'p107',8,'2800','hyderabad'),
(108,'2026-08-22',1008,'p108',9,'3000','hyderabad'),
(109,'2026-09-23',1009,'p109',10,'3200','warangal'),
(110,'2026-10-24',1010,'p110',11,'3400','hyderabad'),
(111,'2026-11-25',1011,'p111',12,'3500','karimnagar');
select * from capstone_sales_staging;
create table capstone_products(
product_sku varchar(50),
product_name varchar(50),
category varchar(40),
unit_cost decimal(10,2));
insert into capstone_products
values('p101','laptop','accessories',300),
('p102','mouse','electonics',800),
('p103','keyboard','accessories',700),
('p104','chair','furniture',400),
('p105','water bottle','accessories',750);
select * from capstone_products
select 
trim(upper(shipping_city)) as cleaned_city,
sum(gross_revenue) as total_revenue,
count(order_id) as total_order
from capstone_sales_staging
group by trim(upper(shipping_city))
order by total_revenue desc;
----inner join---------
select 
p.category,
p.product_name,
sum(s.gross_revenue) as total_revenue,
sum(s.units_sold*p.unit_cost) as total_cost,
sum(s.gross_revenue -
(s.units_sold*p.unit_cost)) as net_profit,
round(
      (
	  sum(s.gross_revenue)-sum(s.units_sold*p.unit_cost)
	 )  /nullif (sum(s.gross_revenue),0)*100,
	 2
   ) as profit_margin_percentage
     from capstone_sales_staging s
	 
       inner join capstone_products p
          on s.product_sku=p.product_sku
       group by p.category,p.product_name
       order by net_profit desc;

--------extract-------
	select 
	     extract(year from order_date)as fiscal_year,
		 extract(quarter from order_date)as fiscal_quarter,
		 extract(month from order_date)as fiscal_month,
		 sum(gross_revenue)as total_revenue,
		 count(order_id)as total_orders
   from capstone_sales_staging
	group by 
        extract(year from order_date),
		   extract(quarter from order_date),
		   extract(month from order_date)
	order by
	       fiscal_year,
		   fiscal_quarter,
		   fiscal_month;
----------CTE-----------
  with product_sales as (
       select 
    p.category,
	p.product_name,
	sum(s.gross_revenue) as total_revenue
	from capstone_sales_staging s
	inner join capstone_products p
	on s.product_sku=p.product_sku
group by 
    p.category,
	p.product_name
)
    select 
	    category,
	         product_name,
			 total_revenue,
    rank() over(
         partition by category
		 order by total_revenue desc
		 ) as category_rank
		 from product_sales
		 order by category,category_rank;
select * from capstone_products;	
select * from capstone_sales_staging;






 