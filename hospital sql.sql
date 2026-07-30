create database hospital_db;
use hospital_db;

create table Patients (pid int primary key, pname varchar(50), age int, gender varchar(10));

insert into Patients values (1, 'Pavithra', 25, 'Female');
insert into Patients values (2, 'Sravan', 35, 'Male');
insert into Patients values (3, 'Poojitha', 30, 'Female');
insert into Patients values (4, 'Ram', 45, 'Male');
insert into Patients values (5, 'Hasini', 40, 'Female');
insert into Patients values (6, 'Abhi', 28, 'Male');
insert into Patients values (7, 'Priya', 27, 'Female');
insert into Patients values (8, 'Revanth', 22, 'Male');
insert into Patients values (9, 'Sita', 50, 'Male');
insert into Patients values (10, 'Vicky', 35, 'Male');

select * from Patients;

create table Doctors (doc_id int primary key, dname varchar(50), spec varchar(50));

insert into Doctors values (101, 'Dr. Jyoshna', 'Cardiology');
insert into Doctors values (102, 'Dr. Mrudula', 'Gynecology');
insert into Doctors values (103, 'Dr. Mehta', 'Dermatology');
insert into Doctors values (104, 'Dr. Spandana', 'Pediatrics');
insert into Doctors values (105, 'Dr. Rishik', 'General');
insert into Doctors values (106, 'Dr. Shivani', 'ENT');
insert into Doctors values (107, 'Dr. Anirudh', 'Orthopedics');
insert into Doctors values (108, 'Dr. Patel', 'Cardiology');
insert into Doctors values (109, 'Dr. Vaishnavi', 'Pediatrics');
insert into Doctors values (110, 'Dr. Kavitha', 'Gynecology');
insert into Doctors values (111, 'Dr. Arjun', 'Cardiology');
insert into Doctors values (112, 'Dr. Bavani', 'ENT');

select * from Doctors;

create table Appointments(appt_id int primary key, pid int, doc_id int, appt_date date, foreign key (pid) references Patients(pid), foreign key(doc_id) references Doctors(doc_id));

insert into Appointments values (1001, 1, 101, '2024-01-10');
insert into Appointments values (1002, 2, 102, '2024-01-12');
insert into Appointments values (1003, 3, 103, '2024-01-15');
insert into Appointments values (1004, 4, 104, '2024-01-18');
insert into Appointments values (1005, 5, 105, '2024-01-20');
insert into Appointments values (1006, 1, 101, '2024-02-05');
insert into Appointments values (1007, 2, 108, '2024-02-08');
insert into Appointments values (1008, 6, 104, '2024-02-10');
insert into Appointments values (1009, 7, 109, '2024-02-12');
insert into Appointments values (1010, 8, 106, '2024-02-15');
insert into Appointments values (1011, 3, 101, '2024-03-01');
insert into Appointments values (1012, 4, 107, '2024-03-03');
insert into Appointments values (1013, 5, 110, '2024-03-05');
insert into Appointments values (1014, 6, 105, '2024-03-08');
insert into Appointments values (1015, 7, 106, '2024-03-10');
insert into Appointments values (1016, 8, 112, '2024-03-12');
insert into Appointments values (1017, 9, 111, '2024-03-15');
insert into Appointments values (1018, 10, 102, '2024-03-18');
insert into Appointments values (1019, 1, 108, '2024-03-20');
insert into Appointments values (1020, 2, 101, '2024-03-22');

select * from Appointments;

create table Treatments (treat_id int primary key, pid int, diagnosis varchar(100), cost decimal(10,2), treatment_date date, foreign key (pid) references Patients(pid));

insert into Treatments values (2001, 1, 'Fever', 500, '2024-01-10');
insert into Treatments values (2002, 2, 'Diabetes', 1500, '2024-01-12');
insert into Treatments values (2003, 3, 'Skin Allergy', 800, '2024-01-15');
insert into Treatments values (2004, 4, 'Fracture', 3000, '2024-01-18');
insert into Treatments values (2005, 5, 'Cold', 400, '2024-01-20');
insert into Treatments values (2006, 1, 'Fever', 600, '2024-02-05');
insert into Treatments values (2007, 2, 'Heart Issue', 5000, '2024-02-08');
insert into Treatments values (2008, 6, 'Child Fever', 700, '2024-02-10');
insert into Treatments values (2009, 7, 'Cold', 450, '2024-02-12');
insert into Treatments values (2010, 8, 'Ear Pain', 900, '2024-02-15');
insert into Treatments values (2011, 3, 'Diabetes', 1600, '2024-03-01');
insert into Treatments values (2012, 4, 'Fracture', 3200, '2024-03-03');
insert into Treatments values (2013, 5, 'Migraine', 1200, '2024-03-05');
insert into Treatments values (2014, 6, 'Cold', 500, '2024-03-08');
insert into Treatments values (2015, 7, 'Fever', 550, '2024-03-10');
insert into Treatments values (2016, 8, 'Ear Pain', 850, '2024-03-12');
insert into Treatments values (2017, 9, 'Heart Issue', 4800, '2024-03-15');
insert into Treatments values (2018, 10, 'Pregnancy Checkup', 2000, '2024-03-18');
insert into Treatments values (2019, 1, 'Fever', 650, '2024-03-20');
insert into Treatments values (2020, 2, 'Diabetes', 1700, '2024-03-22');

select d.doc_id, d.dname, count(a.appt_id) as total_visits from Doctors d join Appointments a on d.doc_id = a.doc_id group by d.doc_id, d.dname order by total_visits desc;
-- 1. Find most consulted doctors 
select d.doc_id, d.dname, count(a.appt_id) as total_visits from Doctors d join Appointments a on d.doc_id = a.doc_id group by d.doc_id, d.dname order by total_visits desc limit 5;

-- 2. Calculate total revenue per month
select month(treatment_date) as m, sum(cost) as revenue from Treatments group by month(treatment_date) order by m;

-- 3. Identify most common diseases
select diagnosis, count(*) as common from Treatments group by diagnosis order by common desc limit 3;

-- 4. Track patient visit frequency
select p.pid, p.pname, count(a.appt_id) as visits from Patients p join Appointments a on p.pid = a.pid group by p.pid, p.pname order by visits desc;

-- 5. Analyze doctor performance 
select d.doc_id, d.dname, count(distinct a.pid) as total_patients, sum(t.cost) as revenue from Doctors d join Appointments a on d.doc_id - a.doc_id join Treatments t on a.pid = t.pid group by d.doc_id, d.dname order by revenue desc;
