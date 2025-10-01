create table investors(
investor_id serial primary key,
investor_name varchar,
email varchar
)

insert into investors( investor_id , investor_name, email) values
(1, 'Rohan Sharma', 'rohan.sharma@example.com'),
(2, 'Anjali Verma', 'anjali.verma@example.com'),
(3, 'Siddharth Mehta', 'siddharth.mehta@example.com'),
(4, 'Priya Kapoor', 'priya.kapoor@example.com'),
(5, 'Vikram Singh', 'vikram.singh@example.com'),
(6, 'Neha Patil', 'neha.patil@example.com'),
(7, 'Amit Joshi', 'amit.joshi@example.com'),
(8, 'Sneha Rao', 'sneha.rao@example.com'),
(9, 'Karan Malhotra', 'karan.malhotra@example.com'),
(10, 'Divya Nair', 'divya.nair@example.com');

select * from investors

create table stocks(
stock_id int,
company_id int,
price int,
logdate date,
volume int,
investor_id int,

FOREIGN key(investor_id ) REFERENCES investors(investor_id)

)

select * from stocks

insert into stocks( stock_id, company_id, price, logdate, volume, investor_id )values
( 101, 501, 1500.50, '2025-09-01', 10, 1),
( 102, 502, 3200.75, '2025-09-01', 5, 2),
( 103, 503, 450.25, '2025-09-02', 20, 3),
( 104, 504, 780.00, '2025-09-02', 15, 4),
( 105, 505, 1200.00, '2025-09-03', 8, 5),
( 101, 506, 1510.00, '2025-09-03', 12, 6),
( 102, 507, 3220.50, '2025-09-04', 7, 7),
( 103, 508, 455.75, '2025-09-04', 18, 8),
( 104, 509, 790.50, '2025-09-05', 10, 9),
( 105, 510, 1210.25, '2025-09-05', 6, 10)

select * from stocks


select * from investors as inv
inner join stocks as st
on inv.investor_id = st.investor_id
