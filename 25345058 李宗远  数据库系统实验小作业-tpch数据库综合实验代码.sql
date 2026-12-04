//tpch数据库综合实验代码
create database if not EXISTS tpich character set utf8mb4;
use tpich;
create table region(
    regionkey int,
    name char(25),
    comment varchar(152),
    constraint pk_region primary key(regionkey)
);
create table nation(
    nationkey int,
    name char(25),
    comment varchar(152),
    regionkey int,
    constraint pk_nation primary key(nationkey),
    constraint fk_nation_region foreign key (regionkey)references region(regionkey)on delete cascade
 );
 create table supplier(
    suppkey int,
    name char(25),
    address varchar(40),
    nationkey int,
    phone char(15),
    acctbal decimal(10,2),
    comment varchar(101),
    constraint pk_supplier primary key(suppkey),
    constraint fk_supplier_nation foreign key (nationkey) references nation(nationkey)
);
create table part(
    partkey int,
    name varchar(55),
    mfgr char(25),
    brand char(10),
    type varchar(25),
    size int,
    container char(10),
    retailprice decimal(10,2),
    comment varchar(23),
    constraint pk_part primary key(partkey),
    constraint ck_part_price check (retailprice>0)
);
CREATE TABLE PartSupp (
    partkey     INT,                
    suppkey     INT,               
    availqty    INT,                
    supplycost  DECIMAL(10, 2),     
    comment     VARCHAR(199),       
    constraint pk_partsupp PRIMARY KEY (partkey, suppkey),
    constraint fk_partsupp_part FOREIGN KEY (partkey) REFERENCES Part(partkey),
    constraint fk_partsupp_supplier FOREIGN KEY (suppkey) REFERENCES Supplier(suppkey),
    constraint ck_partsupp_availqty check(availqty>=0)
);
CREATE TABLE Customer (
    custkey     INT,    
    name        VARCHAR(25),       
    address     VARCHAR(40),        
    nationkey   INT,               
    phone       CHAR(15),           
    acctbal     DECIMAL(10, 2), 
    mktsegment  CHAR(10),   
    comment     VARCHAR(117),
    constraint pk_customer primary key(custkey),     
    constraint fk_customer_nation FOREIGN KEY (nationkey) REFERENCES Nation(nationkey)
);
CREATE TABLE Orders(
    orderkey    INT,     
    custkey     INT,                
    orderstatus CHAR(1),            
    totalprice  DECIMAL(10, 2),     
    orderdate   DATE,               
    orderpriority CHAR(15),         
    clerk       CHAR(15),           
    shippriority INT,              
    comment     VARCHAR(79),
    constraint pk_orders primary key(orderkey),        
    constraint fk_orders_customer FOREIGN KEY (custkey) REFERENCES Customer(custkey)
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
    constraint pk_lineitem PRIMARY KEY (orderkey, linenumber),
    constraint fk_lineitem_orders FOREIGN KEY (orderkey) REFERENCES Orders(orderkey),
    constraint fk_lineitem_partsupp FOREIGN KEY (partkey, suppkey) REFERENCES PartSupp(partkey, suppkey)
);
INSERT INTO Region(regionkey, name, comment)VALUES(1, 'AMERICA', '美洲地区'),(2,'EUROPE', '欧洲地区');
INSERT INTO Nation(nationkey, name, comment, regionkey)VALUES(1, 'UNITED STATES', '美国', 1),(2, 'GERMANY', '德国', 2);
INSERT INTO Supplier(suppkey, name, address, nationkey, phone, acctbal, comment)VALUE(1, 'Supplier_A', 'Address_A', 1, '12345678901', 100.00, '供应商A'),(2, 'Supplier_B', 'Address_B', 2, '98765432101', 200.00, '供应商B');
INSERT INTO Customer(custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)VALUES(1, 'Customer_1', 'CustAddr_1', 1, '11111111111', 500.00, 'BUILDING', '客户1'),(2, 'Customer_2', 'CustAddr_2', 2, '22222222222', 300.00, 'AUTOMOBILE', '客户2');
INSERT INTO Part(partkey, name, mfgr, brand, type, size, container, retailprice, comment)VALUES(1, 'Part_1', 'MFG_A', 'Brand1', 'TYPE_A', 10, 'BOX', 99.99, '零件1'),(2, 'Part_2', 'MFG_B', 'Brand2', 'TYPE_B', 20, 'BAG', 199.99, '零件2');
INSERT INTO PartSupp(partkey, suppkey, availqty, supplycost, comment)VALUES(1, 1, 5, 10.50, '零件1-供应商1'),(1, 2, 50, 12.30, '零件1-供应商2'),(2, 1, 30, 15.00, '零件2-供应商1');
INSERT INTO Orders(orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)VALUES(1001, 1, 'O', 200.00, '2026-11-01', '1-URGENT', 'Clerk1', 0, '订单1'),(1002, 1, 'O', 350.00, '2026-11-05', '2-HIGH', 'Clerk2', 0, '订单2'),(1003, 2, 'F', 180.00, '2026-11-08', '3-MEDIUM', 'Clerk3', 0, '订单3');
INSERT INTO Lineitem(orderkey, partkey, suppkey, linenumber,quantity, extendedprice, discount, tax,returnflag, linestatus, shipdate, commitdate, receiptdate,shipinstruct, shipmode, comment
)VALUES(1001, 1, 1, 1, 2, 199.98, 0.05, 0.08, 'N', 'O', '2026-11-10', '2026-11-12', '2026-11-15', 'DELIVER', 'AIR', '明细1'),(1002, 1, 2, 1, 1, 99.99, 0.03, 0.08, 'N', 'O', '2026-11-11', '2026-11-13', '2026-11-16', 'DELIVER', 'SHIP', '明细2'),(1003, 2, 1, 1, 3, 599.97, 0.02, 0.08, 'R', 'F', '2026-11-12', '2026-11-14', '2026-11-17', 'COLLECT', 'TRUCK', '明细3');
use tpich;
INSERT INTO Nation(nationkey, name, comment, regionkey)VALUES(3, 'FRANCE', '法国', 2);
INSERT INTO Supplier(suppkey, name, address, nationkey, phone, acctbal, comment)VALUES(3, 'Supplier_C', 'Address_C', 2, '33333333333', 260.00, '供应商C'),(4, 'Supplier_D', 'Address_D', 1, '44444444444', 180.00, '供应商D');
INSERT INTO Customer(custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)VALUES(3, 'Customer_3', 'CustAddr_3', 1, '33333333333', 420.00, 'FASHION', '客户3'),(4, 'Customer_4', 'CustAddr_4', 2, '44444444444', 280.00, 'MEDICAL', '客户4');
INSERT INTO Part(partkey, name, mfgr, brand, type, size, container, retailprice, comment)VALUES(3, 'Part_3', 'MFG_C', 'Brand3', 'TYPE_C', 30, 'CRATE', 299.99, '零件3'),(4, 'Part_4', 'MFG_D', 'Brand4', 'TYPE_D', 40, 'DRUM', 399.99, '零件4');
INSERT INTO PartSupp(partkey, suppkey, availqty, supplycost, comment)VALUES(3, 3, 220, 20.00, '零件3-供应商C'),(3, 4, 190, 22.50, '零件3-供应商D'),(4, 1, 160, 18.00, '零件4-供应商A');
INSERT INTO Orders(orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)VALUES(1004, 1, 'O', 420.00, '2026-11-10', '1-URGENT', 'Clerk4', 0, '订单4'),(1005, 3, 'O', 310.00, '2026-11-12', '2-HIGH', 'Clerk5', 0, '订单5'),(1006, 4, 'F', 260.00, '2026-11-13', '3-MEDIUM', 'Clerk6', 0, '订单6');
INSERT INTO Lineitem(
    orderkey, partkey, suppkey, linenumber,
    quantity, extendedprice, discount, tax,
    returnflag, linestatus, shipdate, commitdate, receiptdate,
    shipinstruct, shipmode, comment
)VALUES(1004, 3, 3, 1, 3, 600.00, 0.04, 0.08, 'N', 'O', '2026-11-15', '2026-11-17', '2026-11-19', 'DELIVER', 'AIR', '明细4'),(1005, 4, 1, 1, 2, 599.98, 0.03, 0.08, 'N', 'O', '2026-11-16', '2026-11-18', '2026-11-20', 'COLLECT', 'TRUCK', '明细5'),(1006, 3, 4, 1, 4, 880.00, 0.02, 0.08, 'R', 'F', '2026-11-17', '2026-11-19', '2026-11-21', 'DELIVER', 'SHIP', '明细6');
select * from partsupp;
INSERT INTO Region(regionkey, name, comment)
VALUES (1, 'AMERICA_DUP', '重复主键测试');
INSERT INTO Nation(nationkey, name, comment, regionkey)
VALUES (99, 'TestNation', '外键测试', 999);
DELETE FROM Region WHERE regionkey = 1;
INSERT INTO Part(partkey, name, mfgr, brand, type, size, container, retailprice, comment)
VALUES (99, 'BadPart', 'MFG', 'Brand', 'Type', 1, 'BOX', 0, '价格<=0测试');
INSERT INTO PartSupp(partkey, suppkey, availqty, supplycost, comment)
VALUES (1, 1, -5, 10.00, '库存负数测试');
use tpich;
select a.name ,count(distinct b.suppkey),count(distinct c.partkey),sum(c.availqty),avg(c.supplycost) from nation a,supplier b,partsupp c where a.nationkey=b.nationkey and b.suppkey=c.suppkey group by a.name having sum(c.availqty)>500;
select b.name,a.name,b.acctbal from nation a,customer b ,(select avg(c.acctbal)as avg_acctbal,d.name from customer c ,nation d where c.nationkey=d.nationkey group by d.name)as f where b.nationkey=a.nationkey and a.name=f.name and b.acctbal>f.avg_acctbal;
create table stockalert_log(
    alert_id int primary key auto_increment,
    partkey int,
    suppkey int,
    alert_time timestamp default current_timestamp
)
use tpich;
delimiter $$
create trigger trg_partsupp_lowstock after update on partsupp for each row 
BEGIN
    if new.availqty<10 and old.availqty>=10
    then
    insert into stockalert_log(partkey,suppkey)values(new.partkey,new.suppkey);
    end if;
end $$
delimiter ;
select * from stockalert_log;
update partsupp set availqty=50 where comment='零件2-供应商1';