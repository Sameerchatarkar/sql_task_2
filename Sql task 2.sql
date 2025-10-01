--Damrt data 

create table dmart(
customer_id INt Primary key ,
Branch_name varchar,
Zone_number  int ,
Total_Bill int);

select * from dmart 

 INSERT INTO public.dmart(
	customer_id, branch_name, zone_number, total_bill)
	VALUES (102, 'Itwari', '8755', '580'),
	(103,'manish nagar','8755','8020'),
	(104,'basa ','8755','5646'),
	(105,'gokul prth ','8755','16546');

select * from dmart 

create table MUmbai_dmart(
customer_id int,
branch_name varchar,
Zone_id int,
employee_name varchar,
bill_id int Primary key,
FOREIGN key(customer_id ) REFERENCES dmart  (customer_id));

 
	INSERT INTO public.mumbai_dmart(
	customer_id, branch_name, zone_id, employee_name, bill_id)
	VALUES (102, 'matunga', '1212', 'visal', '86'),
	(103,'pawai','1212','shruti','87'),
	(104,'bandra','1212','sumit','88'),
	(105,'west kurla','1212','aaditi','89')
select * from mumbai_dmart



create table Wardha_dmart(
customer_id int,
branch_name varchar,
zone_id int,
employee_name varchar,
bill_id int,
FOREIGN key (customer_id) REFERENCES dmart (customer_id),
FOREIGN key (bill_id) REFERENCES mumbai_dmart (bill_id)
)

INSERT INTO public.Wardha_dmart(
	customer_id, branch_name , zone_id , employee_name , bill_id ) 
	VALUES ( 102,'mana  road' , '4613' , ' mahesh', '86'),
	(103, ' mera road',  '31454' , ' ranu' , '87'),
	(104,'choxk ' , '1653' ,  ' kuera' ,'88'),
	(105, 'suersh chock', '1662', 'sameer ', '89');


