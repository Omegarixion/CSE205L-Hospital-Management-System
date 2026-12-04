-- hospital management system: views, index, and transactions
-- cse 205 group project
-- Done by Ahnaf Mubassir

use hospital_management_db;

-- views

-- patient billing summary with doctor and department info
create or replace view vw_patient_billing_summary as
select
    b.bill_id,
    b.bill_date,
    p.patient_id,
    p.patient_name,
    p.contact_number,
    d.doctor_name,
    dept.department_name,
    b.consultation_charge,
    b.medicine_charge,
    b.total_amount,
    b.payment_status
from billing b
inner join appointments a on b.appointment_id = a.appointment_id
inner join patients p on a.patient_id = p.patient_id
inner join doctors d on a.doctor_id = d.doctor_id
inner join departments dept on d.department_id = dept.department_id;

-- check billing summary view
select * from vw_patient_billing_summary
order by bill_date desc;

-- doctor schedule view with floor location
create or replace view vw_doctor_appointment_schedule as
select
    a.appointment_id,
    a.appointment_date,
    a.appointment_time,
    a.status,
    d.doctor_name,
    dept.department_name,
    dept.floor_location,
    p.patient_name,
    p.age as patient_age
from appointments a
inner join doctors d on a.doctor_id = d.doctor_id
inner join departments dept on d.department_id = dept.department_id
inner join patients p on a.patient_id = p.patient_id;

-- check upcoming scheduled appointments
select * from vw_doctor_appointment_schedule
where status = 'scheduled'
order by appointment_date asc, appointment_time asc;


-- index

-- speed up searches filtering by appointment date and status
create index idx_appointments_date_status
on appointments (appointment_date, status);

-- verify index
show index from appointments;


-- transactions

-- test rollback: undo accidental changes to bill 1 and medicine stock
start transaction;

update billing
set total_amount = 99999.00, payment_status = 'unpaid'
where bill_id = 1;

update medicines
set stock_quantity = stock_quantity - 50
where medicine_id = 1;

-- see temporary values before rollback
select bill_id, total_amount, payment_status from billing where bill_id = 1;

rollback;

-- confirm bill 1 went back to normal (870.00, paid)
select bill_id, total_amount, payment_status from billing where bill_id = 1;


-- test commit: complete appointment 17 for John Smith and add his bill
start transaction;

update appointments
set status = 'completed'
where appointment_id = 17;

insert into billing (appointment_id, consultation_charge, medicine_charge, total_amount, payment_status, bill_date)
values (17, 900.00, 0.00, 900.00, 'paid', '2026-11-20');

commit;

-- confirm saved changes
select a.appointment_id, p.patient_name, a.status, b.total_amount, b.payment_status
from appointments a
inner join patients p on a.patient_id = p.patient_id
inner join billing b on a.appointment_id = b.appointment_id
where a.appointment_id = 17;