-- create database railway;
-- use railway;


create table trains(
	train_id int primary key auto_increment,
    train_name varchar(100) not null,
    total_seats int,
    source varchar(100),
    destination varchar(100)
);


insert into trains(train_name, total_seats, source, destination) values
	('bullet_train', 10, 'chandigarh', 'ludhiana'),
    ('electric_train', 15, 'delhi', 'jalandhar'),
    ('super_fast', 20, 'pune', 'delhi'),
    ('vande_bharat', 10, 'kolkata', 'gujarat'),
    ('yamuna_express', 30, 'jammu', 'delhi');

create table passangers(
	user_id int primary key auto_increment,
    first_name varchar(30),
    last_name varchar(30),
    email varchar(50),
    p_source varchar(30),
    p_desitnation varchar(30)
);

insert into passangers(first_name, last_name, email) values
	('john', 'doe', 'johndoe2@example.com'),
    ('kuldeep', 'sharma', 'kuldeeps@example.com'),
    ('surya', 'kumar', 'suryakumar@example.com'),
    ('walter', 'white', 'walterw@example.com'),
    ('prince', 'goyal', 'princegoyal14@example.com');
    
create table booking(
	booking_id int primary key auto_increment,
    user_id int unique,
    train_id int,
    seats_booked int,
    
    foreign key (user_id) references passangers(user_id),
    foreign key (train_id) references trains(train_id)
	);
    
insert into booking(user_id, train_id, seats_booked) values
	(1, 2, 3),
    (3, 4, 3),
    (4, 4, 6),
    (5, 2, 5),
    (2, 5, 10);
    
create table stations(
	train_id int,
    Arraival_time time,
    depart_time time,
    
    foreign key (train_id) references trains(train_id)
	);

-- insert into stations(train_id, Arraival_time, depart_time)
-- 	(4, "10:30:00", ")
-- 	;

select concat(p.first_name, " ", p.last_name) as passanger_name, t.train_name, t.source, t.destination
from passangers as p
join trains as t
on p.user_id = t.user_id;

# 2. List trains along with the number of passengers booked.
select t.train_name, seats_booked
from trains as t
join booking as b
on b.train_id = t.train_id;


# 4. Show trains with no bookings.
select * 
from trains as t
join booking as b
where seats_booked is null;




