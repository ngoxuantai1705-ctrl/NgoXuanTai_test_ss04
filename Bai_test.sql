create database ShopManagers;
use  ShopManagers;

create table Categories(
category_id char(5) primary key not null,
category_name varchar(100) not null unique
);

create table Products(
product_id char(5) primary key not null,
product_name varchar(100) not null unique,
price decimal(10,2) not null check(price>0),
stock int not null check(stock>=0),
foreign key (category_id) references Categories(category_id)
);

insert into Categories(category_id, category_name)
value (1, 'Dien tu'), (2, 'Thoi trang');

insert into Products(product_id, product_name, price, stock)
value (1, 'iphone 15', 25000000, 10, 1), (2, 'samsung s23', 20000000, 5, 1), (3, 'ao so mi', 500000, 50, 2), (4, 'giay the thao', 1200000, 20, 2);

update Products
set price=26000000
where product_id=1;

update Products
set stock=stock+10
where Categories='Dien tu';

delete from products 
where product_id = 4;

delete from products 
where price < 1000000;

select * from Products;
select * from Products 
where stock_quantity > 15;

select * from Products where price between 1000000 and 25000000;

select * from Products where product_name <> 'iPhone 15' and stock > 0;

select * from Products where category_id <> 1 and price > 500000;



