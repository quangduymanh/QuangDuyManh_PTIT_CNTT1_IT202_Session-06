drop database if exists bai04_db;
create database bai04_db;
use bai04_db;

drop table if exists order_items;
drop table if exists products;
create table products (
    product_id int primary key,
    product_name varchar(255),
    price decimal(10,2)
);
create table order_items (
    order_id int,
    product_id int,
    quantity int,
    foreign key (product_id) references products(product_id)
);

insert into products values
(1,'dien thoai',5000000),
(2,'laptop',15000000),
(3,'tai nghe',1000000),
(4,'ban phim',2000000),
(5,'chuot',500000);

insert into order_items values
(101,1,2),
(102,1,1),
(103,2,1),
(104,2,2),
(105,3,5),
(106,4,3),
(107,5,10);

select p.product_id,p.product_name,sum(oi.quantity) as total_quantity_sold
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select p.product_id,p.product_name,sum(oi.quantity * p.price) as revenue,
avg(p.price) as avg_price
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select p.product_id, p.product_name, sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(oi.quantity * p.price) > 5000000;
