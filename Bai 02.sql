drop database if exists bai02_db;
create database bai02_db;
use bai02_db;
drop table if exists order_items;
drop table if exists orders;
drop table if exists customers;
create table customers (
    customer_id int primary key,
    full_name varchar(255),
    city varchar(255)
);

create table orders (
    order_id int primary key,
    customer_id int,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
);

create table order_items (
    order_item_id int primary key,
    order_id int,
    price decimal(10,2),
    quantity int,
    foreign key (order_id) references orders(order_id)
);
insert into customers values
(1,'nguyen van an','ha noi'),
(2,'tran thi binh','hai phong'),
(3,'le minh chau','da nang');
insert into orders values
(101,1,null),
(102,1,null),
(103,2,null),
(104,3,null);
insert into order_items values
(1,101,100000,2),
(2,101,50000,1),
(3,102,200000,1),
(4,103,150000,3),
(5,104,300000,1),
(6,104,100000,2);

update orders o
join (
select order_id, sum(price * quantity) as total
from order_items
group by order_id
)
t on o.order_id = t.order_id
set o.total_amount = t.total
where o.order_id > 0;

select c.customer_id,c.full_name,sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select c.customer_id,c.full_name,max(o.total_amount) as max_order_value
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select c.customer_id,c.full_name,sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
order by total_spent desc;
