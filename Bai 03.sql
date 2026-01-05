drop database if exists bai03_db;
create database bai03_db;
use bai03_db;
drop table if exists orders;
create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2)
);
insert into orders values
(1,1,'2025-01-01',5000000),
(2,2,'2025-01-01',7000000),
(3,3,'2025-01-01',2000000),
(4,1,'2025-01-02',3000000),
(5,2,'2025-01-02',4000000),
(6,3,'2025-01-03',12000000),
(7,1,'2025-01-03',1000000);

select order_date,sum(total_amount) as total_revenue,count(order_id) as total_orders
from orders
group by order_date
having sum(total_amount) > 10000000;
