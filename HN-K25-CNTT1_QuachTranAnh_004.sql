drop database if exists khaosat1;
create database khaosat1;
use khaosat1;

create table passengers(
passenger_id varchar(5) primary key,
full_name varchar(100) not null,
phone varchar(15) not null unique,
card_type varchar(50) not null,
balance decimal(10,2) not null,
join_date date not null
);

create table routes (
route_id varchar(5) primary key,
route_name varchar(100) not null,
start_point varchar(100) not null,
end_point varchar(100) not null,
distance decimal(5,2) not null,
base_fare decimal(10,2) 
);

create table buses (
bus_id varchar(5) primary key,
plate_number varchar(15) not null unique,
route_id varchar(5),
foreign key (route_id) references routes (route_id),
capacity int not null,
battery_level int not null
);

create table tickets (
ticket_id int primary key auto_increment,
passenger_id varchar(5) not null,
foreign key(passenger_id)references passengers (passenger_id),
bus_id varchar(5) not null,
foreign key(bus_id)references buses (bus_id),
tap_time datetime not null,
status varchar(20) not null
);

insert into passengers(passenger_id,full_name, phone, card_type, balance,join_date)
values
('P01', 'Nguyễn Văn Hùng', '0911222333', 'Student', 50000, '2025-01-01'),
('P02',  'Lê Thị Mai', '0988777666', 'Elder', 100000, '2025-02-10'),
('P03', 'Trần Hoàng Long', '0905444333', 'Normal', 20000, '2025-03-05'),
('P04',  'Phạm Thu Thảo', '0977111222', 'Student', 30000, '2025-04-15');

insert into routes (route_id, route_name, start_point, end_point,distance,base_fare)
values
('R01', 'Tuyến E01', 'Bến xe Mỹ Đình', 'Công viên Thống Nhất', 15.5, 7000),
('R02', 'Tuyến E02', 'Hào Nam', 'Khu đô thị Ocean Park', 22.0, 9000),
('R03', 'Tuyến E03', 'Sân bay Nội Bài', 'Cầu Giấy', 30.0, 15000);

insert into buses(bus_id,plate_number,route_id,capacity,battery_level)
values
('B01', '29E-001.01', 'R01', 45, 85),
('B02',  '29E-002.15', 'R02', 50, 40),
('B03',  '29E-003.09', 'R01', 45, 15);

insert into tickets(passenger_id,bus_id,tap_time,status)
values
('P01', 'B01', '2025-11-10 07:15:00', 'Success'),
('P02', 'B02', '2025-11-10 08:30:00', 'Success'),
('P03', 'B01', '2025-11-11 17:45:00', 'Failed'),
('P01', 'B03', '2025-11-12 06:00:00', 'Success');

update routes
set base_fare = base_fare * 1.1
where route_id = 'R02';

update passengers
set card_type = 'Premium'
where passenger_id = 'P03';

delete from tickets where status = 'Failed';

alter table buses 
modify column battery_level int not null check (battery_level between 0 and 100);

alter table tickets 
modify column status varchar(20)  default('Success');

alter table passengers 
add column gender varchar(10);

select * from routes where distance > 20;

select full_name, phone from passengers where card_type = 'Student';

select bus_id, plate_number,battery_level
from buses 
order by battery_level desc;

select * from tickets
order by tap_time desc
limit 3;

select route_name, base_fare 
from routes 
limit 2 offset 1;

update routes
set base_fare = base_fare * 0.5
where start_point = 'Hào Nam';

update routes 
set start_point = upper(start_point),
end_point = upper(end_point);

delete from buses where battery_level = 0;

select t.ticket_id, p.full_name, b.plate_number,r.route_name
from tickets as t inner join passengers as p inner join buses as b inner join routes as r
on p.passenger_id = t.passenger_id and b.bus_id = t.bus_id and b.route_id = r.route_id
where t.status  = 'Success';

select r.route_name, count(b.bus_id) as number_of_buses
from routes as r left join buses as b
on r.route_id = b.route_id
group by r.route_name;

select p.full_name, sum(r.base_fare) paid_for_buses
from tickets as t inner join passengers as p inner join buses as b inner join routes as r
on p.passenger_id = t.passenger_id and b.bus_id = t.bus_id and b.route_id = r.route_id
group by p.full_name;

select p.full_name, count(t.passenger_id) as amount_of_travelling
from passengers as p inner join tickets as t
on p.passenger_id = t.passenger_id
where t.status = 'Success'
group by p.full_name
having amount_of_travelling >=2;

select * from routes
where base_fare > (
select avg(base_fare)
from routes
);

select p.full_name,b.plate_number
from passengers as p inner join buses as b inner join tickets as t
on p.passenger_id = t.passenger_id and b.bus_id = t.bus_id
where b.plate_number = '29E-001.01';

select b.bus_id, b.battery_level, r.route_name
from buses as b inner join routes as r
on r.route_id = b.route_id 
where b.battery_level < 20;

select r.route_name, count(t.status) as success_count
from routes as r inner join tickets as t inner join buses as b
on r.route_id = b.route_id and b.bus_id = t.bus_id
where status = 'Success'
group by r.route_name
order by success_count desc
limit 1;


