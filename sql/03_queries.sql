-- hospital management system: sql queries
-- cse 205 group project
-- Done by Ahnaf Mubassir

use hospital_management_db;

-- 1. select consultation fee >= 800
select doctor_id, doctor_name, specialization, consultation_fee
from doctors
where consultation_fee >= 800.00
order by consultation_fee desc;

-- 2. select patients living in mirpur or dhanmondi
select patient_id, patient_name, age, gender, contact_number, address
from patients
where address like '%mirpur%' or address like '%dhanmondi%'
order by patient_name asc;

-- 3. select stock between 100 and 180
select medicine_id, medicine_name, unit_price, stock_quantity
from medicines
where stock_quantity between 100 and 180
order by stock_quantity asc;

-- 4. aggregate; overall billing summary
select
    count(bill_id) as total_bills,
    sum(total_amount) as total_revenue,
    round(avg(total_amount), 2) as average_bill,
    min(total_amount) as lowest_bill,
    max(total_amount) as highest_bill
from billing;

-- 5. group highest number of appointments
select
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    count(a.appointment_id) as total_appointments
from doctors d
left join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.doctor_name, d.specialization
order by total_appointments desc;

-- 6. group doctors with more than 2 appointments
select
    d.doctor_name,
    d.specialization,
    count(a.appointment_id) as appointment_count
from doctors d
inner join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.doctor_name, d.specialization
having count(a.appointment_id) > 2
order by appointment_count desc;

-- 7. group payment status above 1000
select
    payment_status,
    count(bill_id) as total_invoices,
    sum(total_amount) as status_total
from billing
group by payment_status
having sum(total_amount) > 1000.00;

-- 8. inner join
select
    p.patient_name,
    a.appointment_id,
    a.appointment_date,
    a.appointment_time,
    a.status,
    d.doctor_name,
    d.specialization
from patients p
inner join appointments a on p.patient_id = a.patient_id
inner join doctors d on a.doctor_id = d.doctor_id
where p.patient_name = 'John Smith'
order by a.appointment_date asc;

-- 9. left join
select
    dept.department_id,
    dept.department_name,
    dept.floor_location,
    doc.doctor_name,
    doc.specialization,
    doc.consultation_fee
from departments dept
left join doctors doc on dept.department_id = doc.department_id
order by dept.department_id asc;

-- 10. right join
select
    p.patient_id,
    p.patient_name,
    count(a.appointment_id) as visit_count
from appointments a
right join patients p on a.patient_id = p.patient_id
group by p.patient_id, p.patient_name
order by visit_count asc, p.patient_name asc;

-- 11. multi-table join
select
    p.patient_name,
    d.doctor_name,
    pr.diagnosis,
    m.medicine_name,
    pd.dosage,
    pd.duration_days,
    pd.quantity,
    (pd.quantity * m.unit_price) as line_cost
from prescriptions pr
inner join appointments a on pr.appointment_id = a.appointment_id
inner join patients p on a.patient_id = p.patient_id
inner join doctors d on a.doctor_id = d.doctor_id
inner join prescription_details pd on pr.prescription_id = pd.prescription_id
inner join medicines m on pd.medicine_id = m.medicine_id
order by pr.prescription_id asc, m.medicine_name asc;

-- 12. multi-table join total billing amounts per patient
select
    p.patient_id,
    p.patient_name,
    count(b.bill_id) as billed_visits,
    sum(b.consultation_charge) as total_consultation,
    sum(b.medicine_charge) as total_medicine,
    sum(b.total_amount) as total_billed
from patients p
inner join appointments a on p.patient_id = a.patient_id
inner join billing b on a.appointment_id = b.appointment_id
group by p.patient_id, p.patient_name
order by total_billed desc;

-- 13. something something more than average
select doctor_name, specialization, consultation_fee
from doctors
where consultation_fee > (
    select avg(consultation_fee) from doctors
)
order by consultation_fee desc;

-- 14. patients with unpaid or pending bills
select patient_id, patient_name, contact_number
from patients
where patient_id in (
    select a.patient_id
    from appointments a
    inner join billing b on a.appointment_id = b.appointment_id
    where b.payment_status in ('unpaid', 'pending')
);

-- 15. unprescribed meds
select medicine_id, medicine_name, unit_price, stock_quantity
from medicines m
where not exists (
    select 1
    from prescription_details pd
    where pd.medicine_id = m.medicine_id
);

-- 16. insert operation: temp patient
insert into patients (patient_name, age, gender, contact_number, address)
values ('Tanvir Ahmed', 27, 'male', '01799887766', 'uttara sector 11, dhaka');

insert into appointments (patient_id, doctor_id, appointment_date, appointment_time, status)
values (last_insert_id(), 1, '2026-11-25', '11:00:00', 'scheduled');

-- 17. update operation: John Smith paid
update billing
set payment_status = 'paid'
where appointment_id = 7 and payment_status = 'pending';

-- verify the update
select * from billing where appointment_id = 7;

-- 18. delete operation: temp patient
-- delete from appointments
-- where patient_id = (select patient_id from patients where contact_number = '01799887766');

-- delete from patients
-- where contact_number = '01799887766';