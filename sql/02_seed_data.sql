-- =============================================================
-- hospital management system: sample data
-- cse 205 group project
-- =============================================================
-- done by Umme Habiba Ritu

use hospital_management_db;

-- depts
insert into departments (department_name, floor_location) values
('ENT', '2nd floor, block a'),
('Dermatology', '1st floor, block b'),
('Cardiology', '3rd floor, block a'),
('Neurology', '4th floor, block a'),
('Orthopedics', '1st floor, block c'),
('Pediatrics', '2nd floor, block b'),
('General Medicine', 'ground floor, block a'),
('Ophthalmology', '3rd floor, block b'),
('Gynecology', '2nd floor, block c'),
('Psychiatry', '4th floor, block b');

-- docs
insert into doctors (department_id, doctor_name, specialization, phone, consultation_fee) values
(1, 'Dr. Golam Muktadir', 'ENT', '01711000001', 800.00),
(1, 'Dr. Kalim Ullah', 'ENT', '01711000002', 700.00),
(2, 'Dr. Emdadul Haque', 'Dermatologist', '01711000003', 900.00),
(3, 'Dr. Rafiqul Islam', 'Cardiologist', '01711000004', 1200.00),
(4, 'Dr. Nasrin Sultana', 'Neurologist', '01711000005', 1500.00),
(5, 'Dr. Mahbubur Rahman', 'Orthopedic Surgeon', '01711000006', 1000.00),
(6, 'Dr. Sharmin Akter', 'Pediatrician', '01711000007', 600.00),
(7, 'Dr. Abdul Karim', 'General Physician', '01711000008', 500.00),
(8, 'Dr. Farzana Yasmin', 'Ophthalmologist', '01711000009', 700.00),
(9, 'Dr. Tahmina Khatun', 'Gynecologist', '01711000010', 900.00);

-- patients
insert into patients (patient_name, age, gender, contact_number, address) values
('John Smith', 30, 'male', '01712345678', 'house 12, road 5, dhanmondi, dhaka'),
('Ahnaf Mubassir Bin Muktadir', 24, 'male', '01811223344', 'mirpur 10, dhaka'),
('Fatema Tuz Zohra', 35, 'female', '01911556677', 'uttara sector 7, dhaka'),
('Niaz Rahman', 45, 'male', '01755443322', 'banani, dhaka'),
('Faria Binte Tuba', 22, 'female', '01866778899', 'gulshan 2, dhaka'),
('Ethika Adrita', 19, 'female', '01922334455', 'bashundhara r/a, dhaka'),
('Muntakim Mahmud', 52, 'male', '01744556677', 'mohammadpur, dhaka'),
('Erik Amorto Sen', 40, 'male', '01833221100', 'motijheel, dhaka'),
('Prodipto Pantho', 28, 'male', '01977880011', 'tejgaon, dhaka'),
('J.R. Uchhash', 33, 'male', '01788990022', 'malibagh, dhaka'),
('Halima Begum', 61, 'female', '01711334455', 'kafrul, dhaka'),
('Nowrin Rahman', 26, 'female', '01855667788', 'shyamoli, dhaka'),
('Nishat Subha', 31, 'female', '01966554433', 'khilgaon, dhaka'),
('Lindsey Prachi', 29, 'female', '01744332211', 'lalmatia, dhaka'),
('Zabia Rahman', 8, 'female', '01833445566', 'jatrabari, dhaka'),
('Fahad Ahmed Fiza', 37, 'male', '01922110099', 'mirpur 1, dhaka'),
('Tasnim Hossain Jerin', 24, 'female', '01711998877', 'badda, dhaka'),
('Umme Habiba Ritu', 44, 'female', '01877665544', 'khilkhet, dhaka'),
('Sania Sultana Oney', 17, 'female', '01977123456', 'rampura, dhaka');

-- meds
insert into medicines (medicine_name, unit_price, stock_quantity) values
('Napa', 2.00, 500),
('Seclo', 8.50, 200),
('Fexo', 15.00, 150),
('Monas', 9.00, 180),
('Azithrocin', 45.00, 120),
('Ace', 1.50, 400),
('Ciprocin', 12.00, 160),
('Maxpro', 14.00, 130),
('Orsaline', 10.00, 300),
('Alatrol', 4.00, 200),
('Sergel', 11.00, 170),
('Entacyd', 5.00, 220);

-- appointments
-- status: 
-- completed: 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 13, 14
-- scheduled: 12, 15, 16, 17, 19
-- cancelled: 8, 18
insert into appointments (patient_id, doctor_id, appointment_date, appointment_time, status) values
(1, 1, '2026-10-05', '09:30:00', 'completed'),
(2, 1, '2026-10-05', '10:00:00', 'completed'),
(3, 2, '2026-10-06', '09:00:00', 'completed'),
(1, 3, '2026-10-12', '11:00:00', 'completed'),
(4, 3, '2026-10-12', '12:00:00', 'completed'),
(5, 2, '2026-10-14', '10:30:00', 'completed'),
(1, 1, '2026-11-03', '09:00:00', 'completed'),
(6, 3, '2026-11-03', '11:00:00', 'cancelled'),
(7, 4, '2026-11-05', '14:00:00', 'completed'),
(8, 5, '2026-11-07', '10:00:00', 'completed'),
(9, 6, '2026-11-09', '09:00:00', 'completed'),
(10, 7, '2026-11-10', '16:00:00', 'scheduled'),
(15, 7, '2026-11-11', '10:00:00', 'completed'),
(11, 8, '2026-11-12', '11:30:00', 'completed'),
(12, 10, '2026-11-15', '10:00:00', 'scheduled'),
(13, 1, '2026-11-18', '12:00:00', 'scheduled'),
(1, 3, '2026-11-20', '10:00:00', 'scheduled'),
(14, 8, '2026-11-21', '09:30:00', 'cancelled'),
(16, 5, '2026-11-22', '15:00:00', 'scheduled');

-- prescriptions
insert into prescriptions (prescription_id, appointment_id, diagnosis, notes, prescribed_date) values
(1, 1, 'acute sinusitis', 'drink plenty of fluids; review if symptoms persist beyond 7 days', '2026-10-05'),
(2, 2, 'allergic rhinitis', 'avoid dust exposure; steam inhalation twice daily', '2026-10-05'),
(3, 3, 'otitis media', 'keep the ear dry during treatment', '2026-10-06'),
(4, 4, 'contact dermatitis', 'avoid known irritants; apply a cool compress', '2026-10-12'),
(5, 5, 'fungal skin infection', 'keep the affected area clean and dry', '2026-10-12'),
(6, 6, 'tonsillitis', 'warm saline gargles twice daily', '2026-10-14'),
(7, 7, 'common cold', 'rest and adequate hydration advised', '2026-11-03'),
(8, 9, 'hypertension', 'reduce salt intake; monitor blood pressure weekly', '2026-11-05'),
(9, 10, 'migraine', 'maintain a regular sleep schedule; limit screen time', '2026-11-07'),
(10, 11, 'lower back pain', 'physiotherapy recommended; avoid heavy lifting', '2026-11-09'),
(11, 13, 'viral fever', 'monitor temperature; ensure adequate fluid intake', '2026-11-11'),
(12, 14, 'gastritis', 'avoid spicy and oily food', '2026-11-12');

-- prescription details
-- medicine charge = the sum of quantity X unit_price.
insert into prescription_details (prescription_id, medicine_id, dosage, duration_days, quantity) values
(1, 1, '1 tablet three times daily', 5, 15),
(1, 10, '1 tablet at night', 5, 10),
(2, 10, '1 tablet at night', 5, 10),
(2, 1, '1 tablet when needed', 3, 6),
(3, 7, '1 tablet twice daily', 7, 14),
(3, 1, '1 tablet three times daily', 3, 9),
(4, 10, '1 tablet at night', 5, 10),
(4, 6, '1 tablet three times daily', 3, 9),
(5, 12, '1 tablet twice daily', 7, 14),
(5, 6, '1 tablet three times daily', 3, 9),
(6, 11, '1 tablet twice daily', 7, 14),
(6, 1, '1 tablet three times daily', 4, 12),
(7, 1, '1 tablet three times daily', 4, 12),
(7, 9, '1 sachet after each loose stool', 2, 4),
(8, 2, '1 tablet daily', 30, 30),
(8, 4, '1 tablet daily', 30, 30),
(9, 3, '1 tablet at night', 10, 10),
(9, 1, '1 tablet when needed', 5, 10),
(10, 3, '1 tablet at night', 7, 14),
(10, 12, '1 tablet twice daily', 7, 14),
(11, 1, '1 tablet three times daily', 4, 12),
(11, 9, '1 sachet twice daily', 3, 6),
(12, 8, '1 tablet daily', 14, 14),
(12, 10, '1 tablet at night', 5, 10);

-- billing
-- total_amount = consultation_charge + medicine_charge
insert into billing (appointment_id, consultation_charge, medicine_charge, total_amount, payment_status, bill_date) values
(1, 800.00, 70.00, 870.00, 'paid', '2026-10-05'),
(2, 800.00, 52.00, 852.00, 'paid', '2026-10-05'),
(3, 700.00, 186.00, 886.00, 'paid', '2026-10-06'),
(4, 900.00, 53.50, 953.50, 'paid', '2026-10-12'),
(5, 900.00, 83.50, 983.50, 'unpaid', '2026-10-12'),
(6, 700.00, 178.00, 878.00, 'paid', '2026-10-14'),
(7, 800.00, 64.00, 864.00, 'pending', '2026-11-03'),
(9, 1200.00, 525.00, 1725.00, 'paid', '2026-11-05'),
(10, 1500.00, 170.00, 1670.00, 'paid', '2026-11-07'),
(11, 1000.00, 280.00, 1280.00, 'unpaid', '2026-11-09'),
(13, 600.00, 84.00, 684.00, 'paid', '2026-11-11'),
(14, 500.00, 236.00, 736.00, 'pending', '2026-11-12');