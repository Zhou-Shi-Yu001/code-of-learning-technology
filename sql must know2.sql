create database `sealbase`;
use `sealbase`;
set sql_safe_updates = 0;

-- 销售产品供应商
create table `Vendors` (
	`vend_id` char(10) primary key not null,
    `vend_name` varchar(20) not null,
    `vend_address` varchar(30),
    `vend_city` varchar(20),
    `vend_state` varchar(20),
    `vend_zip` varchar(20),
    `vend_country` varchar(20)
);	
drop table `Vendors`;

-- 产品目录
create table `Products` (
	`prod_id` char(10) primary key,
    `vend_id` char(10),
    `prod_name`  varchar(20),
    `prod_price` decimal(8,2),
    `prod_desc` varchar(1000),
   foreign key (`vend_id`) references `Vendors` (`vend_id`) on delete cascade
);
drop table `Products`;

create table `Customers` (
	`cust_id` varchar(10)  primary key,
    `cust_name` varchar(50),
    `cust_address` varchar(50),
    `cust_city` varchar(50),
    `cust_state` varchar(20),
    `cust_zip` varchar(20),
	`cust_country` varchar(50),
    `cust_contact` varchar(20),
	`cust_email` varchar(225)
);
drop table `Customers`;

create table `Orders` (
	`order_num` int primary key not null,
    `order_date` datetime not null,
    `cust_id` varchar(10) not null,
	 foreign key (`cust_id`) references `Customers` (`cust_id`) on delete cascade
);
drop table `Orders`;

create table `OrderItems` (
	`order_num` int ,
     `order_item` int,
    `prod_id` varchar(10),
    `quantity` int,
    `item_price` decimal(8,2),
    primary key(`order_num`, `order_item`)
 );
 drop table `OrderItems`;
 
 alter table `OrderItems` 
 add foreign key (`order_num`) 
 references `Orders` (`order_num`) on delete cascade;   
 
 alter table `OrderItems`
 add foreign key (`prod_id`)
 references `Products` (`prod_id`) on delete set null;
 
 -- Populate Customers table
-- ------------------------
INSERT INTO `Customers` (cust_id, cust_name, cust_address, cust_city, cust_state, cust_zip, cust_country, cust_contact, cust_email)
VALUES 
('1000000001', 'Village Toys', '200 Maple Lane', 'Detroit', 'MI', '44444', 'USA', 'John Smith', 'sales@villagetoys.com');
INSERT INTO  `Customers` (cust_id, cust_name, cust_address, cust_city, cust_state, cust_zip, cust_country, cust_contact, cust_email)
VALUES
('1000000002', 'Kids Place', '333 South Lake Drive', 'Columbus', 'OH', '43333', 'USA', 'Michelle Green', null);
INSERT INTO `Customers` (cust_id, cust_name, cust_address, cust_city, cust_state, cust_zip, cust_country, cust_contact, cust_email)
VALUES  
('1000000003', 'Fun4All', '1 Sunny Place', 'Muncie', 'IN', '42222', 'USA', 'Jim Jones', 'jjones@fun4all.com'),
('1000000004', 'Fun4All', '829 Riverside Drive', 'Phoenix', 'AZ', '88888', 'USA', 'Denise L. Stephens', 'dstephens@fun4all.com');
INSERT INTO `Customers` (cust_id, cust_name, cust_address, cust_city, cust_state, cust_zip, cust_country, cust_contact)
VALUES
('1000000005', 'The Toy Store', '4545 53rd Street', 'Chicago', 'IL', '54545', 'USA', 'Kim Howard');

-- ----------------------
-- Populate Vendors table
-- ----------------------
INSERT INTO Vendors(vend_id, vend_name, vend_address, vend_city, vend_state, vend_zip, vend_country)
VALUES
('BRS01','Bears R Us','123 Main Street','Bear Town','MI','44444', 'USA'),
('BRE02','Bear Emporium','500 Park Street','Anytown','OH','44333', 'USA'),
('DLL01','Doll House Inc.','555 High Street','Dollsville','CA','99999', 'USA'),
('FRB01','Furball Inc.','1000 5th Avenue','New York','NY','11111', 'USA'),
('FNG01','Fun and Games','42 Galaxy Road','London', NULL,'N16 6PS', 'England'),
('JTS01','Jouets et ours','1 Rue Amusement','Paris', NULL,'45678', 'France');
select * from `Vendors`;
-- -----------------------
-- Populate Products table
-- -----------------------
INSERT INTO Products(prod_id, vend_id, prod_name, prod_price, prod_desc)
VALUES
('BR01', 'BRS01', '8 inch teddy bear', 5.99, '8 inch teddy bear, comes with cap and jacket'),
('BR02', 'BRS01', '12 inch teddy bear', 8.99, '12 inch teddy bear, comes with cap and jacket'),
('BR03', 'BRS01', '18 inch teddy bear', 11.99, '18 inch teddy bear, comes with cap and jacket'),
('BNBG01', 'DLL01', 'Fish bean bag toy', 3.49, 'Fish bean bag toy, complete with bean bag worms with which to feed it'),
('BNBG02', 'DLL01', 'Bird bean bag toy', 3.49, 'Bird bean bag toy, eggs are not included'),
('BNBG03', 'DLL01', 'Rabbit bean bag toy', 3.49, 'Rabbit bean bag toy, comes with bean bag carrots'),
('RGAN01', 'DLL01', 'Raggedy Ann', 4.99, '18 inch Raggedy Ann doll'),
('RYL01', 'FNG01', 'King doll', 9.49, '12 inch king doll with royal garments and crown'),
('RYL02', 'FNG01', 'Queen doll', 9.49, '12 inch queen doll with royal garments and crown');
select * from `Products`;
delete from `Products`;

-- ---------------------
-- Populate Orders table
-- ---------------------
INSERT INTO Orders(order_num, order_date, cust_id)
VALUES
(20005, '2020-05-01', '1000000001'),
(20006, '2020-01-12', '1000000003'),
(20007, '2020-01-30', '1000000004'),
(20008, '2020-02-03', '1000000005'),
(20009, '2020-02-08', '1000000001');
select * from `Orders`;

-- -------------------------
-- Populate OrderItems table
-- -------------------------
select * from `Products`;
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES
(20005, 1, 'BR01', 100, 5.49),
(20005, 2, 'BR03', 100, 10.99),
(20006, 1, 'BR01', 20, 5.99),
(20006, 2, 'BR02', 10, 8.99),
(20006, 3, 'BR03', 10, 11.99),
(20007, 1, 'BR03', 50, 11.49),
(20007, 2, 'BNBG01', 100, 2.99),
(20007, 3, 'BNBG02', 100, 2.99),
(20007, 4, 'BNBG03', 100, 2.99),
(20007, 5, 'RGAN01', 50, 4.49),
(20008, 1, 'RGAN01', 5, 4.99),
(20008, 2, 'BR03', 5, 11.99),
(20008, 3, 'BNBG01', 10, 3.49),
(20008, 4, 'BNBG02', 10, 3.49),
(20008, 5, 'BNBG03', 10, 3.49),
(20009, 1, 'BNBG01', 250, 2.49),
(20009, 2, 'BNBG02', 250, 2.49),
(20009, 3, 'BNBG03', 250, 2.49);

delete from `OrderItems`;

INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20005, 1, null, 100, 5.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20005, 2, 'BR03', 100, 10.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20006, 1, 'BR01', 20, 5.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20006, 2, 'BR02', 10, 8.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20006, 3, 'BR03', 10, 11.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20007, 1, 'BR03', 50, 11.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20007, 2, 'BNBG01', 100, 2.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20007, 3, 'BNBG02', 100, 2.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20007, 4, 'BNBG03', 100, 2.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20007, 5, 'RGAN01', 50, 4.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20008, 1, 'RGAN01', 5, 4.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20008, 2, 'BR03', 5, 11.99);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20008, 3, 'BNBG01', 10, 3.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20008, 4, 'BNBG02', 10, 3.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20008, 5, 'BNBG03', 10, 3.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20009, 1, 'BNBG01', 250, 2.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20009, 2, 'BNBG02', 250, 2.49);
INSERT INTO OrderItems(order_num, order_item, prod_id, quantity, item_price)
VALUES(20009, 3, 'BNBG03', 250, 2.49);

-- 无重复值
select vend_id, prod_price
from Products;
select distinct vend_id, prod_price
from Products;

-- 限制结果
select prod_name
from Products
limit 5;

select prod_name
from Products
limit 5 offset 5;

select prod_name
from Products
limit 3,4;

-- 挑战题2.9
select cust_id
from Customers;

select distinct prod_id
from OrderItems;

-- 3.指定方向排序
select prod_id, prod_price, prod_name
from Products
order by prod_price desc;

select prod_id, prod_price, prod_name
from Products
order by prod_price desc, prod_name;
 
-- 3.6挑战题
select cust_name
from Customers
order by cust_name desc;
-- describe Customers;

select cust_id, order_num
from Orders
order by cust_id, order_date desc;
describe Orders;

describe OrderItems;
select order_num, item_price
from OrderItems
order by order_num desc, item_price desc; 

-- 4.bettween 范围值检查
select prod_name, prod_price
from `Products`
where `prod_price` between 5 and 10;

-- 无值检查
select cust_name
from Customers
where cust_email is null;

-- 4.4挑战题
select prod_id, prod_price
from Products
where prod_price = 9.49;

-- 5.1.1 and操作符
select prod_id, prod_price, prod_name
from Products
where vend_id = 'DLL01' and prod_price <= 4;

-- or操作符
select vend_id, prod_price, prod_name
from Products
where vend_id = 'DLL01' or vend_id = 'BRS01'
order by prod_price;

-- 5.1.3求值顺序
select prod_name, prod_price
from Products
where (vend_id = 'DLL01' or vend_id = 'BRS01') and prod_price >= 10;

-- 5.2 IN操作符
select prod_name, prod_price
from Products
where vend_id in ('DLL01', 'BRS01')
order by prod_name;

-- 5.3 not操作符
select prod_name
from Products
where not vend_id = 'DLL01'
order by prod_name;

-- 5.5挑战题
describe Vendors;
select vend_name
from Vendors
where vend_country = 'USA' and vend_state =  'CA';

describe OrderItems;
select order_num, prod_id, quantity
from OrderItems
where prod_id in ('BR01','BR02','BR03') and quantity >= 100;

select prod_name, prod_price
from Products
where prod_price >= 3 and prod_price <=6
order by prod_price ;

-- 6.1.1通配符
select prod_id, prod_name
from Products
where prod_name like 'Fish%';

select prod_id, prod_name
from Products
where prod_name like '%bean bag%';

--  6.1.3方括号通配符。找出所有名字以J 或M 起头的联系人
select cust_contact
from Customers
where cust_contact like '[JM]%'
order by cust_contact;
-- 这个集合不生效

-- 6.4挑战题
-- 1.
select prod_name, prod_desc
from Products
where prod_desc like '%toy%'
order by prod_name;

-- 2.
select prod_name, prod_desc
from Products
where not prod_desc like '%toy%'
order by prod_name;

-- 3.
select prod_name, prod_desc
from Products
where prod_desc like '%toy%' and prod_desc like '%carrots'
order by prod_name;

-- 4.
select prod_name, prod_desc
from Products
where prod_desc like '%toy%carrots%'
order by prod_name;

-- ---------------------
 -- 7.创建计算字段
 -- 7.2拼接字段 mysql不支持加号拼接
 /* select vend_name + '(' vend_country + ')'
 from Vendors
 order by vend_name; */
select concat(vend_name, ' (', vend_country, ')' ) 
as vend_title
from Vendors
order by vend_name;
-- 7.3执行算术计算
select prod_id, quantity, item_price, quantity * item_price as expanded_price
from OrderItems
where order_num = 20008;

-- 7.5挑战题
-- 1.
select 	vend_id, 
		vend_name as vname, 
        vend_address as vaddress, 
        vend_city as vcity
from Vendors
order by vname;
-- 2.
select 	prod_id, 
		prod_price, 
        prod_price * 0.9 as sale_price
from Products
order by prod_id;

-- 8.2.1 文本处理函数
select vend_name, upper(vend_name) as vname_upcase
from Vendors
order by vend_name;

-- soundex函数
select cust_name, cust_contact
from Customers
where soundex(cust_contact) = soundex('Michael Green'); 

-- 8.2.2日期和时间处理函数
-- year函数提取年份
select order_num
from Orders
where year(order_date) = 2020;
-- select * from Orders;
-- describe Orders;

-- 8.4挑战题
-- 1.
select cust_id, cust_name,
		concat( upper(left(cust_contact, 2)), upper(left(cust_city, 3)) ) 
		as user_login
from customers;        
-- describe customers;
 show tables;
-- 2.
select order_num, order_date
from orders
where year(order_date) = 2020 and month(order_date) = 01
order by order_date;

-- 9.1.1 avg()函数
-- 返回所有价格平均值
select avg(prod_price) as avg_price
from Products;
describe Products;

-- 对某列中所有符合条件的值求均值并返回
select avg(prod_price) as avg_price
from Products
where vend_id = 'DLL01'; 

-- 9.1.2 count()函数
-- 返回顾客表中的总行数
select count(*) as num_cust
from Customers;
-- 对指定列中有值的行进行计数
select count(cust_email) as num_cust
from Customers;

describe Customers;
select cust_email
from Customers;

-- 9.1.3 max()函数
-- 返回prod_price列的最大值
select max(prod_price) as max_price
from Products;
-- 对非数值函数使用max() 
select max(cust_email) as max_email
from Customers; 

-- 9.1.5 sum()函数
-- 返回订单为20005所有物品数量之和
select sum(quantity) as itmes_ordered
from OrderItems
where order_num = 20005;

-- 合计每项物品的item_price*quantity ,得出总的订单金额：
select sum(item_price * quantity) as total_price
from OrderItems
where order_num = 20005;

describe OrderItems;

-- 9.2使用distinct聚集不同值
-- 返回特定供应商提供的产品的平均价格
select avg(distinct prod_price) as avg_price
from Products 
where vend_id = 'DLL01';

-- 9.3组合聚集函数
select 
	count(*) as num_itmes,
    min(prod_price) as price_min,
    max(prod_price) as price_max,
    avg(prod_price) as price_avg
from Products;    
    
-- 9.5挑战题
-- 1.
select sum(quantity) as cunt_quantity    
from OrderItems;

-- 2.
select sum(quantity) as count_item
from OrderItems
where prod_item = 'BR01';
describe OrderItems;

-- 3.
select max(prod_price) as max_price
from Products
where prod_price <= 10 ;

-- 10. 分组数据
-- 按供应商id返回提供的产品数目：
select vend_id, count(*) as num_prods
from Products
group by vend_id;

-- 10.3过滤分组
-- 按顾客id返回所有订单大于2的顾客id和订单
describe Orders;
select cust_id, count(*) as orders
from Orders
group by cust_id
having count(*) >= 2;

-- where和having同时出现
-- 列出具有两个以上产品且其价格大于等于4 的供应商：
select vend_id, count(*) as num_prods
from Products
where prod_price >= 4
group by vend_id
having count(*) >= 2;

-- 10.4 分组和排序
-- 返回3个以上物品的订单号及物品数目
select order_num, count(*) as items
from OrderItems
group by order_num
having count(*) >= 3;

-- 按物品数目排序
select order_num, count(*) as items
from OrderItems
group by order_num
having count(*) >= 3
order by items, order_num;

-- 10.7挑战题
-- 1.
describe OrderItems;
select order_num, count(*) as order_lines
from OrderItems
group by order_num
order by order_lines, order_num;

-- 2.
describe Products;
select prod_id, min(prod_price) as cheapest_item
from Products
group by prod_id
order by cheapest_item;

-- 3.
describe OrderItems;
select * 
from OrderItems;

select order_num, sum(quantity) as total_quaity
from OrderItems
group by order_num
having sum(quantity) >= 100
order by order_num;

-- 4.
select order_num, sum(item_price * quantity) as consume
from OrderItems
group by order_num
having sum(item_price * quantity) >= 1000
order by order_num;

-- 11.2子查询过滤。要列出订购物品RGAN01的所有顾客 
-- 1.查RGAN01的订单id
select order_num
from OrderItems
where prod_id = 'RGAN01';
-- 返回order_num(20007, 20008)两个订单号
-- 2.根据1.的订单号检索顾客id
select cust_id
from Orders
where order_num in(20007, 20008);
-- 返回顾客id(1000000004, 1000000005)
-- 3.根据顾客id检索顾客信息
select cust_name, cust_contact
from Customers
where cust_id in (1000000004, 1000000005);

-- 4.把1结合为2.的子查询
select cust_id
from Orders
where order_num in
				(select order_num
				from OrderItems
				where prod_id = 'RGAN01'
				);
-- 5.把4结合为3的子查询
select cust_name, cust_contact
from Customers
where cust_id in 
				(select cust_id
				from Orders
				where order_num in
									(select order_num
									from OrderItems
									where prod_id = 'RGAN01'
				));

-- 11.3 作为计算字段使用子查询
-- 显示Customers表中每个顾客的订单总数。
-- 1.计数雏形, 假设cust_id = 1000000001;
select count(*)
from Orders
where cust_id = 1000000001;
-- 2.嵌入在Customers表查询
select 	cust_name, 
		cust_state,
		(	select count(*)
			from Orders
			where Orders.cust_id = Customers.cust_id
		)   as orders
from Customers
order by cust_name;

-- 11.5挑战题
describe OrderItems;
-- 1.
select order_num
from OrderItems
where item_price >= 10;

select cust_id
from Orders
where order_num in(
					select order_num
					from OrderItems
					where item_price >= 10
				   )
order by cust_id;

-- 2.
select order_num
from OrderItems
where prod_id = 'BR01';

select cust_id, order_date
from Orders
where order_num in (
					select order_num
					from OrderItems
					where prod_id = 'BR01'
                    )
order by order_date;

-- 3.
select order_num
from OrderItems
where prod_id = 'BR01';

select cust_id
from Orders
where order_num in (
					select order_num
					from OrderItems
					where prod_id = 'BR01'
					);

select cust_id, cust_email
from Customers
where cust_id in (
					select cust_id
					from Orders
					where order_num in (
										select order_num
										from OrderItems
										where prod_id = 'BR01'
										)
				 );
                 
-- 4.
describe Orders;
describe OrderItems;

select cust_id,
       (select sum(quantity * item_price)
        from OrderItems
        where Orders.order_num = OrderItems.order_num
       ) as total_ordered
from Orders
order by total_ordered desc; 

-- 5.
-- 1.
select prod_id, sum(quantity) 
from OrderItems
group by prod_id;

select prod_name,
	   (
			select sum(quantity)
			from OrderItems
            where Products.prod_id = OrderItems.prod_id
       ) as quant_sold
from Products
order by quant_sold; 

-- 12.2创建联结
-- 指定要联结的所有表以及关联它们的方式即可
select vend_name, prod_name, prod_price
from Vendors, Products
where Vendors.vend_id = Products.vend_id;

-- 12.2.2内联结
-- 使用语法来明确指定联结类型
select vend_name, prod_name, prod_price
from Vendors
inner join Products on Vendors.vend_id = Products.vend_id;

-- 12.2.3联结多个表
-- 显示订单20007中的物品，物品信息包括物品名，生产商名，物品价格，物品数量
select prod_name, vend_name, prod_price, quantity
from OrderItems, Products, Vendors
where 
		Products.vend_id = Vendors.vend_id
	and	OrderItems.prod_id = Products.prod_id
    and order_num = 20007;
    
-- 11课的返回产品RGAN01的等值联结的语法
select cust_name, cust_contact
from Customers, Orders, OrderItems
where Customers.cust_id = Orders.cust_id
	 and OrderItems.order_num = Orders.order_num
     and OrderItems.prod_id = 'RGAN01';

-- 12.4挑战题
-- 1.
select cust_name, order_num
from Customers, Orders
where Orders.cust_id = Customers.cust_id
order by cust_name, order_num;

select cust_name, order_num
from Customers
inner join Orders 
on Orders.cust_id = Customers.cust_id
order by cust_name, order_num;

-- 2.
select cust_name, Orders.order_num, sum(item_price * quantity) as OrderTotal
from Customers, Orders, OrderItems
where 
		Orders.cust_id = Customers.cust_id
	and Orders.order_num = OrderItems.order_num
group by cust_name, Orders.order_num;

-- 3.
select cust_id, order_date
from OrderItems, Orders
where 
		OrderItems.order_num = Orders.order_num
	and	prod_id = 'BR01'
order by order_date;

select cust_id, order_date
from OrderItems
inner join Orders
on 		OrderItems.order_num = Orders.order_num
	and	prod_id = 'BR01'
order by order_date;

-- 4.
describe Orders;
describe OrderItems;
select cust_email
from OrderItems, Orders, Customers
where 
		OrderItems.order_num = Orders.order_num
    and Orders.cust_id = Customers.cust_id   
    and prod_id = 'BR01';

select cust_email
from OrderItems 
inner join Orders
on OrderItems.order_num = Orders.order_num 
inner join  Customers	
on 	Orders.cust_id = Customers.cust_id
where prod_id = 'BR01';
-- inner join指定联结方式，on指定联结条件, 依然要用where来过滤。

-- 5.
select cust_name, sum(item_price * quantity) as total_price
from OrderItems
inner join Orders
on OrderItems.order_num = Orders.order_num
inner join Customers
on Orders.cust_id = Customers.cust_id
group by cust_name
having sum(item_price * quantity >= 1000)
order by cust_name;

select cust_name, sum(item_price * quantity)
from OrderItems, Orders, Customers
where
			OrderItems.order_num = Orders.order_num
		and Orders.cust_id = Customers.cust_id
group by cust_name
having sum(item_price * quantity >= 1000)
order by cust_name;

-- 13.1使用表别名
-- rtrim()函数去掉字符串右边的空格。ltrim()去掉字符串左边的空格。
-- 下面是给列起别名的例子
select rtrim(vend_name) + '(' + rtrim(vend_country) + ')' as vend_title
from Vendors
order by vend_name;

-- 表别名例子
select cust_name, cust_contact
from Customers as C, Orders as O, OrderItems as OI
where 	C.cust_id = O.cust_id
	and O.order_num = OI.order_num
    and OI.prod_id = 'RGAN01';

-- 13.2.1自联结
select c1.cust_id, c1.cust_name, c1.cust_contact
from Customers as c1, Customers as c2
where 
	    c1.cust_name = c2.cust_name
    and c2.cust_contact = 'Jim Jones';

-- 13.2.2自然联结
select C.*, O.order_num, O.order_date, OI.prod_id, OI.quantity, OI.item_price
from Customers as C, Orders as O, OrderItems as OI
where 
		O.cust_id = C.cust_id
    and OI.order_num = O.order_num
	and prod_id = 'RGAN01';

-- 13.2.3外联结
-- 检索包括没有订单(Orders表)顾客在内的所有顾客(Customers表)
select C.cust_id, O.order_num
from Customers as C
left outer join Orders as O
on C.cust_id = O.cust_id;

-- 13.3使用带聚集函数的联结
-- 检索所有顾客及每个顾客所下的订单数
select C.cust_id, count(O.order_num)
from Customers as C
inner join Orders as O
on C.cust_id = O.cust_id
group by C.cust_id;

-- 左外联结，检索出订单为0的顾客
select C.cust_id, count(O.order_num)
from Customers as C
left outer join Orders as O
on C.cust_id = O.cust_id
group by C.cust_id;

-- 13.6挑战题
-- 1.
select C.cust_name, O.order_num
from Customers as C
inner join Orders as O
on C.cust_id = O.cust_id
order by C.cust_name;


-- 2.
select C.cust_name, O.order_num
from Customers as C
left outer join Orders as O
on C.cust_id = O.cust_id
order by C.cust_name;

-- 3.
select P.prod_name, OI.order_num
from Products as P
left outer join OrderItems as OI
on P.prod_id = OI.prod_id
order by P.prod_name;

-- 4.
select P.prod_name, count(OI.order_num)
from Products as P
left outer join OrderItems as OI
on OI.prod_id = P.prod_id
group by P.prod_name 
order by P.prod_name;

-- 5.
describe Products;
describe Vendors;
-- select V.vend_id, count(P.vend_id)
select V.vend_id, count(P.prod_id)
from Vendors as V
left outer join Products as P
on V.vend_id = P.vend_id
group by V.vend_id
order by V.vend_id;

-- 14.2.1使用union
-- 假如需要Illinois、Indiana和Michigan等美国几个州的所有顾
-- 客的报表，还想包括不管位于哪个州的所有的FUn4All。
-- 单条语句
select cust_name, cust_contact, cust_email
from Customers
where cust_state in ('IL','IN','MI');

select cust_name, cust_contact, cust_email
from Customers
where cust_name = 'Fun4All';

-- union组合
select cust_name, cust_contact, cust_email
from Customers
where cust_state in ('IL','IN','MI')
union
select cust_name, cust_contact, cust_email
from Customers
where cust_name = 'Fun4All';

-- 14.2.3包含或取消重复行
-- 返回所有行（重复行）
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_state IN ('IL','IN','MI')
UNION ALL
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_name = 'Fun4All';

-- 14.2.4 对组合查询结果排序
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_state IN ('IL','IN','MI')
UNION
SELECT cust_name, cust_contact, cust_email
FROM Customers
WHERE cust_name = 'Fun4All'
ORDER BY cust_name, cust_contact;

-- 14.4挑战题
-- 1.
select prod_id, quantity
from OrderItems
where prod_id like 'BNBG%'
union
select prod_id, quantity
from OrderItems
where quantity = 100
order by prod_id;

-- 2.
select OI1.prod_id, OI1.quantity
from OrderItems as OI1, OrderItems as OI2
where   OI1.prod_id like 'BNBG%'
	and OI2.quantity >= 100
order by OI1.prod_id;

select prod_id, quantity
from OrderItems
where prod_id like 'BNBG%' or quantity = 100
order by prod_id;

-- 3.
describe Orders; describe Products; describe OrderItems; describe Customers;
select prod_name, cust_name
from Products,  Customers, OrderItems, Orders
where   OrderItems.order_num = Orders.order_num
	and Orders.cust_id = Customers.cust_id
    and Products.prod_id = OrderItems.prod_id
order by prod_name;

select prod_name
from Products
union
select cust_name
from Customers
order by prod_name;

select prod_name
from Products
order by prod_name;

select cust_name
from Customers
order by cust_name;

-- 15.1.1插入完整的行
describe Customers;
-- 这是不安全的插入行方式，应当给出列名
insert into Customers
values (10000006,
		'toy land',
        '123 Any Street',
        'New York',
        'NY',
        '11111',
        'USA',
        null,
        null);

-- 安全的插入行方式，给定列名
insert into Customers( cust_id,
					   cust_name,
					   cust_address,
                       cust_city,
                       cust_state,
                       cust_zip,
                       cust_country,
                       cust_contact,
                       cust_email)
values(10000006,
		'toy land',
        '123 Any Street',
        'New York',
        'NY',
        '11111',
        'USA',
        null,
        null);

-- 给出列名，不按表中列名顺序插入值
INSERT INTO Customers(  cust_id,
						cust_contact,
						cust_emai1,
						cust_name,
						cust_address,
						cust_city,
						cust_state,
						cust_zip)
VALUES( 1000000006,
		NULL,
		NULL,
		'Toy Land1',
		'123 Any Street',
		'New York',
        'NY',
		'lllll1');

-- 15.1.2 插入部分行
-- cust_contact, cust_email没有在insert中给出
INSERT INTO Customers(  cust_id,
						cust_name,
						cust_address,
						cust_city,
                        cust_state,
						cust_zip,
						cust_country)
VALUES( 1000000006,
		'Toy Land1',
		'123 Any Street',
		'New York',
		'NY',
		'lllll1',
		'USA');

-- 15.1.3插入检索的数据
-- 把另一表中的顾客列合并到Customers表
INSERT INTO Customers(	cust_id,
						cust_contact,
						cust_email,
						cust_name,
						cust_address,
						cust_city,
						cust_state,
						cust_zip,
						cust_country)
SELECT  cust_id,
		cust_contact,
		cust_email,
        cust_name,
		cust_.address
		cust_city,
		cust_.state,
		cust_.zip,
		cust_.country
from	CustNew;

-- 15.2 从一个表复制到另一个表
create table Custcpy as select * from Customers;
describe Custcpy;
select * from Custcpy;

-- 15.4 挑战题
-- 1.
describe Customers;
select * from Customers;
insert into Customers (cust_id,
						cust_name,
                        cust_address,
                        cust_city,
                        cust_state,
                        cust_zip,
                        cust_country,
                        cust_contact,
                        cust_email
                        )
values('10007',
		'zsy',
        'new banboo 17',
        'LinAn',
        'HZ',
        '66666',
        'CN',
        'small_rain',
        NULL
		);

-- 2.
create table Ordescpy as select * from Orders; 
create table OIcpy as select * from OrderItems;
show tables;

-- 16.1更新数据
update Customers
set cust_email = 'kim@thetoystore.com'
where cust_id = 1000000005;

-- 更新多个列
update Customers
set cust_contact = 'Sam Roberts',
	cust_email = 'sam@toyland.com'
where cust_id = 1000000006;

-- 要删除某个列的值，可设置它为NULL
update Customers
set cust_email = null
where cust_id = 1000000005;

-- 16.2删除数据
-- 删除一行
delete from Customers
where cust_id = 1000000006;

-- 16.5挑战题
-- 1.
update Vendors, Customers
set vend_state = upper(vend_state), 
	cust_state = upper(cust_state);
select vend_state
from Vendors;
select cust_state
from Customers;

-- 2.
delete from Customers
where cust_name = 'small_rain';

-- 17.1.1表创建基础
-- 创建产品表
create table Products1
(
	prod_id		char(10)	not null,
    vend_id		char(10)	not null,
    prod_name	char(10)	not null,
    prod_price	char(10)	not null,
    prod_desc	char(10)	null
);

-- 17.1.2 使用null值
-- 不指定not null默认是null
create table Vendors
(
	vend_id			char(10)	not null,
    vend_name		char(50)	not null,
    vend_address	char(50)	,
    vend_city		char(50)	,
    vend_state		char(5)		,
    vend_zip		char(10)	,
    vend_country	char(50)	
);

-- 17.1.3指定默认值
create table OrderItmes1 
(
	order_num 		integer		not null,
    order_itme 		integer		not null,
    prod_id 		char(10)	not null,
    quantity 		integer		not null 	default 1,
	item_price      decimal(8, 2)
);
describe OrderItmes1;

-- 17.2
-- 给Vendors表增加一个名为vend_phone的列
alter table Vendors
add vend_phone char(20);

-- 删除vend_phone列
alter table Vendors
drop vend_phone;

-- 17.3删除表
-- 删除15课创建的custcpy表
drop table Custcpy;

-- 17.6挑战题
-- 1.
alter table Vendors
add vend_web char(100);
describe Vendors;

-- 2.
-- 略

-- 18.2创建视图
-- 创建名为ProductCustomers视图，联结3个表返回已订购任意产品的所有顾客列表
create view ProductCustomers as
select cust_name, cust_contact, prod_id
from Customers, OrderItems, Orders
where OrderItems.order_num = Orders.order_num
and Customers.cust_id = Orders.cust_id;

-- 执行下述查询，将列出订购任意产品的顾客
select * 
from ProductCustomers;

-- 检索订购了产品RGAN01的顾客，可直接从视图ProductCustoemrs中查询
select cust_name, cust_contact
from ProductCustomers
where prod_id = 'RGAN01';

-- 18.2.2 视图重新格式化检索出的数据
-- 两种语法好像都不太支持，检索无结果
create view VendorLocations as
select rtrim(vend_name) + '(' + rtrim(vend_country) + ')' as vend_title
from Vendors
order by vend_name;

select * from VendorLocations;

select rtrim(vend_name) || '(' || rtrim(vend_country) || ')' as vend_title
from Vendors
order by vend_name;

select * from Vendors;

-- 18.4挑战题
-- 1.
create view CustomerswithOrders as
select Customers.*
from Customers, Orders
where Customers.cust_id = Orders.cust_id;

create view CustomerswithOrders as
select Customers.*
from Customers
join Orders
on Customers.cust_id = Orders.cust_id;

select * 
from CustomerswithOrders;

-- 21.2.1创建游标
-- declare CustCursor CURSOR
-- for 
-- select * from Customers
-- where cust_email is null;

-- 22.1.1
-- 创建表时定义主键
CREATE TABLE Vendors1
(
	vend_id CHAR(10) NOT NULL PRIMARY key, 
	vend_name CHAR(50) NOT NULL,
	vend_address CHAR(50) NULL,
	vend_city CHAR(50) NULL,
	vend_state CHAR(5) NULL,
	vend_zip CHAR(10) NULL,
	vencLcountry CHAR(50) NULL
);
-- 为列添加主键
alter table Vendors1
add constraint primary key (vend_id);

-- 22.1.2
-- 建表时定义外键
create table Orders1
(
	order_num integer not null primary key,
    order_date datetime not null,
    cust_id char(10) not null references Customers(cust_id)
);
describe Orders1;
-- 单独为一列增加外键
alter table Orders1
add constraint
foreign key (cust_id) references Customers(cust_id);

-- 22.1.4 检查约束
-- 对OrderItems1的quantity加检查约束，保证物品数量大于0
create table OrderItems1
(
	order_num 	integer 		not null,
    order_item 	integer 		not null,
    quantity 	integer 		not null check(quantity > 0),
	item_price 	decimal(3,2) 	not null,
    prod_id 	char(10)		not null 
);

-- 假设有gender列只能包含M或F, 给gender添加检查约束
-- add constraint check (gender like '[MF]');

-- 22.3
-- 创建一个触发器，它对所有insert和update操作，将Customers表中的cust_state列转换为大写。
create trigger customer_state
after insert  
on  Customers
for each row
update Customers 
set cust_state = Upper(cust_state)
where Customers.cust_id = inserted.cust_id;

-- 
