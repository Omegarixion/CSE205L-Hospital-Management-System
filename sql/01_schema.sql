-- =============================================================
-- hospital management system: database schema
-- cse 205 group project
-- =============================================================
-- DOne by Umme Habiba

create database if not exists hospital_management_db;
use hospital_management_db;

-- departments list
create table departments (
    department_id int auto_increment primary key,
    department_name varchar(100) not null unique,
    floor_location varchar(50) not null
) engine=innodb;

-- doctors, dept, number and fee
create table doctors (
    doctor_id int auto_increment primary key,
    department_id int not null,
    doctor_name varchar(100) not null,
    specialization varchar(100) not null,
    phone varchar(20) not null unique,
    consultation_fee decimal(10, 2) not null check (consultation_fee >= 0),
    constraint fk_doctor_department foreign key (department_id)
        references departments(department_id)
        on update cascade
        on delete restrict
) engine=innodb;

-- patients name, age, gender, number
create table patients (
    patient_id int auto_increment primary key,
    patient_name varchar(100) not null,
    age int not null check (age > 0),
    gender enum('male', 'female', 'other') not null,
    contact_number varchar(20) not null unique,
    address varchar(255) not null
) engine=innodb;

-- meds, price, stock
create table medicines (
    medicine_id int auto_increment primary key,
    medicine_name varchar(100) not null unique,
    unit_price decimal(10, 2) not null check (unit_price > 0),
    stock_quantity int not null default 0 check (stock_quantity >= 0)
) engine=innodb;

-- appointments with names linking iwth patient and doc, status, and time 
create table appointments (
    appointment_id int auto_increment primary key,
    patient_id int not null,
    doctor_id int not null,
    appointment_date date not null,
    appointment_time time not null,
    status enum('scheduled', 'completed', 'cancelled') not null default 'scheduled',
    constraint fk_appointment_patient foreign key (patient_id)
        references patients(patient_id)
        on update cascade
        on delete restrict,
    constraint fk_appointment_doctor foreign key (doctor_id)
        references doctors(doctor_id)
        on update cascade
        on delete restrict
) engine=innodb;

-- prescriptions thingy
create table prescriptions (
    prescription_id int auto_increment primary key,
    appointment_id int not null unique,
    diagnosis varchar(255) not null,
    notes text,
    prescribed_date date not null,
    constraint fk_prescription_appointment foreign key (appointment_id)
        references appointments(appointment_id)
        on update cascade
        on delete cascade
) engine=innodb;

-- prescription details
create table prescription_details (
    prescription_id int not null,
    medicine_id int not null,
    dosage varchar(50) not null,
    duration_days int not null check (duration_days > 0),
    quantity int not null check (quantity > 0),
    primary key (prescription_id, medicine_id),
    constraint fk_detail_prescription foreign key (prescription_id)
        references prescriptions(prescription_id)
        on update cascade
        on delete cascade,
    constraint fk_detail_medicine foreign key (medicine_id)
        references medicines(medicine_id)
        on update cascade
        on delete restrict
) engine=innodb;

-- money
create table billing (
    bill_id int auto_increment primary key,
    appointment_id int not null unique,
    consultation_charge decimal(10, 2) not null check (consultation_charge >= 0),
    medicine_charge decimal(10, 2) not null default 0.00 check (medicine_charge >= 0),
    total_amount decimal(10, 2) not null check (total_amount >= 0),
    payment_status enum('paid', 'unpaid', 'pending') not null default 'unpaid',
    bill_date date not null,
    constraint fk_billing_appointment foreign key (appointment_id)
        references appointments(appointment_id)
        on update cascade
        on delete restrict
) engine=innodb;
