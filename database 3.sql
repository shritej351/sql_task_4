drop table tourism
create table tourism(
tourist_id serial primary key,
tourist_name varchar,
destination varchar
)

insert into tourism( tourist_id, tourist_name, destination)values
(1, 'Aarav Sharma', 'Paris'),
(2, 'Ishita Verma', 'London'),
(3, 'Rohan Patil', 'Tokyo'),
(4, 'Sneha Kulkarni', 'New York'),
(5, 'Aditya Joshi', 'Dubai'),
(6, 'Priya Mehta', 'Sydney'),
(7, 'Karan Reddy', 'Rome'),
(8, 'Ananya Singh', 'Barcelona'),
(9, 'Vikram Kapoor', 'Singapore'),
(10, 'Maya Nair', 'Istanbul');

drop table traveller
create table traveller(
 trip_id serial primary key,
 visitor_id int,
 trip_date date,
 package_name varchar,
 tourist_id int,
 
FOREIGN key (tourist_id) REFERENCES tourism (tourist_id )

)

insert into traveller( trip_id, visitor_id, trip_date, package_name, tourist_id)values
(2001, 3001, '2025-10-05', 'Paris Explorer', 1),
(2002, 3002, '2025-11-12', 'London Highlights', 2),
(2003, 3003, '2025-09-20', 'Tokyo Adventure', 3),
(2004, 3004, '2025-12-01', 'New York City Tour', 4),
(2005, 3005, '2025-10-18', 'Dubai Desert Safari', 5),
(2006, 3006, '2025-11-25', 'Sydney Sights', 6),
(2007, 3007, '2025-09-30', 'Rome Heritage Trip', 7),
(2008, 3008, '2025-12-10', 'Barcelona Culture', 8),
(2009, 3009, '2025-10-22', 'Singapore City Tour', 9),
(2010, 3010, '2025-11-15', 'Istanbul Wonders', 10)


select * from tourism as turism
inner join traveller as trav
on turism.tourist_id = trav.tourist_id


