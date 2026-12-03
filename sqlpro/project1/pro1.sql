customer table 
============================================================================
create table customers(
customer_id int primary key,
name varchar(30) not null,
email varchar(30),
address varchar(39));


insert into customers values(1,'Alice','milan@gmail.com','surat');
insert into customers values(2,'jatin','jatin@gmail.com','bhavnagar');
insert into customers values(3,'lalit','lalit@gmail.com','surat');
insert into customers values(4,'kisha','kisha@gmail.com','junagadh');
insert into customers values(5,'sumit','sumit@gmail.com','surat');

=>select * from customers;

=>update customers set address='bhavnagar' where customer_id=1;

=>delete from customers where customer_id=5;

=>select name from customers where name='Alice';

=====================================================================
order table 
=====================================================================

create table orders(
order_id int primary key,
customer_id int REFERENCES customers(customer_id),
order_date date,
totalamount decimal(10,2));

insert into orders values (101, 1, '2026-11-10', 1500.00);
insert into orders values (102, 2, '2026-11-15', 3200.50);
insert into orders values (103, 3, '2026-11-20', 850.00);
insert into orders values (104, 4, '2026-11-25', 4500.00);
insert into orders values (105, 5, '2026-11-29', 2100.75);


=>select c.name,o.* from orders o join customers c on o.customer_id=c.customer_id where o.customer_id=1;
=>update orders set totalamount=501.02 where order_id=101;
=>delete from orders where order_id=105;
=>select * from orders where order_date>=curdate()-interval 30 day;
=>select max(totalamount) as hight,min(totalamount) as loest,avg(totalamount)as avreg from orders;


================================================================================
product tables 
=================================================================================
create table products(
pro_id int primary key,
pro_name varchar(30),
price decimal(10,2) not null,
stock int);

insert into products values (1, 'wireless mouse', 650.00, 25);
insert into products values (2, 'mechanical keyboard', 1850.00, 15);
insert into products values (3, 'usb hub', 450.00, 40);
insert into products values (4, 'gaming headset', 1299.00, 10);
insert into products values (5, 'webcam hd', 950.00, 0);

=>select * from products order by price desc;
=>update products set price=3000 where pro_id=2;
=>delete from products where stock=0;
=>select * from products where price BETWEEN 500 and 2000;
=>select max(price)as expenciv,min(price)as chipest from products;


==========================================================================
order details table
=============================================================================

create table odetails(
odetail_id int primary key,
order_id int REFERENCES orders(order_id),
pro_id int REFERENCES products(pro_id),
quantity int,
subtotal decimal(10,2));


insert into odetails values (1, 101, 1, 2, 1300.00);
insert into odetails values (2, 102, 2, 1, 1850.00);
insert into odetails values (3, 101, 3, 3, 1350.00);
insert into odetails values (4, 103, 4, 2, 2598.00);
insert into odetails values (5, 104, 1, 4, 2600.00);

=>select * from odetails where order_id=101;
=>select sum(totalamount)as total_revanue from orders;
=>select p.pro_id, p.pro_name, sum(od.quantity) as total_ordered_qty from products p join odetails od on p.pro_id = od.pro_id group by p.pro_id, p.pro_name order by total_ordered_qty desc limit 3;
=>select pro_id,count(*) as sold from odetails where pro_id=1 group by pro_id;
