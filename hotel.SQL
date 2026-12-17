create database hoteldb;

use hoteldb;

create table guests(
guest_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(100) not null unique,
phone_number varchar(20),
regiration_date date,
nationality varchar(50)
);


create table rooms(
room_id int auto_increment primary key,
room_number varchar(20) not null unique,
room_type varchar(20) not null,
price decimal(10.2) not null
);


create table booking(
booking_id int auto_increment primary key,
guest_id int not null,
room_id int not null,
check_in date not null,
check_out date not null,
status varchar(50) default 'confirmed',
foreign key(guest_id) references guests(guest_id),
foreign key(room_id) references rooms(room_id)
);

create table payments(
payment_id int auto_increment primary key,
booking_id int not null,
payment_date date not null,
payment_method varchar(50),
amount decimal(10,2) not null,
foreign key(booking_id) references booking(booking_id)
);

show tables


DESCRIBE guests;
DESCRIBE rooms;
DESCRIBE booking;

alter table rooms 
modify price decimal(10,2) not null;



insert into guests (first_name, last_name, email, phone_number, regiration_date, nationality)
values 
('misaab', 'alesmail', 'mussabsami772@gmail.com', '0567537759', '2025-01-01', 'syria'),
('saif', 'moataz', 'moataz@gmail.com', '0599537759', '2024-02-02', 'india'),
('hamed', 'elbouloshi', 'bouloshiiii@gmail.com', '05777777759', '2025-04-01', 'iran'),
('qasim', 'alwaleed', 'mussalwaleed@gmail.com', '056999090099', '2025-05-01', 'sudan'),
('james', 'albouloshi', 'jamesiran@gmail.com', '0567537759', '2025-05-10', 'pakistan'),
('nasr', 'aldesouqi', 'aloustora555@gmail.com', '0589899809', '2026-01-01', 'germany'),
('refaai', 'aldesouqi', 'aldesouqi555@gmail.com', '05909099809', '2026-02-01', 'germany'),
('megan', 'fox', 'foxxx@gmail.com', '05452726739', '2025-06-25', 'usa'),
('dua', 'lipa', 'callumdua@gmail.com', '0547830929', '2025-08-23', 'uk'),
('marwan', 'khoury', 'marwankhoury@gmail.com', '05567899390', '2025-09-04', 'lebanon');


select *
from guests g;


insert into guests (first_name, last_name, email, phone_number, regiration_date, nationality)
values
('megan', 'fox', 'foxxx@gmail.com', '05452726739', '2025-06-25', 'usa'),
('dua', 'lipa', 'callumdua@gmail.com', '0547830929', '2025-08-23', 'uk'),
('marwan', 'khoury', 'marwankhoury@gmail.com', '05567899390', '2025-09-04', 'lebanon');

select *
from guests g ;

insert into rooms (room_number, room_type, price)
values
('101', 'single', '80'),
('102', 'double', '120'),
('201', 'single', '80'),
('202', 'double', '120'),
('300', 'penthouse', '300'),
('400', 'penthouse', '300');

select *
from rooms r 

insert into booking (guest_id, room_id, check_in, check_out, status)
values
(1, 1, '2025-11-01', '2025-11-04', 'completed'),
(2, 3, '2025-11-10', '2025-11-12', 'completed'),
(3, 5, '2025-12-20', '2025-12-27', 'completed'),
(4, 4, '2026-01-05', '2026-01-08', 'cancelled'),
(5, 2, '2026-02-14', '2026-02-16', 'confirmed'),
(6, 6, '2026-03-01', '2026-03-05', 'confirmed'),
(7, 1, '2026-03-10', '2026-03-12', 'confirmed'),
(18, 5, '2026-04-01', '2026-04-04', 'confirmed'),
(19, 4, '2026-04-10', '2026-04-13', 'confirmed');

select *
from booking b 

insert into payments (booking_id, payment_date, payment_method, amount)
values
(1, '2025-11-01', 'credit card', 240),
(2, '2025-11-10', 'cash', 160),
(3, '2025-12-01', 'credit card', 1000),
(3, '2025-12-20', 'bank transfer', 1100),
(4, '2026-01-02', 'credit card', 50),
(6, '2026-02-20', 'credit card', 600),
(7, '2026-03-10', 'bank transfer', 160),
(8, '2026-04-01', 'credit card', 900),
(9, '2026-04-05', 'cash', 100);

select *
from payments p ;


update guests g 
set first_name = 'mussab', nationality = 'uae'
where g.guest_id = 1


delete from guests
where email = 'marwankhoury@gmail.com';

select *
from guests g 


select first_name, last_name, nationality
from guests;


select room_number, room_type, price
from rooms;


select * 
from guests where nationality = 'syria';

select * 
from rooms where price > 100;

select * 
from booking where status = 'completed';

select * 
from rooms where room_type = 'double' and price = 100;

select * 
from guests where email like '%gmail.com';

select * 
from booking where check_in between '2026-01-01' and '2026-03-31';

select room_number, room_type 
from rooms where room_type in ('single', 'penthouse');

select * 
from rooms order by price desc;

select distinct room_type 
from rooms;

select 
count(*) as total_guests 
from guests;

select 
sum(amount) as total_payments 
from payments;   

select 
avg(price) as average_room_price 
from rooms;

select 
min(price) as cheapest 
from rooms;

select 
max(price) as most_expensive 
from rooms r;

select 
count(distinct nationality) as nationalities 
from guests;


select nationality, count(*) as guest_amount
from guests
group by nationality;


select payment_method, sum(amount) as total_amount
from payments
group by payment_method
having sum(amount) > 1000;


select g.first_name, g.last_name, sum(p.amount) as total_paid
from guests g
join booking b on g.guest_id = b.guest_id
join payments p on b.booking_id = p.booking_id
group by g.guest_id, g.first_name, g.last_name









