create database SkyTrackAirlineSystem
use SkyTrackAirlineSystem

create table  Passenger(
 National_ID int IDENTITY primary key  not null,
 FullName varchar(100) not null,
 Email varchar(100) UNIQUE NOt null,
Phone varchar(20),
Nationality varchar(20) not null,
DOB date not null,
)

create table Airport(
IATA_code char(3) primary key not null, 
Name varchar(100) not null,
City varchar(50) not null,
Country varchar(50) not null,
)

create table Aircraft(
Registration_Num varchar(10) primary key not null, 
Model varchar(50) not null,
Manufacturer varchar(100) not null, 
Total_seating_capacity int not null,
YearOfManufacture int not null,
)


create table Flight(
Flight_Num int primary key not null,
Departure_Datetime datetime not null, 
Arrival_Datetime datetime not null,
Status varchar(50) not null,
ArrivedAirport char(3) not null,
DepartsAirport char(3) not null,
Registration_Num varchar(10) not null,

foreign key(ArrivedAirport) REFERENCES  Airport(IATA_code) ON DELETE CASCADE ON UPDATE CASCADE,
foreign key(DepartsAirport) REFERENCES  Airport(IATA_code),
foreign key(Registration_Num) REFERENCES  Aircraft(Registration_Num) ON DELETE CASCADE ON UPDATE CASCADE,

check (Arrival_Datetime > Departure_Datetime)
);

create table Booking(
Booking_id int IDENTITY primary key not null,
Seat_Number varchar(10) not null,
Class varchar(20) not null check ( Class in ('Economy', 'Business', 'First')),
Price_paid decimal(10,2) not null check (Price_paid > 0),
Booking_date date default getdate(),

 National_ID int,
 Flight_Num int,

foreign key(National_ID) REFERENCES  Passenger(National_ID) ON DELETE CASCADE ON UPDATE CASCADE,
foreign key(Flight_Num) REFERENCES  Flight(Flight_Num) ON DELETE CASCADE ON UPDATE CASCADE,
)

create table RewMember(
licenseNumber varchar(20) primary key not null,
Fullname varchar(100),
Role varchar(50) not null check ( Role in ('Pilot', 'Co-Pilot', 'Flight Attendant', 'Engineer')), 
)

create table Flight_RewMember(
licenseNumber varchar(20),
Flight_Num int,

foreign key(licenseNumber) REFERENCES RewMember(licenseNumber) ON DELETE CASCADE ON UPDATE CASCADE,
foreign key(Flight_Num) REFERENCES Flight(Flight_Num) ON DELETE CASCADE ON UPDATE CASCADE,

primary key(Flight_Num,licenseNumber),
)

Alter table Flight
Add constraint chk_flight_status
check (Status in ('Scheduled', 'Delayed', 'Cancelled', 'Completed'));

select * from Flight

Alter table Booking
Add constraint chk_booking_class
check (Class in ('Economy', 'Business', 'First'));

Alter table Aircraft 
Add constraint chk_aircraft_tsc
check (Total_seating_capacity  > 0);

Alter table Flight
Add constraint df_flight_status
default 'Scheduled' for Status;


INSERT INTO Passenger(FullName,Email,Phone,Nationality,DOB) VALUES
('Ahmed Ali','Ahmed@mail.com','9991','Omani','1995-01-01'),
('Sara Omar','Sara@mail.com','9992','Emirati','1994-02-02'),
('John Smith','John@mail.com','9993','American','1990-03-03'),
('Ali Khan','Ali@mail.com','9994','Pakistani','1992-04-04'),
('Mona Noor','Mona@mail.com','9995','Omani','1996-05-05'),
('Lina Sami','Lina@mail.com','9996','Egyptian','1993-06-06'),
('David Lee','David@mail.com','9997','Korean','1991-07-07'),
('Huda Saleh','Huda@mail.com','9998','Omani','1997-08-08');

 
INSERT INTO Airport(IATA_code, Name, City, Country) VALUES
('MCT','Muscat Airport','Muscat','Oman'),
('DXB','Dubai Airport','Dubai','UAE'),
('RUH','Riyadh Airport','Riyadh','Saudi Arabia'),
('DOH','Doha Airport','Doha','Qatar'),
('CAI','Cairo Airport','Cairo','Egypt');
 

INSERT INTO Aircraft(Registration_Num,Model,Manufacturer,Total_seating_capacity,YearOfManufacture) VALUES
('A101','A320','Airbus',180,2018),
('A102','B737','Boeing',160,2017),
('A103','A321','Airbus',200,2020),
('A104','B777','Boeing',300,2015),
('A105','A330','Airbus',250,2019);





INSERT INTO Flight(Flight_Num,Departure_Datetime,Arrival_Datetime,Status,ArrivedAirport,DepartsAirport,Registration_Num) VALUES 
(101,'2026-05-01 08:00','2026-05-01 10:00','Scheduled','MCT','DXB','A101'),
(102,'2026-05-01 09:00','2026-05-01 11:00','Delayed','DXB','RUH','A102'),
(103,'2026-05-01 10:00','2026-05-01 12:00','Cancelled','RUH','DOH','A103'),
(104,'2026-05-01 11:00','2026-05-01 13:00','Completed','DOH','CAI','A104'),
(105,'2026-05-02 08:00','2026-05-02 10:00','Scheduled','CAI','MCT','A105'),
(106,'2026-05-02 09:00','2026-05-02 11:00','Delayed','MCT','RUH','A101'),
(107,'2026-05-02 10:00','2026-05-02 12:00','Completed','DXB','DOH','A102'),
(108,'2026-05-02 11:00','2026-05-02 13:00','Cancelled','DOH','MCT','A103');






INSERT INTO Booking (Seat_Number, Class, Price_paid, National_ID, Flight_Num) VALUES
('1A','Economy',50,1,101),
('2A','Business',150,2,102),
('3A','First',300,3,103),
('4A','Economy',60,4,104),
('5A','Business',200,5,105),
('6A','First',350,6,106),
('7A','Economy',55,7,107),
('8A','Business',180,8,108),
('9A','First',400,1,104),
('10A','Economy',70,2,105);






INSERT INTO RewMember(licenseNumber,Fullname,Role) 
VALUES
('L100','Ali Ahmed','Pilot'),
('L101','Sara Khalid','Co-Pilot'),
('L102','Omar Said','Flight Attendant'),
('L103','Mona Ali','Flight Attendant'),
('L104','Yousef Noor','Engineer'),
('L105','Fatma Hassan','Pilot');


INSERT INTO Flight_RewMember(Flight_Num,licenseNumber)
 VALUES
(101,'L100'),
(101,'L102'),
(102,'L101'),
(102,'L103'),
(103,'L105'),
(103,'L102'),
(104,'L100'),
(104,'L103'),
(105,'L101'),
(105,'L102');


select * from Flight where Status = 'Scheduled';
update Flight
set Status = 'Completed'
where Flight_Num = 105;



select * from Flight where Status = 'Delayed';
update Flight
set Status = 'Cancelled'
where Flight_Num = 102;


select * from Booking where Class = 'Economy';
update Booking
set Price_paid = Price_paid * 1.10
where Class = 'Economy';

select * from Passenger where National_ID = 4;
update Passenger
set Phone = '995522'
where National_ID = 4;


select * from RewMember where licenseNumber = 'L100';
update RewMember
set Role = 'Flight Attendant'
where licenseNumber = 'L100' ;


select * from Flight where Status = 'Cancelled';
delete Flight 
where  Flight_Num ='108';



select * from Booking where Flight_Num ='108';;
delete Booking
where  Flight_Num ='108';

select * from 
select * from Booking;


select * from Booking where National_ID ='3';
delete Passenger
where  National_ID ='3';

select * from Booking;
--If ON DELETE CASCADE is enabled, the passenger and related bookings will be deleted 

select * from Flight
order by Departure_Datetime;


select * from Passenger
order by FullName;



select * from Aircraft
order by Total_seating_capacity desc;

select * from Booking;
select distinct Class from  Booking;

select * from Flight
where Status in ('Delayed','Cancelled');


select * from Passenger
where Nationality ='Nationality';


select * from Airport
order by Country;

select f.Flight_Num,
o.Name as origin_airport,
d.Name as destination_airport
from Flight f
join Airport o on f.ArrivedAirport = o.IATA_code
join Airport d on f.DepartsAirport = d.IATA_code;



select b.Booking_id, p.FullName, f.Flight_num
from Booking b
join Passenger p on b.National_ID =p.National_ID 
join Flight f on b.Flight_num = f.Flight_num;

select * from Flight;

select c.Fullname , c.Role
from  Flight_RewMember fc
join RewMember c on fc.licenseNumber = c.licenseNumber
join Flight f on fc.Flight_num = f.Flight_num
where f.Flight_num ='101';

select f.Flight_num, ac.Model
from Flight f
join Aircraft ac on f.Registration_Num  = ac.Registration_Num 
where f.Status ='Completed';



select p.FullName, count(b.Booking_id) as total_booking
from Passenger p
left join Booking b on p.National_ID = b.National_ID 
group by p.FullName
order by total_booking desc;


select * from Booking;

select Class, sum(Price_paid) as total_revenue
from Booking
group by Class;

select ac.Model, count(f.Flight_num) as total_flight
from Aircraft ac
left join Flight f on ac.Registration_Num = f.Registration_Num
group by ac.Model;

select f.Flight_num, count(b.Booking_id) as booking_count
from Flight f
join Booking b on f.Flight_num = b.Flight_num
group by f.Flight_num
having count(b.Booking_id) > 0;

create table Airline(
 airline_id int IDENTITY primary key, 
 iata_code char(3) UNIQUE NOT NULL ,
 Airline_name varchar(100) UNIQUE NOT NULL,
 country varchar(50) NOT NULL,
 contact_email varchar(100) UNIQUE NOt null,
 )

create table FlightDelayLog(
 delay_id int IDENTITY primary key,
 reason varchar(200) NOT NULL,
 duration_minutes int NOT NULL check (duration_minutes > 0), 
 recorded_at  datetime NOT NULL,
 Flight_Num int NOT NULL,
 constraint FK_delay_flight
 foreign key (Flight_Num) REFERENCES  Flight(Flight_Num) ON DELETE CASCADE ON UPDATE CASCADE,
)

create table Gate(
 gate_id int IDENTITY primary key, 
gate_code varchar(10) NOT NULL,
 terminal_name varchar(50) NOT NULL,
 IATA_code char(3) NOT NULL,
constraint FK_gate_airport
 foreign key (IATA_code) REFERENCES Airport(IATA_code),
constraint UQ_gate unique (gate_code, IATA_code),
)

create table Baggage(

 baggage_id int IDENTITY primary key,
 tag_number varchar(50) UNIQUE NOT NULL,
 weight_kg decimal(5,2) NOT NULL check (weight_kg > 0), 
 type varchar(10) NOT NULL check (  type in ('Cabin','Checked')),
 Booking_id int not null,
 constraint FK_Baggage_Booking
   foreign key (Booking_id) REFERENCES Booking(Booking_id) ON DELETE CASCADE ON UPDATE CASCADE,
 )


 select* from Flight;

 -- alter table Flight
 --add airline_id  int null,
 --gate_id int null;

    alter table Flight
	add gate_id int null;

  alter table Flight
add constraint FK_Flight_Airline
 foreign key (airline_id) REFERENCES Airline(airline_id) ON DELETE NO ACTION  
 ON UPDATE NO ACTION;

 alter table Flight
 add constraint FK_Flight_Gate
 foreign key (gate_id) REFERENCES Gate(gate_id) ON DELETE set null 
 ON UPDATE NO ACTION;

 
 INSERT INTO Airline (iata_code, Airline_name, country, contact_email)
VALUES
('OM', 'Oman Air', 'Oman', 'info@omanairr.com'),
('EK', 'Emirates', 'UAE', 'info@emirates.com'),
('QR', 'Qatar Airways', 'Qatar', 'info@qatarairways.com'),
('BA', 'British Airways', 'UK', 'info@ba.com');

Delete from Airline;
select * from Airline;

INSERT INTO Gate (gate_code, terminal_name,  IATA_code)
VALUES
('A1', 'T1', 'MCT'),
('A2', 'T1','MCT'),
('B1', 'T2', 'MCT'),

('C1', 'T1', 'DXB'),
('C2', 'T1', 'DXB'),
('D1', 'T2', 'DXB'),

('E1', 'T1', 'RUH'),
('E2', 'T2', 'RUH');
select * from Gate;
Delete from Gate;



 

UPDATE Flight SET airline_id = 8, gate_id = 12 WHERE Flight_Num = 101;
UPDATE Flight SET airline_id = 9, gate_id = 13 WHERE Flight_Num = 102;
UPDATE Flight SET airline_id = 10, gate_id = 14WHERE Flight_Num = 103;
UPDATE Flight SET airline_id = 11, gate_id = 15 WHERE Flight_Num = 104;
UPDATE Flight SET airline_id = 8, gate_id = 16 WHERE Flight_Num = 105;
UPDATE Flight SET airline_id = 9, gate_id = 17 WHERE Flight_Num = 106;


INSERT INTO Baggage (tag_number, weight_kg, type, Booking_id)
VALUES
('BG001', 7.5, 'Cabin', 1),
('BG002', 15.0, 'Checked', 1),
('BG003', 8.0, 'Cabin', 2),
('BG004', 20.0, 'Checked', 2),
('BG005', 6.5, 'Cabin', 9),
('BG006', 18.0, 'Checked', 10),
('BG007', 7.0, 'Cabin', 4),
('BG008', 22.0, 'Checked', 4),
('BG009', 5.5, 'Cabin', 5),
('BG010', 16.0, 'Checked', 6);

---I got error because I inserted Booking_id did not exist in the Booking table.
--- I fixed it by update the correct values
select * from Booking;


INSERT INTO FlightDelayLog (reason, duration_minutes, recorded_at,Flight_Num)
VALUES
('Weather', 30, GETDATE(), 101),
('Technical Issue', 45, GETDATE(), 102),
('Late Crew', 20, GETDATE(), 103),
('Airport Congestion', 60, GETDATE(), 104);



--Basic Level
select Airline_name, country
from Airline
order by Airline_name;


select g.gate_code, g.terminal_name, a.IATA_code
from Gate g 
join Airport a ON g.IATA_code = a.IATA_code;


select * from Baggage
 order by weight_kg DESC;

 SELECT d.reason, d.duration_minutes, d.recorded_at,f.Flight_Num
 from FlightDelayLog d
 join Flight f  ON d.Flight_Num = f.Flight_Num
 order by d.recorded_at;

 select * from Flight 
 where gate_id is null;



 --Medium Level
 select * from Flight;
 select f.Flight_Num, i.Airline_name, g.gate_code
 from Flight f
 join Airline i ON f.airline_id= i.airline_id
 left join Gate g ON f.gate_id = g.gate_id;


 select b.baggage_id, p.FullName, f.Flight_Num
 from Baggage b
 join Booking bk ON b.Booking_id = bk.Booking_id
 join Passenger p ON bk. National_ID = p. National_ID
 join Flight f ON bk.Flight_Num = f.Flight_Num;

 
 select bk.Booking_id, p.FullName, count(b.baggage_id) as baggage_count
 from Booking bk
 join Passenger p on bk. National_ID = p. National_ID
 left join Baggage b on bk.Booking_id = b.Booking_id
 group by bk.Booking_id, p.FullName;
                                                                                                                                                                                  
																																								
select f.Flight_Num, i.Airline_name, fd.reason, fd.duration_minutes
from FlightDelayLog fd
join Flight f on fd.Flight_Num = f.Flight_Num
join Airline i on f.airline_id= i.airline_id;



select f.Flight_Num, sum(b.weight_kg) as total_weight
from Baggage b
join Booking bk on b.baggage_id = bk.Booking_id
join Flight f on bk.Booking_id = f.Flight_Num
group by f.Flight_Num;


select i.Airline_name, count(f.Flight_Num) as total_flight
from Airline i
join Flight f on i.airline_id = f.Flight_Num
group by i.Airline_name
order by total_flight desc;