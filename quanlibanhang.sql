create database `QuanlyBanHang`;
use QuanLyBanHang;
create table Customer (
	cID int auto_increment primary key,
    cName varchar (50),
    cAge tinyint unsigned
);
create table `Order`(
	oID int auto_increment primary key,
    oDate date,
    cID int,
    oTotalPrice decimal(10,0),
    foreign key (cID) references Customer (cID)
);
create table Product (
	pID int auto_increment primary key,
    pName varchar (50),
    pPrice decimal(10,0)
);
create table OrderDetail(
	oID int,
    pID int,
    odQTY int,
    primary key(oID,pID)
);
insert into `Customer` ( cName, cAge)
values ('Minh Quan',10),
       ('Ngoc Oanh', 20),
       ('Hong Ha', 50);
insert into `order` (cID,oDate,oTotalPrice) 
values (1,'2006-3-21',null),
	   (2,'2006-3-23',null),
       (1,'2006-3-16',null);
insert into `Product` (pName, pPrice) 
values ('May Giat', 3),
	   ('Tu lanh',5),
	   ('Dieu Hoa',7),
       ('Quat',1),
       ('Bep Dien',2);
insert into `OrderDetail`  (oID, pID, odQTY)
values (1,1,3),
	   (1,3,7),
       (1,4,2),
       (2,1,1),
       (3,1,8),
       (2,5,4),
       (2,3,3);
select oID, oDate, oTotalPrice
from `Order`; 
select cName as Customer_Name, pName as Product_Name
from `Customer` C
join `order`O on C.cID = O.cID 
join `OrderDetail` Od on O.oID = Od.oID
join `Product` P on Od.pID = P.pID
select cName as Customer_Name
from Customer C
left join `Order` O on C.cID = O.cID
where O.cID is null;
update `Order` O
join (
	select O.oID , O.oDate , SUM(od.odQTY * P.pPrice) as oPrice
	from `Order` O
	join OrderDetail Od on O.oID = Od.oID
	join Product P on P.pID = Od.pID
    group by O.oID
) as temp on O.oID = temp.oID
set O.oTotalPrice = temp.oPrice
WHERE O.oID > 0;
select * from `Order`;




