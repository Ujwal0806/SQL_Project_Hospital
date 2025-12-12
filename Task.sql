-- 1. Write a query in SQL to obtain the name of the physicians with department who are yet to be affiliated
select p.name,d.name
from affiliated_with aw
inner join physician p on p.employeeid = aw.physician
inner join department d on d.department_id =  aw.department
where aw.primaryaffiliation = 'f';

-- 2. Write a query in SQL to obtain the name of the patients with their physicians by whom they got their preliminary treatment
select pt.name as Patient_name , py.name as Physician_name
from patient pt 
inner join physician py on py.employeeid = pt.pcp;

-- 3. Write a query in SQL to find the name of the patients and the number of physicians they have taken appointment 
select p.name as patient_name, count(distinct(a.physician)) as no_of_Physicians
from appointment a
inner join patient p on a.patient = p.ssn
group by a.patient;

-- 4. Write a query in SQL to count number of unique patients who got an appointment for examination room C
select count(distinct(patient)) as unique_patient_count
from appointment
where examinationroom = 'C';

-- 5. Write a query in SQL to find the name of the patients and the number of the room where they have to go for their treatment
select p.name as Name_of_Patient, s.roomnumber as Room_Number
from patient p
inner join stay s on s.patient = p.ssn;

-- 6. Write a query in SQL to find the name of the nurses and the room scheduled, where they will assist the physicians.
select distinct n.name as Nurse_name, s.roomnumber as Room_scheduled
from undergoes u
join nurse n on n.employeeid = u.ingnurse
join stay s on s.stayid = u.stay;

-- 7. Write a query in SQL to find the name of the patients who taken the appointment on the 25th of April at 10 am, 
-- and also display their physician, assisting nurses and room no.
select p.name as Patient_name, py.name as Physician_name, n.name as Nurse_name, a.examinationroom as Room_NO, a.start_dt as DATE_
from appointment a
inner join patient p on p.ssn = a.patient
inner join physician py on py.employeeid = a.physician
inner join nurse n on n.employeeid = a.prepnurse
where a.start_dt = '25/4/2008';

-- 8. Write a query in SQL to find the name of patients and their physicians who does not require any assistance of a nurse
select distinct Patient_name,Physician_name
from (select p.name as Patient_name, py.name as Physician_name
from appointment a
join patient p on a.patient =p.ssn
join physician py on a.physician =py.employeeid
where a.prepnurse is null
union
select p.name as Patient_name, py.name as Physician_name
from undergoes u
inner join patient p on p.ssn = u.patient
join physician py on py.employeeid = u.physicianassist
where u.ingnurse is null) s1;

-- 9. Write a query in SQL to find the name of the patients, their treating physicians and medication
select p.name as Patient_name, py.name as treating_physician, m.name as medication_name, pre.dose as Dose
from prescribes pre 
join patient p on p.ssn = pre.patient
join physician py on py.employeeid = pre.physician
join medication m on m.code = pre.medication;

-- 10. Write a query in SQL to find the name of the patients who taken an advanced appointment, and also display their physicians and medication
select p.name as Patient_name, py.name as Physician_name, m.name as Medication_name, pre.dose as dose
from prescribes pre
join patient p on p.ssn = pre.patient
join physician py on py.employeeid = pre.physician
join medication m on m.code = pre.medication
where pre.appointment is not null;

-- 11. Write a query in SQL to count the number of available rooms for each block in each floor
select blockfloor,blockcode, count(*) as No_of_Rooms_available
from room
where unavailable = 'f'
group by blockfloor,blockcode;

-- 12. Write a query in SQL to find out the floor where the minimum no of rooms are available
select blockfloor, count(*) as available_rooms
from room
where unavailable = 'f'
group by blockfloor
order by available_rooms;

-- 13. Write a query in SQL to obtain the name of the patients, their block, floor, and room number where they are admitted
select p.name as Patient_Name, r.blockfloor as Floor, r.blockcode as BlockCode, r.roomnumber as Room_no
from stay s
join patient p on p.ssn = s.patient
join room r on r.roomnumber = s.roomnumber;

-- 14. Write a query in SQL to obtain the name and position of all physicians 
-- who completed a medical procedure with certification after the date of expiration of their certificate.
select distinct py.name as Physician_Name, py.position as Position
from undergoes u
join physician py on py.employeeid = u.physicianassist 
join trained_in ti on ti.treatment = u.procedure_id and ti.physician = u.physicianassist
where str_to_date(u.date,'%d/%m/%Y') > str_to_date(ti.certificationexpires,'%d/%m/%Y');

-- 15. Write a query in SQL to obtain the name of all those physicians who completed a 
-- medical procedure with certification after the date of expiration of their certificate, their 
-- position, procedure they have done, date of procedure, name of the patient on which the 
-- procedure had been applied and the date when the certification expired.
select distinct py.name as Physician_Name, py.position as Position, pr.name as Procedure_name, u.date as Date_of_Procedure, p.name as Patient_Name, 
ti.certificationexpires as Date_of_certificationExpire
from undergoes u
join physician py on py.employeeid = u.physicianassist 
join trained_in ti on ti.treatment = u.procedure_id and ti.physician = u.physicianassist
join patient p on p.ssn = u.patient
join procedures pr on pr.code = u.procedure_id
where str_to_date(u.date,'%d/%m/%Y') > str_to_date(ti.certificationexpires,'%d/%m/%Y');