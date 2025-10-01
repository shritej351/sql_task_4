create table customer(
customer_id serial primary key,
customer_name varchar,
phone_no text 

)
drop table customer

select * from customer


insert into customer( customer_name, phone_no)values
('Amit Sharma', '9876543210'),
('Priya Verma', '9123456789'),
('Rahul Mehta', '9812345678'),
('Sneha Kapoor', '9001234567'),
('Vikram Singh', '9898765432'),
('Anjali Nair', '9954321876'),
('Rohit Desai', '9798123456'),
('Kavita Joshi', '9109876543'),
('Suresh Patil', '9823456781'),
('Neha Agarwal', '9932109876')


select * from customer


create table amazon_product(
product_id serial primary key,
product_name varchar,
price int,
category varchar,
customer_id int,

FOREIGN key (customer_id ) REFERENCES customer (customer_id )
)

drop table amazon_product

select * from amazon_product



insert into amazon_product ( product_id, product_name, price , category, customer_id ) values
(1,'iPhone 15 Pro', 129900.00, 'Electronics', 1),
(2,'Samsung Galaxy S24', 89999.00, 'Electronics', 2),
(3,'Sony WH-1000XM5 Headphones', 29990.00, 'Electronics', 3),
(4,'Nike Air Max Shoes', 11999.00, 'Fashion', 4),
(5,'Levi’s Jeans', 3999.00, 'Fashion', 5),
(6,'The Alchemist Book', 499.00, 'Books', 6),
(7,'Echo Dot (5th Gen)', 5499.00, 'Electronics', 7),
(8,'Philips Air Fryer', 8999.00, 'Home Appliances', 8),
(9,'HP Pavilion Laptop', 65999.00, 'Computers', 9),
(10,'Boat Airdopes 441', 2499.00, 'Electronics', 10)

select * from amazon_product


select * from customer as cus
inner join amazon_product as am
on cus.customer_id = am.customer_id 





