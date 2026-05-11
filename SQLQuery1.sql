create database BankSystem;
use BankSystem;

create table customers (
customerID int primary key,
Cname varchar(35),
Cphone varchar(12)
);

create table accounts (
accountID int primary key,
customerID int,
balance decimal (10,2),

foreign key (customerID) references customers(customerID)
);

create table transactions(
transactionID int primary key,
accountID int,
amount decimal (10,2),
type varchar(20),

foreign key (accountID) references accounts(accountID)
);

insert into customers
values (1,'ahmed','01112248759'),(2,'mohamed','01189648759'),(3,'ali','01113452769'),(4,'ziad','01857638876');

insert into accounts
values (6,1,10000),(7,2,55000),(8,3,45600);

insert into transactions
values (22,6,2000,'deposit'),(23,7,5000,'withdraw'),(24,8,10000,'deposit');

select c.Cname , a.balance
from customers as c
join accounts as a
on c.customerID = a.customerID;

select *
from transactions
where accountID='6';

select sum(a.balance), c.Cname
from accounts as a , customers as c
where c.customerID = a.customerID ;


