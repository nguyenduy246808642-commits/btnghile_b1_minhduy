create database b1;
use b1;

create table customers (
	customer_id varchar(5) primary key,
    full_name varchar(100) not null,
    phone varchar(15) not null,
    address varchar(100) not null,
    customer_type varchar(20) not null
);

create table products (
    id int primary key auto_increment,
    product_name varchar(150) not null,
    category varchar(100),
    price decimal(10,2) not null check (price > 0),
    stock int not null default 0 check (stock >= 0)
);

create table orders (
    id int primary key auto_increment,
    customer_id varchar(5),
    order_date date not null,
    status enum('completed', 'cancelled') default 'completed',
    foreign key (customer_id) references customers(customer_id)
);

create table order_details (
    id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int not null check (quantity > 0),
    total_price decimal(12,2) not null check (total_price >= 0),
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

insert into customers (customer_id, full_name, phone, address, customer_type)
values
('u001', 'nguyen van a', '0900000001', 'ha noi', 'vip'),
('u002', 'tran thi b', '0900000002', 'ha noi', 'vip'),
('u003', 'le van c', '0900000003', 'da nang', 'normal'),
('u004', 'pham thi d', '0900000004', 'hcm', 'normal'),
('u005', 'hoang van e', '0900000005', 'hcm', 'normal'),
('u006', 'do thi f', '0900000006', 'hue', 'normal'),
('u007', 'vu van g', '0900000007', 'hai phong', 'normal');

insert into products (product_name, category, price, stock) 
values
('iphone 13', 'dien thoai', 15000000, 10),
('samsung s22', 'dien thoai', 14000000, 8),
('xiaomi mi 11', 'dien thoai', 9000000, 0), 
('macbook air', 'laptop', 25000000, 5),
('dell xps 13', 'laptop', 27000000, 4),
('hp pavilion', 'laptop', 20000000, 6),
('airpods pro', 'phu kien', 5000000, 15),
('chuot logitech', 'phu kien', 700000, 20),
('ban phim co', 'phu kien', 1500000, 12),
('sac du phong', 'phu kien', 600000, 25);

insert into orders (customer_id, order_date, status) 
values
('u001', '2025-01-10', 'completed'),
('u002', '2025-02-15', 'completed'),
('u003', '2025-03-01', 'cancelled'),
('u004', '2025-03-20', 'completed'),
('u005', '2025-04-05', 'completed');

insert into order_details (order_id, product_id, quantity, total_price)
values
(1, 1, 1, 15000000),
(1, 7, 2, 10000000),
(1, 8, 1, 700000),
(2, 2, 1, 14000000),
(2, 9, 1, 1500000),
(3, 3, 1, 9000000),
(3, 10, 2, 1200000),
(4, 4, 1, 25000000),
(4, 7, 1, 5000000),
(4, 8, 2, 1400000),
(5, 5, 1, 27000000),
(5, 6, 1, 20000000);

update products
set stock = stock - 5
where id = 1;
