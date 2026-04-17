create database shopmanager;
use shopmanager;

create table categories (
	category_id int primary key auto_increment,
    category_name varchar(50)
);
create table products (
	product_id int primary key auto_increment,
    product_name varchar(50),
    price int,
    stock int,
    category_id int 
);
insert into categories (category_id, category_name) values 
(1,'Điện tủ'),
(2,'Thời trang');
insert into products (product_id, product_name, price, stock, category_id) values 
(1,'iphone 15', 25000000, 10, 1),
(2, 'samsung s23', 2000000, 5, 1),
(3, 'áo sơ mi nam', 5000000, 50, 2),
(4, 'giày thể thao', 12000000, 20, 2);

update products 
set price = 26000000
where product_name = 'iphone 15';

delete from products 
where product_id = 4 or price < 1000000;

select * from products;
select * from products
where stock > 15;
select * from products
where price > 1000000 and price < 25000000;

select * from products
where not product_name = 'iphone 15' and stock > 0;

select * from products
where not category_id = 1 and price > 500000; 