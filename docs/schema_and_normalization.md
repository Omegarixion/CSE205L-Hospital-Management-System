# Relational Schema and Normalization (3NF)

## 1. Relational Schema

Below is the complete relational schema for `hospital_management_db`, showing primary keys (`PK`), foreign keys (`FK`), and unique constraints (`UNIQUE`):

1. **departments** (`department_id` [PK], `department_name` [UNIQUE], `floor_location`)
2. **doctors** (`doctor_id` [PK], `department_id` [FK], `doctor_name`, `specialization`, `phone` [UNIQUE], `consultation_fee`)
3. **patients** (`patient_id` [PK], `patient_name`, `age`, `gender`, `contact_number` [UNIQUE], `address`)
4. **medicines** (`medicine_id` [PK], `medicine_name` [UNIQUE], `unit_price`, `stock_quantity`)
5. **appointments** (`appointment_id` [PK], `patient_id` [FK], `doctor_id` [FK], `appointment_date`, `appointment_time`, `status`)
6. **prescriptions** (`prescription_id` [PK], `appointment_id` [FK, UNIQUE], `diagnosis`, `notes`, `prescribed_date`)
7. **prescription_details** (`prescription_id` [PK, FK], `medicine_id` [PK, FK], `dosage`, `duration_days`, `quantity`)
8. **billing** (`bill_id` [PK], `appointment_id` [FK, UNIQUE], `consultation_charge`, `medicine_charge`, `total_amount`, `payment_status`, `bill_date`)

---

## 2. Keys and Referential Integrity Rules

| Table | Primary Key | Foreign Keys | Referential Actions |
| :--- | :--- | :--- | :--- |
| `departments` | `department_id` | — | — |
| `doctors` | `doctor_id` | `department_id` $\rightarrow$ `departments(department_id)` | `ON DELETE RESTRICT ON UPDATE CASCADE` |
| `patients` | `patient_id` | — | — |
| `medicines` | `medicine_id` | — | — |
| `appointments` | `appointment_id` | `patient_id` $\rightarrow$ `patients(patient_id)`<br>`doctor_id` $\rightarrow$ `doctors(doctor_id)` | `ON DELETE RESTRICT ON UPDATE CASCADE`<br>`ON DELETE RESTRICT ON UPDATE CASCADE` |
| `prescriptions` | `prescription_id` | `appointment_id` $\rightarrow$ `appointments(appointment_id)` | `ON DELETE CASCADE ON UPDATE CASCADE` |
| `prescription_details` | `(prescription_id, medicine_id)` | `prescription_id` $\rightarrow$ `prescriptions(prescription_id)`<br>`medicine_id` $\rightarrow$ `medicines(medicine_id)` | `ON DELETE CASCADE ON UPDATE CASCADE`<br>`ON DELETE RESTRICT ON UPDATE CASCADE` |
| `billing` | `bill_id` | `appointment_id` $\rightarrow$ `appointments(appointment_id)` | `ON DELETE RESTRICT ON UPDATE CASCADE` |

---

## 3. Normalization Breakdown (Up to 3NF)

### First Normal Form (1NF)
A table satisfies 1NF when every column contains atomic (single) values, there are no repeating groups, and each row is uniquely identified by a primary key.

* **How we applied 1NF:** Instead of adding repeating columns like `medicine_1`, `medicine_2`, and `medicine_3` inside `prescriptions` (or cramming multiple medicine names into a single comma-separated text field), we separated prescribed medicines into `prescription_details`. Each medicine in a prescription gets its own row, and every table has a defined primary key.

---

### Second Normal Form (2NF)
A table satisfies 2NF when it is already in 1NF and no non-key column depends on only part of a composite primary key (no partial dependencies).

* **Single-Key Tables:** Seven of our eight tables (`departments`, `doctors`, `patients`, `medicines`, `appointments`, `prescriptions`, and `billing`) have single-column primary keys, so partial dependencies are impossible and they satisfy 2NF automatically.
* **Composite-Key Table (`prescription_details`):** The primary key is `(prescription_id, medicine_id)`. The remaining attributes (`dosage`, `duration_days`, and `quantity`) describe how much of a specific medicine was given on a specific prescription, so they depend on the full composite key. Attributes that depend only on `medicine_id` (`medicine_name`, `unit_price`, and `stock_quantity`) are separated into the `medicines` table rather than repeated here.

---

### Third Normal Form (3NF)
A table satisfies 3NF when it is in 2NF and no non-key column depends transitively on the primary key through another non-key column.

* **Departments vs. Doctors:** `floor_location` depends on `department_id`, not on `doctor_id`. Keeping `floor_location` in `departments` prevents repeating the same floor location across every doctor assigned to that department and avoids update anomalies if a department relocates.
* **Patients and Doctors vs. Appointments:** `appointments` stores only `patient_id` and `doctor_id` instead of copying `patient_name`, `contact_number`, `address`, or `consultation_fee` into every booking row. Updating a patient's phone number or a doctor's fee only requires changing one row in `patients` or `doctors`.
* **Medicines vs. Prescription Details:** `prescription_details` stores `medicine_id` and `quantity` rather than copying `unit_price` into every line item, ensuring medicine prices are maintained in one place inside `medicines`.