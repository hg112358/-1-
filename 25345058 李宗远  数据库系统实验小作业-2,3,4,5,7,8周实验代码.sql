//2,3,4,5,7,8周实验代码
//tpch
create database if not EXISTS tpch character set utf8mb4;
use tpch;
create table region(
    regionkey int primary key,
    name char(25),
    comment varchar(152)
);
create table nation(
    nationkey int primary key,
    name char(25),
    comment varchar(152),
    regionkey int,
    foreign key (regionkey)references region(regionkey)
 );
 create table supplier(
    suppkey int primary key,
    name char(25),
    address varchar(40),
    nationkey int,
    phone char(15),
    acctbal decimal(10,2),
    comment varchar(101),
    foreign key (nationkey) references nation(nationkey)
);
create table part(
    partkey int primary key,
    name varchar(55),
    mfgr char(25),
    brand char(10),
    type varchar(25),
    size int,
    container char(10),
    retailprice decimal(10,2),
    comment varchar(23)
);
CREATE TABLE PartSupp (
    partkey     INT,                
    suppkey     INT,               
    availqty    INT,                
    supplycost  DECIMAL(10, 2),     
    comment     VARCHAR(199),       
    PRIMARY KEY (partkey, suppkey),
    FOREIGN KEY (partkey) REFERENCES Part(partkey),
    FOREIGN KEY (suppkey) REFERENCES Supplier(suppkey)
);
CREATE TABLE Customer (
    custkey     INT PRIMARY KEY,    
    name        VARCHAR(25),       
    address     VARCHAR(40),        
    nationkey   INT,               
    phone       CHAR(15),           
    acctbal     DECIMAL(10, 2), 
    mktsegment  CHAR(10),   
    comment     VARCHAR(117),      
    FOREIGN KEY (nationkey) REFERENCES Nation(nationkey)
);
CREATE TABLE Orders(
    orderkey    INT PRIMARY KEY,     
    custkey     INT,                
    orderstatus CHAR(1),            
    totalprice  DECIMAL(10, 2),     
    orderdate   DATE,               
    orderpriority CHAR(15),         
    clerk       CHAR(15),           
    shippriority INT,              
    comment     VARCHAR(79),        
    FOREIGN KEY (custkey) REFERENCES Customer(custkey)
);
CREATE TABLE Lineitem (
    orderkey    INT,              
    partkey     INT,               
    suppkey     INT,                
    linenumber  INT,                
    quantity    DECIMAL(10, 2),     
    extendedprice DECIMAL(10, 2),   
    discount    DECIMAL(10, 2),    
    tax         DECIMAL(10, 2),    
    returnflag  CHAR(1),           
    linestatus  CHAR(1),            
    shipdate    DATE,              
    commitdate  DATE,               
    receiptdate DATE,               
    shipinstruct CHAR(25),          
    shipmode    CHAR(10),          
    comment     VARCHAR(44),        
    PRIMARY KEY (orderkey, linenumber),
    FOREIGN KEY (orderkey) REFERENCES Orders(orderkey),
    FOREIGN KEY (partkey, suppkey) REFERENCES PartSupp(partkey, suppkey)
);
INSERT INTO Region (regionkey, name, comment) VALUES
(0, 'AFRICA', 'Africa region'),
(1, 'AMERICA', 'America region'),
(2, 'ASIA', 'Asia region'),
(3, 'EUROPE', 'Europe region'),
(4, 'MIDDLE EAST', 'Middle East region');
INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES
(1, 'ALGERIA', 0, 'Located in Africa'),
(2, 'BRAZIL', 1, 'Located in America'),
(3, 'CHINA', 2, 'Located in Asia'),
(4, 'JAPAN', 2, 'Located in Asia'),
(5, 'GERMANY', 3, 'Located in Europe');
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES
(101, '金仓集团', '北京市海淀区', 3, '138-0011-0011', 50000.00, '知名国产数据库厂商'),
(102, '华为', '深圳市龙岗区', 3, '139-0012-0012', 80000.00, '通信与IT设备供应商'),
(103, 'SONY', '东京都港区', 4, '135-0013-0013', 65000.00, '电子产品制造商');
INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment) VALUES
(201, '苏举库', '上海市浦东新区', 3, '186-1111-2222', 12000.00, 'BUILDING', '重要客户'),
(202, '张三', '广州市天河区', 3, '186-3333-4444', 8500.00, 'AUTOMOBILE', '普通客户'),
(203, 'John Smith', 'New York', 2, '188-5555-6666', 25000.00, 'HOUSEHOLD', 'Overseas customer');
INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice, comment) VALUES
(1, '螺丝钉A', 'MFGR#1', 'BRAND#11', 'SMALL', 1, 'SM BOX', 0.50, 'Standard screw'),
(2, '芯片B', 'MFGR#2', 'BRAND#22', 'MEDIUM', 5, 'MD PKG', 150.00, 'High-performance chip'),
(3, '外壳C', 'MFGR#1', 'BRAND#11', 'LARGE', 50, 'LG CASE', 80.00, 'Plastic case');
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment) VALUES
(1, 101, 10000, 0.20, '金仓集团供应螺丝钉A'),
(2, 101, 500, 180.50, '金仓集团供应芯片B'), 
(3, 102, 2000, 60.00, '华为供应外壳C'),
(1, 103, 5000, 0.25, 'SONY供应螺丝钉A');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment) VALUES
(1001, 201, 'F', 1680.50, CURDATE() - INTERVAL 3 DAY, '1-URGENT', 'Clerk#01', 0, '苏举库的订单1'),
(1002, 202, 'O', 800.00, CURDATE() - INTERVAL 10 DAY, '3-MEDIUM', 'Clerk#02', 1, '张三的订单'),
(1003, 201, 'F', 500.00, CURDATE() - INTERVAL 20 DAY, '5-LOW', 'Clerk#01', 1, '苏举库的订单2');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity,
extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate,
receiptdate, shipinstruct, shipmode, comment) VALUES
(1001, 2, 101, 1, 10, 1500.00, 0.05, 0.08, 'N', 'F', CURDATE(), CURDATE(),
CURDATE(), 'TAKE BACK RETURN', 'AIR', '明细1'),
(1001, 1, 101, 2, 500, 250.00, 0.05, 0.08, 'N', 'F', CURDATE(), CURDATE(),
CURDATE(), 'TAKE BACK RETURN', 'AIR', '明细2'),
(1002, 3, 102, 1, 10, 800.00, 0.0, 0.08, 'A', 'F', CURDATE(), CURDATE(),
CURDATE(), 'DELIVER IN PERSON', 'TRUCK', '明细3'),
(1003, 1, 103, 1, 1000, 250.00, 0.0, 0.0, 'R', 'F', CURDATE(), CURDATE(),
CURDATE(), 'NONE', 'MAIL', '明细4');
USE TPCH;
INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)
VALUES
(204, '李四', '北京市朝阳区', 3, '138-5555-6666', 20000.00, 'FURNITURE', '新客户');
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES
(104, '海大', '大连市甘井子区', 3, '133-7777-8888', 95000.00, '船舶设备供应商');
INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice, comment)
VALUES
(4, '船舶模拟驾驶舱', '海大', 'BRAND#33', 'LARGE', 200, 'LG CRATE', 50000.00, '高端模拟设备');
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment)
VALUES
(4, 104, 10, 42000.00, '海大供应船舶模拟驾驶舱');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)
VALUES
(1004, 201, 'F', 51000.00, CURDATE() - INTERVAL 1 DAY, '1-URGENT', 'Clerk#03', 0, '苏举库的大额订单');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment)
VALUES
(1004, 4, 104, 1, 1, 50000.00, 0, 0.08, 'N', 'F', CURDATE(), CURDATE(), CURDATE(), 'FRAGILE', 'TRUCK', '驾驶舱明细');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)
VALUES
(1005, 202, 'O', 200.00, CURDATE() - INTERVAL 5 DAY, '3-MEDIUM', 'Clerk#02', 1, '张三的新订单');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment)
VALUES
(1005, 1, 101, 1, 1, 50.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(), 'NONE', 'MAIL', '螺丝钉A'),
(1005, 2, 101, 2, 1, 150.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(), 'NONE', 'MAIL', '芯片B');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)
VALUES
(1006, 204, 'O', 350.00, CURDATE() - INTERVAL 2 DAY, '2-HIGH', 'Clerk#03', 0, '李四的订单');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment)
VALUES
(1006, 1, 101, 1, 1, 50.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(), 'NONE', 'AIR', '螺丝钉A'),
(1006, 2, 101, 2, 1, 150.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(), 'NONE', 'AIR', '芯片B'),
(1006, 3, 102, 3, 2, 160.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(), 'NONE', 'AIR', '外壳C');
select name,address,phone from supplier;
select*from Orders where orderdate>curdate()-interval 7 day and totalprice>1000;
select custkey,sum(totalprice)from orders group by custkey;
select c.custkey,c.name from customer c,orders o where c.custkey=o.custkey group by c.custkey,c.name having avg(o.totalprice)>1000;
select f.suppkey,f.name,f.address,f.nationkey from supplier f,supplier s where f.nationkey=s.nationkey and s.name='金仓集团';
select name,retailprice from part;
select name,phone from Customer where acctbal<10000;
select*from Orders order by orderdate desc; 
select a.name,count(*)from supplier c,nation a where c.nationkey=a.nationkey group by a.name;
select a.name from nation a,region c where a.regionkey=c.regionkey and c.name='ASIA';
select a.name,a.brand from part a,partSupp b,supplier c where b.suppkey=c.suppkey and b.partkey=a.partkey and c.name='华为';
select a.custkey, a.name, a.address, a.nationkey, a.phone, a.acctbal, a.mktsegment, a.comment from customer a left join orders b on a.custkey=b.custkey where b.custkey is NULL;
select custkey,name from customer where custkey in(
    select o.custkey from orders o ,lineitem l,partsupp ps,part p where o.orderkey=l.orderkey and l.orderkey=ps.partkey and l.suppkey=ps.suppkey and ps.partkey=p.partkey and p.mfgr='海大'and p.name='船舶模拟驾驶舱');
select custkey,name from customer c where not exists(
    select * from orders o ,lineitem l,partsupp ps,part p where c.custkey=o.custkey and o.orderkey=l.orderkey and l.orderkey=ps.partkey and l.suppkey=ps.suppkey and ps.partkey=p.partkey and p.mfgr='海大'and p.name='船舶模拟驾驶舱');
select c.name from customer c where not exists(select 1 from orders v,lineitem x where v.orderkey=x.orderkey and v.custkey=(select custkey from customer where name='张三')and not exists(select * from orders u,lineitem z where u.orderkey=z.orderkey and u.custkey=c.custkey and z.partkey=x.partkey));
select c.* from customer c,(select custkey from orders  group by custkey having avg(totalprice) >10000)as b,nation d where c.nationkey=d.nationkey and c.custkey=b.custkey and d.name='china';
select p.* from part p,(select l.partkey from (select a.partkey from lineitem a,orders b,customer c where c.name='张三'and c.custkey=b.custkey and b.orderkey=a.orderkey)as l  inner join (select a2.partkey from lineitem a2,orders b2,customer c2 where c2.name='李四'and c2.custkey=b2.custkey and b2.orderkey=a2.orderkey)as s on s.partkey=l.partkey)as m where p.partkey=m.partkey;
select p.* from part p where p.partkey in ((select a.partkey from lineitem a,orders b,customer c where c.name='张三'and c.custkey=b.custkey and b.orderkey =  a.orderkey) union
(select a2.partkey from lineitem a2,orders b2,customer c2 where c2.name='李四'and c2.custkey=b2.custkey and b2.orderkey=a2.orderkey)); 
select p.* from part p ,customer r5,orders z1,lineitem v5 where p.partkey not in ((select a.partkey from lineitem a,orders b,customer c where c.name='张三'and c.custkey=b.custkey and b.orderkey=a.orderkey) union (select a2.partkey from lineitem a2,orders b2,customer c2 where c2.name='李四'and c2.custkey=b2.custkey and b2.orderkey=a2.orderkey))and r5.custkey=z1.custkey and z1.orderkey=v5.orderkey and v5.partkey=p.partkey and r5.name='张三';
select p.* from part p where p.partkey in(select d.partkey from region a,nation b,supplier c ,partsupp d where a.name='ASIA' and  a.regionkey=b.regionkey and b.nationkey=c.nationkey and c.suppkey=d.suppkey);
select c.* from customer c where exists(select 1 from orders d where d.custkey=c.custkey);
select c.name from customer c,(select d.custkey,count(d.orderkey)as ordernum from orders d group by d.custkey )as z where z.ordernum>1 and z.custkey=c.custkey;
select p.* from part p where p.retailprice>any(select b.supplycost from supplier a, partsupp b where a.name='sony' and a.suppkey=b.suppkey);
select a.name,count(c.name) from region a left join nation b on a.regionkey=b.regionkey left join customer c on c.nationkey=b.nationkey group by a.name;
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES (105, '大疆创新', '深圳市南山区', 3, '136-9999-8888', 98000.00, '无人机制造商');
create table chinesecustomer like customer;
insert into chinesecustomer select c.* from customer c,nation n where c.nationkey=n.nationkey and n.name='CHINA';
update partsupp set supplycost=supplycost * 1.1 where suppkey=(select suppkey from supplier where name='金仓集团');
delete from lineitem where orderkey in (select orderkey from orders where custkey=202);
delete from orders where custkey= 202;
insert into nation values (nationkey,name,comment,regionkey)values (1,'df','k',3);
update partsupp set availqty=availqty-50 where suppkey in(select suppkey from supplier where name='华为');
create view v_part_supplier as select p.name as part_name,p.retailprice,s.name as supplier_name,ps.supplycost from part p,supplier s,partsupp ps where p.partkey=ps.partkey and s.suppkey=ps.suppkey;
select * from v_part_supplier;
create view v_customer_stats as select c.custkey,c.name,count(d.orderkey)as v_order,ifnull(avg(d.totalprice),0) as v_avg_price from customer c left join orders d on c.custkey=d.custkey group by c.custkey;
select * from v_customer_stats; 
create view v_asia as select c.* from customer c,nation b,region a where a.name='ASIA' and a.regionkey=b.regionkey and b.nationkey=c.nationkey;
select * from v_asia;
select * from v_part_supplier where retailprice>supplycost;
drop view v_asia;
create index id_phone on customer (phone);
create index id_mfgr_brand on part(mfgr,brand);
create unique index id_name on part(name); 
insert into part(partkey,name) values (8,'螺丝钉A');
drop index id_phone on customer;
CREATE USER 'david'@'localhost' IDENTIFIED BY '112358';
CREATE USER 'tom'@'localhost' IDENTIFIED BY '112358';
CREATE USER 'kathy'@'localhost' IDENTIFIED BY '112358';
GRANT CREATE USER, ROLE_ADMIN ON *.* TO 'david'@'localhost' WITH GRANT OPTION;
GRANT CREATE USER, ROLE_ADMIN ON *.* TO 'tom'@'localhost' WITH GRANT OPTION;
GRANT CREATE USER, ROLE_ADMIN ON *.* TO 'kathy'@'localhost' WITH GRANT OPTION;
CREATE USER 'jeffery'@'localhost' IDENTIFIED BY '112358';
CREATE USER 'jane'@'localhost' IDENTIFIED BY '112358';
CREATE USER 'mike'@'localhost' IDENTIFIED BY '112358';
GRANT USAGE ON *.* TO 'david'@'localhost', 'tom'@'localhost', 'kathy'@'localhost', 'jeffery'@'localhost', 'jane'@'localhost', 'mike'@'localhost';
GRANT ALL PRIVILEGES ON `tpch`.* TO 'david'@'localhost', 'tom'@'localhost', 'kathy'@'localhost';
FLUSH PRIVILEGES;
CREATE ROLE 'purchase_employee', 'purchase_manager',
'sale_employee', 'sale_manager',
'customer_employee', 'customer_manager';
GRANT SELECT, INSERT ON tpch.Part TO 'purchase_employee';
GRANT SELECT, INSERT ON tpch.Supplier TO 'purchase_employee';
GRANT SELECT, INSERT ON tpch.PartSupp TO 'purchase_employee';
GRANT ALL ON tpch.Part TO 'purchase_manager';
GRANT ALL ON tpch.Supplier TO 'purchase_manager';
GRANT ALL ON tpch.PartSupp TO 'purchase_manager';
GRANT SELECT ON tpch.Orders TO 'purchase_manager';
GRANT SELECT ON tpch.Lineitem TO 'purchase_manager';
GRANT SELECT ON tpch.Customer TO 'purchase_manager';
GRANT SELECT, INSERT ON tpch.Orders TO 'sale_employee';
GRANT SELECT, INSERT ON tpch.Lineitem TO 'sale_employee';
GRANT ALL ON tpch.Orders TO 'sale_manager';
GRANT ALL ON tpch.Lineitem TO 'sale_manager';
GRANT SELECT ON tpch.Part TO 'sale_manager';
GRANT SELECT ON tpch.Customer TO 'sale_manager';
GRANT SELECT, INSERT ON tpch.Customer TO 'customer_employee';
GRANT SELECT, INSERT ON tpch.Nation TO 'customer_employee';
GRANT SELECT, INSERT ON tpch.Region TO 'customer_employee';
GRANT ALL ON tpch.Customer TO 'customer_manager';
GRANT ALL ON tpch.Nation TO 'customer_manager';
GRANT ALL ON tpch.Region TO 'customer_manager';
GRANT SELECT ON tpch.Orders TO 'customer_manager';
GRANT 'purchase_manager' TO 'david'@'localhost' WITH ADMIN OPTION;
GRANT 'sale_manager' TO 'tom'@'localhost' WITH ADMIN OPTION;
GRANT 'customer_manager' TO 'kathy'@'localhost' WITH ADMIN OPTION;
GRANT 'purchase_employee' TO 'jeffery'@'localhost';
GRANT 'sale_employee' TO 'jane'@'localhost';
GRANT 'customer_employee' TO 'mike'@'localhost';
SET DEFAULT ROLE ALL TO
'david'@'localhost', 'tom'@'localhost', 'kathy'@'localhost',
'jeffery'@'localhost', 'jane'@'localhost', 'mike'@'localhost';
FLUSH PRIVILEGES;
REVOKE 'customer_employee' FROM 'mike'@'localhost';
FLUSH PRIVILEGES;
create role 'auditor';
grant select on tpch.* to 'auditor';
create user 'audit_user'@'localhost'identified by '112358';
grant 'auditor' to 'audit_user'@'localhost'; 
//tpch_test
CREATE DATABASE TPCH_Test CHARACTER SET utf8mb4;
USE TPCH_Test;
CREATE TABLE Supplier (
    suppkey INTEGER,
    name CHAR(25),
    address VARCHAR(40),
    nationkey INTEGER,
    phone CHAR(15),
    acctbal REAL,
    comment VARCHAR(101),
    CONSTRAINT PK_supplier PRIMARY KEY (suppkey)
);
CREATE TABLE PartSupp (
    partkey INTEGER,
    suppkey INTEGER,
    availqty INTEGER,
    supplycost REAL,
    comment VARCHAR(199),
    PRIMARY KEY (partkey, suppkey)
);
CREATE TABLE nation (
    nationkey INTEGER PRIMARY KEY,
    name CHAR(25) UNIQUE,
    regionkey INTEGER,
    comment VARCHAR(152)
);
ALTER TABLE nation DROP PRIMARY KEY;
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES (11, 'test1', 'test1', 101, '12345678', 0.0, 'test1');
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES (11, 'test2', 'test2', 102, '23456789', 0.0, 'test2');

