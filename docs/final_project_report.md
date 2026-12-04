# CSE 205: Database Management Systems — Group Project Report
## Project Title: Hospital Management System

---

## 1. Project Title and Group Information
* **Project Title:** Hospital Management System (`hospital_management_db`)
* **Course:** CSE 205 (Database Management Systems)
* **Group:** Group 2
* **Database Platform:** MySQL 8.0+ (InnoDB)
* **University:** University of Development Alternative (UODA)

| Student Name | Student ID | Role |
| :--- | :--- | :--- |
| Ahnaf Mubassir Bin Muktadir | 261075 | SQL queries, views, indexing, transactions, and GitHub setup |
| Umme Habiba | 251038 | Database schema design and sample data |
| Sania Sultana Oney | 261030 | ER diagram, normalization analysis, and project report |

---

## 2. Project Introduction and Overview
Every day, a hospital deals with overlapping records across its reception desk, doctor chambers, pharmacy, and billing counter. Managing all of that on paper or in separate spreadsheets makes it easy to double-book slots, lose track of a patient's past visits, or miscalculate pharmacy totals.

For our CSE 205 group project, we built a relational MySQL database (`hospital_management_db`) to keep these operations connected in one place. The database uses eight tables: `departments`, `doctors`, `patients`, `medicines`, `appointments`, `prescriptions`, `prescription_details`, and `billing`. Together, they follow a patient's visit from booking an appointment to receiving a diagnosis, getting prescribed medicines, and paying the final bill.

---

## 3. Project Objectives
1. Keep records for hospital departments, doctors, patients, and pharmacy medicines organized in a single database.
2. Track patient appointments along with dates, time slots, and visit status.
3. Connect completed appointments to medical prescriptions and itemized medicine lists.
4. Calculate consultation fees and medicine charges accurately for every visit.
5. Prevent duplicate or broken records using primary keys, foreign keys, check constraints, and 3NF normalization.

---

## 4. Functional Requirements
Following the Group 2 project requirements, our database supports these core tasks:
1. Store patient details including patient ID, name, age, gender, contact number, and address.
2. Maintain hospital department records and floor locations.
3. Store doctor profiles along with their specializations, fees, and assigned departments.
4. Manage patient appointments with doctors.
5. Track appointment dates, times, and status (`scheduled`, `completed`, or `cancelled`).
6. Store diagnosis notes and prescription records for completed visits.
7. Maintain pharmacy medicine stock and itemized prescription details.
8. Generate patient bills combining consultation and medicine charges.
9. Look up complete appointment histories for individual patients.
10. Find out which doctors have the most appointments.
11. Calculate total billing amounts per patient.
12. List doctors grouped by their departments.

---

## 5. Entity-Relationship (ER) Diagram

![Hospital Management System ER Diagram](../diagrams/er_diagram.png)

### How the Tables Connect
* **Departments and Doctors (1:N):** Each department can have several doctors, while every doctor belongs to one department.
* **Patients and Appointments (1:N):** A patient can book multiple appointments over time, and each appointment belongs to one patient.
* **Doctors and Appointments (1:N):** A doctor can handle many appointments, and each appointment is assigned to one doctor.
* **Appointments and Prescriptions (1:1):** A completed appointment gets at most one prescription, which we enforced by putting a `UNIQUE` constraint on `appointment_id`.
* **Appointments and Billing (1:1):** Each appointment has at most one bill, also enforced with a `UNIQUE` constraint on `appointment_id`.
* **Prescriptions and Medicines (M:N):** One prescription can list multiple medicines, and the same medicine can appear on many prescriptions. We used the `prescription_details` junction table to handle this many-to-many link cleanly.

---

## 6. Relational Schema
1. **departments** (`department_id` [PK], `department_name` [UNIQUE], `floor_location`)
2. **doctors** (`doctor_id` [PK], `department_id` [FK], `doctor_name`, `specialization`, `phone` [UNIQUE], `consultation_fee`)
3. **patients** (`patient_id` [PK], `patient_name`, `age`, `gender`, `contact_number` [UNIQUE], `address`)
4. **medicines** (`medicine_id` [PK], `medicine_name` [UNIQUE], `unit_price`, `stock_quantity`)
5. **appointments** (`appointment_id` [PK], `patient_id` [FK], `doctor_id` [FK], `appointment_date`, `appointment_time`, `status`)
6. **prescriptions** (`prescription_id` [PK], `appointment_id` [FK, UNIQUE], `diagnosis`, `notes`, `prescribed_date`)
7. **prescription_details** (`prescription_id` [PK, FK], `medicine_id` [PK, FK], `dosage`, `duration_days`, `quantity`)
8. **billing** (`bill_id` [PK], `appointment_id` [FK, UNIQUE], `consultation_charge`, `medicine_charge`, `total_amount`, `payment_status`, `bill_date`)

---

## 7. Primary Keys and Foreign Keys

### Primary Keys
Seven of our tables use an `AUTO_INCREMENT` integer primary key (`department_id`, `doctor_id`, `patient_id`, `medicine_id`, `appointment_id`, `prescription_id`, `bill_id`). The only exception is `prescription_details`, which uses a composite primary key `(prescription_id, medicine_id)` so the same medicine cannot be listed twice on the same prescription.

### Foreign Keys and Referential Integrity
* **ON DELETE RESTRICT:** Applied to `doctors.department_id`, `appointments.patient_id`, `appointments.doctor_id`, `prescription_details.medicine_id`, and `billing.appointment_id`. This stops someone from accidentally deleting a department, doctor, patient, medicine, or appointment that already has linked records.
* **ON DELETE CASCADE:** Applied to `prescriptions.appointment_id` and `prescription_details.prescription_id` so deleting a prescription automatically cleans up its medicine line items.
* **ON UPDATE CASCADE:** Applied across all foreign keys so ID updates propagate cleanly to child tables.

---

## 8. Normalization (Up to 3NF)

### First Normal Form (1NF)
To keep every column atomic and avoid repeating groups, we did not add columns like `medicine_1`, `medicine_2`, or `medicine_3` inside `prescriptions`. Instead, each prescribed medicine goes into its own row in `prescription_details`, and every table has a clear primary key.

### Second Normal Form (2NF)
Seven of our tables have single-column primary keys, so they naturally satisfy 2NF without any partial dependencies. In `prescription_details`, the composite key is `(prescription_id, medicine_id)`, and the remaining columns (`dosage`, `duration_days`, `quantity`) depend on both keys together. General medicine info that depends only on `medicine_id` (`medicine_name`, `unit_price`, `stock_quantity`) lives in the `medicines` table instead.

### Third Normal Form (3NF)
We removed transitive dependencies so non-key columns only depend on their table's primary key:
* `floor_location` belongs to `department_id`, not `doctor_id`, so keeping it in `departments` avoids repeating the same floor number on every doctor row.
* `appointments` only references `patient_id` and `doctor_id` rather than copying patient addresses or consultation fees into every appointment.
* `prescription_details` stores `medicine_id` and `quantity` instead of duplicating `unit_price`, meaning a price change only needs to be updated once in `medicines`.

---

## 9. Database Implementation Details
We built all eight tables in MySQL using the `InnoDB` engine so foreign key checks and transactions work properly.

* **Unique Constraints:** Added to `department_name`, `doctors.phone`, `patients.contact_number`, `medicine_name`, `prescriptions.appointment_id`, and `billing.appointment_id` to prevent duplicate entries.
* **Check Constraints:** Added to enforce valid numbers (`age > 0`, `consultation_fee >= 0`, `unit_price > 0`, `stock_quantity >= 0`, `duration_days > 0`, and `quantity > 0`).
* **Enums and Defaults:** Used lowercase `ENUM` fields for `gender` (`male`, `female`, `other`), appointment `status` (`scheduled`, `completed`, `cancelled`), and `payment_status` (`paid`, `unpaid`, `pending`).
* **Sample Data:** Loaded 10 departments, 10 doctors, 19 patients (including `John Smith` at `patient_id = 1`), 12 medicines, 19 appointments, 12 prescriptions, 24 prescription detail items, and 12 bills.

---

## 10. SQL Queries and Outputs

### 1. Filtering and Sorting (`WHERE`, `ORDER BY`, `LIKE`, `BETWEEN`)

**Query 1:** Doctors with a consultation fee of 800 BDT or higher
```sql
select doctor_id, doctor_name, specialization, consultation_fee
from doctors
where consultation_fee >= 800.00
order by consultation_fee desc;
```
![Query 1 Output](screenshots/q01_where_order_doctors.png)

**Query 2:** Patients living in Mirpur or Dhanmondi
```sql
select patient_id, patient_name, age, gender, contact_number, address
from patients
where address like '%mirpur%' or address like '%dhanmondi%'
order by patient_name asc;
```
![Query 2 Output](screenshots/q02_like_patients_area.png)

**Query 3:** Medicines with stock between 100 and 180
```sql
select medicine_id, medicine_name, unit_price, stock_quantity
from medicines
where stock_quantity between 100 and 180
order by stock_quantity asc;
```
![Query 3 Output](screenshots/q03_between_medicines_stock.png)

---

### 2. Aggregate Functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)

**Query 4:** Overall hospital billing summary
```sql
select
    count(bill_id) as total_bills,
    sum(total_amount) as total_revenue,
    round(avg(total_amount), 2) as average_bill,
    min(total_amount) as lowest_bill,
    max(total_amount) as highest_bill
from billing;
```
![Query 4 Output](screenshots/q04_aggregates_billing.png)

---

### 3. Grouping (`GROUP BY`, `HAVING`)

**Query 5:** Total appointments per doctor
```sql
select
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    count(a.appointment_id) as total_appointments
from doctors d
left join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.doctor_name, d.specialization
order by total_appointments desc;
```
![Query 5 Output](screenshots/q05_groupby_doctor_workload.png)

**Query 6:** Doctors with more than 2 appointments
```sql
select
    d.doctor_name,
    d.specialization,
    count(a.appointment_id) as appointment_count
from doctors d
inner join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.doctor_name, d.specialization
having count(a.appointment_id) > 2
order by appointment_count desc;
```
![Query 6 Output](screenshots/q06_having_top_doctors.png)

**Query 7:** Billing totals grouped by payment status above 1000 BDT
```sql
select
    payment_status,
    count(bill_id) as total_invoices,
    sum(total_amount) as status_total
from billing
group by payment_status
having sum(total_amount) > 1000.00;
```
![Query 7 Output](screenshots/q07_having_payment_status.png)

---

### 4. Joins (`INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`)

**Query 8:** Appointment history for `John Smith` (`INNER JOIN`)
```sql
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
```
![Query 8 Output](screenshots/q08_inner_join_john_smith.png)

**Query 9:** Department-wise doctor assignments (`LEFT JOIN` showing `Psychiatry` with `NULL`)
```sql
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
```
![Query 9 Output](screenshots/q09_left_join_departments.png)

**Query 10:** All patients and visit counts (`RIGHT JOIN` showing 0-visit patients)
```sql
select
    p.patient_id,
    p.patient_name,
    count(a.appointment_id) as visit_count
from appointments a
right join patients p on a.patient_id = p.patient_id
group by p.patient_id, p.patient_name
order by visit_count asc, p.patient_name asc;
```
![Query 10 Output](screenshots/q10_right_join_patients.png)

**Query 11:** 6-table `JOIN` prescription breakdown with line-item medicine cost
```sql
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
```
![Query 11 Output](screenshots/q11_multijoin_prescriptions.png)

**Query 12:** Total billing amounts per patient
```sql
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
```
![Query 12 Output](screenshots/q12_multijoin_patient_totals.png)

---

### 5. Subqueries

**Query 13:** Doctors charging above the average consultation fee
```sql
select doctor_name, specialization, consultation_fee
from doctors
where consultation_fee > (
    select avg(consultation_fee) from doctors
)
order by consultation_fee desc;
```
![Query 13 Output](screenshots/q13_subquery_above_avg_fee.png)

**Query 14:** Patients with unpaid or pending bills
```sql
select patient_id, patient_name, contact_number
from patients
where patient_id in (
    select a.patient_id
    from appointments a
    inner join billing b on a.appointment_id = b.appointment_id
    where b.payment_status in ('unpaid', 'pending')
);
```
![Query 14 Output](screenshots/q14_subquery_unpaid_patients.png)

**Query 15:** Medicines not yet prescribed (`NOT EXISTS`)
```sql
select medicine_id, medicine_name, unit_price, stock_quantity
from medicines m
where not exists (
    select 1
    from prescription_details pd
    where pd.medicine_id = m.medicine_id
);
```
![Query 15 Output](screenshots/q15_subquery_unused_medicines.png)

---

### 6. Data Modification (`INSERT`, `UPDATE`, `DELETE`)

**Query 16:** Inserting a new walk-in patient (`Tanvir Ahmed`) and appointment
```sql
insert into patients (patient_name, age, gender, contact_number, address)
values ('Tanvir Ahmed', 27, 'male', '01799887766', 'uttara sector 11, dhaka');

insert into appointments (patient_id, doctor_id, appointment_date, appointment_time, status)
values (last_insert_id(), 1, '2026-11-25', '11:00:00', 'scheduled');
```
![Query 16 Appointment Output](screenshots/q16_dml_insert_walkin_apt.png)
![Query 16 Patient List Output](screenshots/q16_dml_insert_walkin_list.png)

**Query 17:** Updating `John Smith`'s pending bill (`appointment_id = 7`) to `paid`
```sql
update billing
set payment_status = 'paid'
where appointment_id = 7 and payment_status = 'pending';
```

**Query 18:** Deleting the temporary walk-in test appointment and patient
```sql
delete from appointments
where patient_id = (select patient_id from patients where contact_number = '01799887766');

delete from patients
where contact_number = '01799887766';
```

---

## 11. Views, Indexing, and Transactions

### Views
* **`vw_patient_billing_summary`** pulls together `billing`, `appointments`, `patients`, `doctors`, and `departments` so anyone at the billing desk can check full invoice details with a simple `SELECT`:
  ```sql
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
  ```
* **`vw_doctor_appointment_schedule`** combines `appointments`, `doctors`, `departments`, and `patients` to show upcoming appointments alongside department floor locations:
  ```sql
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
  ```

### Index
* **`idx_appointments_date_status`** is added on `(appointment_date, status)` in `appointments` to speed up daily lookups for scheduled or completed visits:
  ```sql
  create index idx_appointments_date_status
  on appointments (appointment_date, status);
  ```

### Transactions (`COMMIT` and `ROLLBACK`)
* **Rollback Test:** We modified `bill_id = 1` and subtracted medicine stock inside a `START TRANSACTION` block, then ran `ROLLBACK` to verify that `InnoDB` cleanly restores the original values (`870.00`, `paid`).
* **Commit Test:** We updated `appointment_id = 17` for `John Smith` to `completed` and inserted his new bill (`900.00`, `paid`) together using `COMMIT` so both changes save as one unit.

---

## 12. Screenshots of Database Operations

### Populated Base Tables
* **Departments:**
  ![Departments Table](screenshots/depts.png)
* **Doctors:**
  ![Doctors Table](screenshots/docs.png)
* **Patients:**
  ![Patients Table](screenshots/patients.png)
* **Medicines:**
  ![Medicines Table](screenshots/meds.png)
* **Appointments:**
  ![Appointments Table](screenshots/apt.png)
* **Prescriptions:**
  ![Prescriptions Table](screenshots/pres.png)
* **Prescription Details:**
  ![Prescription Details Table](screenshots/pres_deets.png)
* **Billing:**
  ![Billing Table](screenshots/bills.png)

### Views, Index, and Transaction Verification
* **Patient Billing Summary View (`vw_patient_billing_summary`):**
  ![Billing Summary View](screenshots/adv01_view_billing_summary.png)
* **Doctor Appointment Schedule View (`vw_doctor_appointment_schedule`):**
  ![Doctor Schedule View](screenshots/adv02_view_doctor_schedule.png)
* **Composite Index on Appointments (`idx_appointments_date_status`):**
  ![Appointments Index](screenshots/adv03_index_appointments.png)
* **Transaction Rollback Verification (Temporary Uncommitted State vs. Restored Original State):**
  ![Transaction Rollback Output](screenshots/adv04_transaction_rollback_output.png)
  ![Before Rollback](screenshots/adv04_transaction_rollback_table.png)
  ![After Rollback](screenshots/adv04_transaction_rollback_table_2.png)
* **Transaction Commit Verification (Appointment 17 Completed & Billed):**
  ![Transaction Commit Output](screenshots/adv05_transaction_commit_output.png)
  ![Committed Record](screenshots/adv05_transaction_commit_table.png)

---

## 13. Conclusion
Building this Hospital Management System gave us hands-on practice turning real hospital workflows into a clean, normalized MySQL database. With eight 3NF tables, proper foreign key rules, 18 working queries, views, indexing, and transaction controls, the database keeps patient visits, prescriptions, and billing accurate without duplicate data.