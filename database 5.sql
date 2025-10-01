create table home_decor(
home_id serial primary key,
owner_name varchar,
logdate date
)

insert into home_decor( home_id, owner_name, logdate) values
(1001, 'Rohit Sharma', '2025-10-01'),
(1002, 'Anjali Verma', '2025-10-02'),
(1003, 'Vikram Singh', '2025-10-03'),
(1004, 'Pooja Mehta', '2025-10-04'),
(1005, 'Sanjay Rao', '2025-10-05'),
(1006, 'Neha Kapoor', '2025-10-06'),
(1007, 'Amit Joshi', '2025-10-07'),
(1008, 'Priya Nair', '2025-10-08'),
(1009, 'Karan Gupta', '2025-10-09'),
(1010, 'Sneha Patil', '2025-10-10')

select * from home_decor


drop table pro_detail
create table pro_detail(
product_id serial primary key,
item_name varchar,
colour varchar,
dimension varchar,
home_id int,

FOREIGN key( home_id ) REFERENCES home_decor (home_id  )
)

insert into pro_detail( item_name, colour, dimension, home_id) 
values
('Vase', 'Blue', '30x15 cm', 1001),
('Wall Painting', 'Red', '50x70 cm', 1002),
('Table Lamp', 'White', '40x20 cm', 1003),
('Rug', 'Beige', '200x150 cm', 1004),
('Cushion', 'Green', '45x45 cm', 1005),
('Bookshelf', 'Brown', '180x80 cm', 1006),
('Curtains', 'Gray', '250x200 cm', 1007),
('Flower Pot', 'Yellow', '25x25 cm', 1008),
('Mirror', 'Silver', '60x90 cm', 1009),
('Wall Clock', 'Black', '40x40 cm', 1010)


select * from home_decor as hd
inner join pro_detail as pd
on hd.home_id = pd.home_id

