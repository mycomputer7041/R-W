products
==================
create table products(
product_id int primary key,
name varchar(30),
category_id int REFERENCES categories(category_id),
price DECIMAL(10,2),
stock_quantity int,
added_date date);

insert into products values(101,'phone',1,10000,3,'2025-02-23');
(102,'t-shert',2,1000,6,'2025-03-25'),
(103,'remotcar',3,5000,3,'2025-02-10'),
(104,'puma',4,80000,1,'2025-05-11'),
(105,'aluto',5,250000,7,'2024-04-19'),
(106,'table',6,5000,3,'2024-06-10');


categories
======================
create table categories(
category_id int primary key,
category_name varchar(30));


insert into categories values(1,'electric'),
(2,'cloth'),
(3,'toy'),
(4,'fation'),
(5,'motors'),
(6,'funicher');


customers
========================
create table customers(
customers_id int primary key,
name varchar(30),
email varchar(30),
phone_number varchar(30),
address varchar(30),
registration_date date);

insert into customers values(1,'milan','milan@gmail.com','7041295288','bhavnagar','2025-04-12'),
(2,'jatin','jatin@gmail.com','7041345288','surat','2025-04-17'),
(3,'lalit','lalit@gmail.com','9987874562','bhavnagar','2025-03-11'),
(4,'keish','krish@gmail.com','9051295288','bhavnagar','2025-06-23'),
(5,'krupa','krupa@gmail.com','7041298765','surat','2025-04-05'),
(6,'harsh','harsh@gmail.com','9900295288','rajkot','2025-07-02');


orders 
================================
create table orders(
order_id int primary key,
customers_id int REFERENCES customers(customers_id),
order_date date,
total_amount decimal(10,2),
status varchar(30));



insert into orders values(101,1,'2025-04-12',33000,'pending'),
(102,2,'2025-03-11',12000,'shipped'),
(103,3,'2025-04-23',4000,'delivered'),
(104,4,'2025-11-12',1000,'cancelled'),
(105,5,'2025-04-09',4000,'pending'),
(106,6,'2025-07-02',9000,'cancelled');

order_item
==================================

create table order_items(
order_item_id int primary key,
order_id int REFERENCES orders(order_id),
product_id int REFERENCES products(product_id),
quantity int,
subtotal decimal(10,2));

insert into order_items values(1,101,101,10,800),
(2,102,102,5,700),
(3,103,103,8,1200),
(4,104,104,3,550),
(5,105,105,5,100),
(6,106,106,6,400);


payments
=======================
create table payments(
payment_id int primary key,
order_id int REFERENCES orders(order_id),
payment_date date,
payment_method varchar(30),
payment_status varchar(30));

insert into payments values(1,101,'2025-02-23','credit','paid'),
(2,102,'2025-02-24','paypal','pending'),
(3,103,'2025-01-25','upi','failed'),
(4,104,'2025-03-26','upi','paid'),
(5,105,'2025-07-22','paypal','failed'),
(6,106,'2025-01-28','paypal','paid');



shipping
=======================
create table shipping(
shipping_id int primary key,
order_id int REFERENCES orders(order_id),
shipping_date date,
delivery_date date,
shipping_status varchar(30));

insert into shipping values(1,101,'2025-03-23','2025-04-24','delivered'),
(2,102,'2025-03-25','2025-04-25','dispatched'),
(3,103,'2025-04-23','2025-05-24','transit'),
(4,104,'2025-04-23','2025-06-24','delivered'),
(5,105,'2025-05-23','2025-07-24','transit'),
(6,106,'2025-06-23','2025-08-24','intransit');



=============
1.1
===
insert into products values (107, 'keyboard', 1, 1500, 10, '2025-08-01');

insert into customers values (7, 'dev', 'dev@gmail.com', '9825012345', 'ahmedabad', '2025-08-01');

insert into orders values (107, 7, '2025-08-02', 1500, 'pending');

1.2
===
update products set stock_quantity = stock_quantity - 2 where product_id = 101 and stock_quantity >= 2;

1.3
===
delete from orders where status = 'cancelled' and order_date < date_sub(CURDATE(), INTERVAL 30 DAY);


=======================
2.1
===
select * from orders where order_date >= date_sub(CURDATE(), INTERVAL 6 MONTH);

2.2
===
select * from products order by price desc limit 5;

2.3
===
select customers_id, count(order_id) as total_orders from orders group by customers_id having count(order_id) > 3;

==========================
3.1
===
select o.* from orders o join payments p on o.order_id = p.order_id where o.status = 'pending' and p.payment_status = 'paid';

3.2
===
select * from products where not (stock_quantity = 0);

3.3
===

select distinct c.* from customers c left join orders o on c.customers_id = o.customers_idwhere year(c.registration_date) > 2022 or o.total_amount > 10000;



====================================
4.1
===
select * from products order by price desc;

4.2
===
select customers_id, count(order_id) as orders from orders group by customers_id;

4.3
===

====================================
5.1
===
select sum(total_amount) as total from orders where status != 'cancelled';

5.2
===


5.3
====
select avg(total_amount) as average from orders;

=========================
6.1
===


6.2
===


===================================
7.1
===
select p.product_id, p.name as product_name, c.category_name, p.price from products p inner join categories c on p.category_id = c.category_id;



===========
8.1
===
select * from orders where customers_id in (select customers_id from customers where year(registration_date) > 2022);

8.2
====



8.3
===
select * from products where product_id not in (select distinct product_id from order_items);

==================================
9.1
===


9.2
===
select shipping_id, order_id, datediff(delivery_date, shipping_date) as days from shipping ;

9.3
===
select order_id, date_format(order_date, '%d-%m-%Y') as forment from orders;

===========================
10.1
====
select product_id, upper(name) as uppercase_name from products;

10.2
====
select customers_id, trim(name) as trimmed_name from customers;


