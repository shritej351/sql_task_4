create table employees(
emp_id serial primary key,
first_name varchar,
last_name varchar,
email text,
date_of_joining date
)

select * from employees

insert into employees(emp_id, first_name, last_name, email, date_of_joining) values
(1, 'Aarav', 'Sharma', 'aarav.sharma@example.com', '2022-01-15'),
(2, 'Riya', 'Verma', 'riya.verma@example.com', '2021-07-20'),
(3, 'Vivaan', 'Patel', 'vivaan.patel@example.com', '2023-03-10'),
(4, 'Ananya', 'Singh', 'ananya.singh@example.com', '2020-11-05'),
(5, 'Kabir', 'Mehta', 'kabir.mehta@example.com', '2019-09-12'),
(6, 'Isha', 'Kumar', 'isha.kumar@example.com', '2022-06-25'),
(7, 'Aditya', 'Rao', 'aditya.rao@example.com', '2021-02-18'),
(8, 'Myra', 'Joshi', 'myra.joshi@example.com', '2020-08-30'),
(9, 'Dev', 'Malhotra', 'dev.malhotra@example.com', '2023-01-22'),
(10, 'Saanvi', 'Chopra', 'saanvi.chopra@example.com', '2019-12-15')

select * from employees

drop table project

create table project(
poject_id serial unique,
project_name varchar,
start_date date,
end_date date,
emp_id int,

FOREIGN key (emp_id) REFERENCES employees(emp_id)
)

select * from project

insert into project(  project_name, start_date, end_date, emp_id) values
( 'Website Redesign', '2023-01-10', '2023-06-15', 1),
( 'Mobile App Development', '2023-02-01', '2023-08-30', 2),
( 'CRM Implementation', '2022-11-05', '2023-05-20', 3),
( 'Marketing Campaign', '2023-03-15', '2023-07-30', 4),
( 'Data Migration', '2023-04-01', '2023-09-15', 5),
( 'Cloud Integration', '2023-05-10', '2023-10-25', 6),
( 'Security Audit', '2023-01-20', '2023-06-05', 7),
( 'Product Launch', '2023-02-15', '2023-07-10', 8),
( 'AI Chatbot', '2023-03-01', '2023-09-01', 9),
( 'Customer Survey', '2023-04-10', '2023-08-20', 10);

select * from project

select * from employees as em
inner join project as pj
on em.emp_id = pj.emp_id;
