create database if not exists sql_project;
use sql_project;

create table customers (customer_id    int primary key, customer_name  varchar(100) not null, city varchar(50) not null default 'unknown', 
email varchar(100) not null unique);

create table products (product_id  int primary key, product_name  varchar(100) not null, category  varchar(50) not null,
price int not null check (price > 0), stock int not null default 0 check (stock >= 0));

create table orders (order_id int primary key, customer_id  int not null, order_date date not null,order_status varchar(20) not null
default 'pending' check (order_status in ('pending','shipped','delivered','cancelled')),
foreign key (customer_id) references customers(customer_id));

create table order_items (item_id int primary key, order_id int not null, product_id int not null, quantity int not null check (quantity > 0),
discount decimal(5,2) not null default 0 check (discount >= 0 and discount <= 100),foreign key (order_id)
 references orders(order_id), foreign key (product_id) references products(product_id));

create table payments (payment_id int primary key, order_id int not null, payment_method  varchar(30) not null 
check (payment_method in ('credit card','debit card','upi','net banking','cash on delivery')), amount decimal(10,2) not null check (amount >= 0),
payment_status  varchar(20) not null default 'pending'check (payment_status in ('pending','paid','failed','refunded')),
foreign key (order_id) references orders(order_id));


insert into customers (customer_id, customer_name, city, email) values
(1,  'arjun kumar',     'chennai',    'arjun.kumar@example.com'),
(2,  'priya sharma',    'mumbai',     'priya.sharma@example.com'),
(3,  'rahul verma',     'delhi',      'rahul.verma@example.com'),
(4,  'sneha reddy',     'hyderabad',  'sneha.reddy@example.com'),
(5,  'karthik raja',    'chennai',    'karthik.raja@example.com'),
(6,  'anita desai',     'pune',       'anita.desai@example.com'),
(7,  'vikram singh',    'jaipur',     'vikram.singh@example.com'),
(8,  'meena iyer',      'bangalore',  'meena.iyer@example.com'),
(9,  'rohan mehta',     'ahmedabad',  'rohan.mehta@example.com'),
(10, 'divya nair',      'kochi',      'divya.nair@example.com'),
(11, 'suresh babu',     'coimbatore', 'suresh.babu@example.com'),
(12, 'pooja gupta',     'lucknow',    'pooja.gupta@example.com'),
(13, 'aditya joshi',    'nagpur',     'aditya.joshi@example.com'),
(14, 'lakshmi menon',   'trivandrum', 'lakshmi.menon@example.com'),
(15, 'manoj tiwari',    'bhopal',     'manoj.tiwari@example.com'),
(16, 'nisha kapoor',    'chandigarh', 'nisha.kapoor@example.com'),
(17, 'sanjay patel',    'surat',      'sanjay.patel@example.com'),
(18, 'deepa krishnan',  'madurai',    'deepa.krishnan@example.com'),
(19, 'amit chatterjee', 'kolkata',    'amit.chatterjee@example.com'),
(20, 'farhan ali',      'hyderabad',  'farhan.ali@example.com');

insert into products (product_id, product_name, category, price, stock) values
(1,  'laptop',                'electronics',     55000.00, 25),
(2,  'smartphone',            'electronics',     25000.00, 60),
(3,  'wireless headphones',   'electronics',      3000.00, 100),
(4,  'smart watch',           'electronics',      6000.00, 45),
(5,  'bluetooth speaker',     'electronics',      2500.00, 80),
(6,  'cotton t-shirt',        'clothing',          600.00, 200),
(7,  'women kurti',           'clothing',         1200.00, 150),
(8,  'running shoes',         'footwear',         3500.00, 70),
(9,  'denim jeans',           'clothing',         1800.00, 120),
(10, 'laptop backpack',       'accessories',      1500.00, 90),
(11, 'coffee maker',          'home appliances',  4500.00, 35),
(12, 'mixer grinder',         'home appliances',  3200.00, 40),
(13, 'notebook set',          'stationery',        250.00, 300),
(14, 'office chair',          'furniture',        7500.00, 20),
(15, 'table lamp',            'home decor',        900.00, 85);

insert into orders (order_id, customer_id, order_date, order_status) values
(1,  1,  '2026-01-05', 'delivered'),
(2,  2,  '2026-01-12', 'delivered'),
(3,  3,  '2026-01-20', 'delivered'),
(4,  4,  '2026-02-03', 'shipped'),
(5,  5,  '2026-02-10', 'delivered'),
(6,  6,  '2026-02-18', 'delivered'),
(7,  7,  '2026-03-02', 'shipped'),
(8,  8,  '2026-03-09', 'delivered'),
(9,  9,  '2026-03-15', 'cancelled'),
(10, 10, '2026-03-28', 'delivered'),
(11, 11, '2026-04-04', 'delivered'),
(12, 12, '2026-04-11', 'shipped'),
(13, 13, '2026-04-19', 'delivered'),
(14, 14, '2026-05-02', 'cancelled'),
(15, 15, '2026-05-10', 'delivered'),
(16, 16, '2026-05-21', 'delivered'),
(17, 17, '2026-06-03', 'pending'),
(18, 18, '2026-06-14', 'delivered'),
(19, 19, '2026-06-25', 'shipped'),
(20, 20, '2026-07-06', 'delivered'),
(21, 1,  '2026-07-18', 'delivered'),
(22, 3,  '2026-08-01', 'delivered'),
(23, 5,  '2026-08-12', 'pending'),
(24, 7,  '2026-08-25', 'shipped'),
(25, 9,  '2026-09-05', 'delivered'),
(26, 11, '2026-09-17', 'cancelled'),
(27, 13, '2026-10-02', 'pending'),
(28, 15, '2026-10-20', 'shipped'),
(29, 2,  '2026-11-08', 'delivered'),
(30, 4,  '2026-11-22', 'pending');

insert into order_items (item_id, order_id, product_id, quantity, discount) values
(1,  1,  2,  1, 5),
(2,  2,  6,  2, 0),
(3,  2,  13, 3, 10),
(4,  3,  1,  1, 10),
(5,  4,  3,  1, 0),
(6,  4,  5,  1, 5),
(7,  5,  8,  1, 0),
(8,  6,  7,  2, 10),
(9,  6,  10, 1, 0),
(10, 7,  4,  1, 10),
(11, 8,  11, 1, 0),
(12, 8,  15, 2, 5),
(13, 9,  9,  2, 0),
(14, 10, 14, 1, 5),
(15, 11, 12, 1, 0),
(16, 12, 2,  1, 0),
(17, 12, 3,  2, 10),
(18, 13, 6,  3, 5),
(19, 14, 13, 5, 0),
(20, 15, 8,  2, 10),
(21, 16, 10, 2, 0),
(22, 16, 15, 1, 0),
(23, 17, 5,  2, 0),
(24, 18, 9,  1, 5),
(25, 19, 4,  1, 0),
(26, 19, 3,  1, 5),
(27, 20, 7,  1, 0),
(28, 21, 11, 1, 10),
(29, 22, 3,  2, 0),
(30, 22, 6,  1, 0),
(31, 23, 14, 1, 0),
(32, 24, 12, 2, 5),
(33, 25, 1,  1, 5),
(34, 26, 13, 4, 0),
(35, 26, 10, 1, 10),
(36, 27, 8,  1, 5),
(37, 28, 2,  1, 10),
(38, 29, 15, 3, 0),
(39, 30, 7,  1, 5),
(40, 30, 9,  1, 0);

insert into payments (payment_id, order_id, payment_method, amount, payment_status) values
(1,  1,  'upi',              23750.00, 'paid'),
(2,  2,  'credit card',       1875.00, 'paid'),
(3,  3,  'net banking',      49500.00, 'paid'),
(4,  4,  'debit card',        5375.00, 'paid'),
(5,  5,  'cash on delivery',  3500.00, 'paid'),
(6,  6,  'upi',               3660.00, 'paid'),
(7,  7,  'credit card',       5400.00, 'paid'),
(8,  8,  'debit card',        6210.00, 'paid'),
(9,  9,  'upi',               3600.00, 'refunded'),
(10, 10, 'net banking',       7125.00, 'paid'),
(11, 11, 'cash on delivery',  3200.00, 'paid'),
(12, 12, 'credit card',      30400.00, 'paid'),
(13, 13, 'upi',               1710.00, 'paid'),
(14, 14, 'debit card',        1250.00, 'failed'),
(15, 15, 'upi',               6300.00, 'paid'),
(16, 16, 'cash on delivery',  3900.00, 'paid'),
(17, 17, 'upi',               5000.00, 'pending'),
(18, 18, 'debit card',        1710.00, 'paid'),
(19, 19, 'credit card',       8850.00, 'paid'),
(20, 20, 'upi',               1200.00, 'paid'),
(21, 21, 'net banking',       4050.00, 'paid'),
(22, 22, 'credit card',       6600.00, 'paid'),
(23, 23, 'cash on delivery',  7500.00, 'pending'),
(24, 24, 'upi',               6080.00, 'paid'),
(25, 25, 'net banking',      52250.00, 'paid'),
(26, 26, 'debit card',        2350.00, 'refunded'),
(27, 27, 'upi',               3325.00, 'pending'),
(28, 28, 'credit card',      22500.00, 'paid'),
(29, 29, 'cash on delivery',  2700.00, 'paid'),
(30, 30, 'upi',               2940.00, 'pending');


select *from customers;
select *from products;
select *from orders;
select *from order_items;
select *from payments;

#task 1- basic sql operations


select * from customers where city = 'chennai';
select * from products where price > 1000;
select * from orders where order_date between '2026-01-01' and '2026-01-31';
select * from customers where customer_name like 'a%';
update products set stock = 50 where product_id = 1;
delete from payments where order_id in (select order_id from orders where order_status = 'cancelled'); delete from order_items where order_id in
(select order_id from orders where order_status = 'cancelled'); delete from orders where order_status = 'cancelled';


#task-2 aggregate functions

select sum(amount) as total_revenue from payments;
select avg(price) as average_price from products;
select count(order_id) as total_orders from orders;
select product_id, sum(quantity) as total_sold from order_items group by product_id order by total_sold desc limit 1;
select p.category, sum(p.price * oi.quantity * (1 - oi.discount / 100)) as total_sales from products p join order_items oi on p.product_id = oi.product_id group by p.category;
select customer_id, count(order_id) as total_orders from orders group by customer_id;


#task 3- joins

select c.customer_name, o.order_id, o.order_date, o.order_status from customers c join orders o on c.customer_id = o.customer_id;
select p.product_name, oi.quantity from products p join order_items oi on p.product_id = oi.product_id;
select c.* from customers c left join orders o on c.customer_id = o.customer_id where o.order_id is null;
select o.order_id, o.order_date, o.order_status, p.payment_method, p.amount, p.payment_status from orders o left join payments p on o.order_id = p.order_id;
select c.customer_name, o.order_id, o.order_date, pr.product_name, oi.quantity, p.payment_method, p.amount, p.payment_status from customers c join orders o on c.customer_id = o.customer_id join order_items oi on o.order_id = oi.order_id
 join products pr on oi.product_id = pr.product_id left join payments p on o.order_id = p.order_id;


#task 4- sub queries

select * from products where price > (select avg(price) from products);
select * from customers c where (select count(*) from orders o where o.customer_id = c.customer_id) > (select count(*) / (select count(*) from customers) from orders);
select max(price) as second_highest_price from products where price < (select max(price) from products);
select * from customers where customer_id in (select customer_id from orders);
select * from products where product_id not in (select product_id from order_items);


#task 5- window functions 

select product_id, sum(quantity) as total_sold, rank() over (order by sum(quantity) desc) as sales_rank from order_items group by product_id;

select * from (select c.customer_id, c.customer_name, sum(oi.quantity*p.price*(1-oi.discount/100)) as revenue,
 rank() over(order by sum(oi.quantity*p.price*(1-oi.discount/100)) desc) as revenue_rank from customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id join products p on
 oi.product_id=p.product_id group by c.customer_id, c.customer_name) t where revenue_rank<=3;
 
select o.order_date, sum(oi.quantity*p.price*(1-oi.discount/100)) as daily_sales, sum(sum(oi.quantity*p.price*(1-oi.discount/100))) 
over(order by o.order_date) as running_total from orders o join order_items oi on o.order_id=oi.order_id join products p on oi.product_id=p.product_id group by o.order_date;

select customer_id, order_id, order_date, row_number() over (partition by customer_id order by order_date) as row_num from orders;

select distinct p.category, p.product_name, sum(p.price * oi.quantity) over (partition by p.product_id) * 100 / sum(p.price * oi.quantity) over (partition by p.category) as contribution_percent
 from products p join order_items oi on p.product_id = oi.product_id;


#task 6 - cte 

use sql_project;

with t as (select c.customer_id, c.customer_name, sum(oi.quantity*p.price*(1-oi.discount/100)) as total_purchase from 
customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id join products p on oi.product_id=p.product_id group by c.customer_id, c.customer_name) select * from t order by total_purchase desc limit 5;

with m as (select year(o.order_date) as order_year, month(o.order_date) as order_month,
 sum(oi.quantity*p.price*(1-oi.discount/100)) as revenue from orders o join order_items oi on o.order_id=oi.order_id join products p on oi.product_id=p.product_id group by year(o.order_date), month(o.order_date)) select * from m order by order_year, order_month;
 
with t as (select customer_id, count(order_id) as total_orders
 from orders group by customer_id) select c.customer_id, c.customer_name, t.total_orders from customers c join t on c.customer_id=t.customer_id where t.total_orders>3;

with s as (select p.category, sum(oi.quantity) as total_quantity, sum(oi.quantity*p.price*(1-oi.discount/100)) as total_sales from products p join order_items oi on p.product_id=oi.product_id group by p.category) select * from s order by total_sales desc;


#task 7 - case when

select c.customer_id, c.customer_name, sum(oi.quantity*p.price*(1-oi.discount/100)) as total_purchase, case when
 sum(oi.quantity*p.price*(1-oi.discount/100))>50000 then 'premium' when sum(oi.quantity*p.price*(1-oi.discount/100))>=
 20000 then 'regular' else 'basic' end as customer_category from customers c left join orders o on
 c.customer_id=o.customer_id left join order_items oi on o.order_id=oi.order_id left join products p on
 oi.product_id=p.product_id group by c.customer_id, c.customer_name;

select product_name, price, case when price>5000 then 'expensive' when price>=1000 then 'moderate' else 'budget' end as price_category from products;

select payment_id, order_id, case when payment_status='success' then 'successful' when payment_status='failed' then 'failed' else 'pending' end as status from payments;

select order_id, order_status, case when order_status='delivered' then 'completed' when order_status='shipped' then 'in transit' when order_status='cancelled' then 'cancelled' else 'processing' end as delivery_category from orders; 


#task 8 -views and stored procedures 

create view customer_order_details as select c.customer_id, c.customer_name, o.order_id, o.order_date, o.order_status, p.product_name, oi.quantity, oi.discount from customers c join orders o on c.customer_id=o.customer_id join order_items oi on o.order_id=oi.order_id join products p on oi.product_id=p.product_id;
create view monthly_sales_summary as select year(o.order_date) as order_year, month(o.order_date) as order_month, count(distinct o.order_id) as total_orders, sum(oi.quantity*p.price*(1-oi.discount/100)) as total_sales from orders o join order_items oi on o.order_id=oi.order_id join products p on oi.product_id=p.product_id group by year(o.order_date), month(o.order_date);
create procedure get_orders(in p_id int) select * from orders where customer_id=p_id;
create procedure update_price(in p_id int, in p_price decimal(10,2)) update products set price=p_price where product_id=p_id;
create procedure insert_customer(in p_id int, in p_name varchar(100), in p_city varchar(50), in p_email varchar(100)) insert into customers(customer_id, customer_name, city, email) values(p_id, p_name, p_city, p_email);
create procedure delete_cancelled_orders() delete from orders where order_status='cancelled';
