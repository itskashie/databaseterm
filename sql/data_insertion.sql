-- Populating the database with sample data (30-50 records total)
-- Using Pakistani Names for Staff and Patients

-- 1. Branches (5 records)
INSERT INTO Branches (BranchName, Location, Contact) VALUES
('Jinnah Memorial Hospital', 'G.T. Road, Lahore', '042-35870001'),
('Iqbal Heights Clinic', 'Gulberg III, Lahore', '042-35870002'),
('Shaukat General Center', 'Johar Town, Lahore', '042-35870003'),
('Anarkali Health Unit', 'Old City, Lahore', '042-35870004'),
('Allama Medical Store', 'Garden Town, Lahore', '042-35870005');

-- 2. Departments (5 records)
INSERT INTO Departments (DeptName, BranchID) VALUES
('Cardiology', 1),
('Pediatrics', 2),
('Pharmacy', 3),
('General Medicine', 1),
('Neurology', 2);

-- 3. Staff (10 records)
INSERT INTO Staff (FullName, UserRole, Salary, DeptID) VALUES
('Dr. Ahmed Hassan', 'Doctor', 150000, 1),
('Dr. Fatima Zahra', 'Doctor', 140000, 2),
('Dr. Usman Malik', 'Doctor', 160000, 5),
('Dr. Ayesha Khan', 'Doctor', 145000, 4),
('Dr. Salman Sheikh', 'Doctor', 155000, 1),
('Nurse Zainab', 'Nurse', 50000, 1),
('Nurse Bilal', 'Nurse', 48000, 2),
('Pharmacist Hamza', 'Pharmacist', 60000, 3),
('Admin Rashid', 'Admin', 45000, 1),
('Pharmacist Hina', 'Pharmacist', 62000, 3);

-- 4. Doctors (5 records)
INSERT INTO Doctors (DoctorID, Specialization, LicenseNumber) VALUES
(1, 'Cardiologist', 'PMDC-1001'),
(2, 'Pediatrician', 'PMDC-1002'),
(3, 'Neurologist', 'PMDC-1003'),
(4, 'General Physician', 'PMDC-1004'),
(5, 'Cardiologist Specialist', 'PMDC-1005');

-- 5. Patients (10 records)
INSERT INTO Patients (FirstName, LastName, DOB, Gender, Address, Contact) VALUES
('Ali', 'Raza', '1985-05-15', 'Male', 'Model Town, Lahore', '0300-1110001'),
('Sana', 'Saeed', '1990-08-22', 'Female', 'DHA Phase 5, Lahore', '0300-1110002'),
('Muhammad', 'Ahmad', '1975-12-10', 'Male', 'Wapda Town, Lahore', '0300-1110003'),
('Iqra', 'Bashir', '1988-03-30', 'Female', 'Sabzazar, Lahore', '0300-1110004'),
('Bilal', 'Haider', '2000-01-01', 'Male', 'Sammanabad, Lahore', '0300-1110005'),
('Hina', 'Pervez', '1995-07-20', 'Female', 'Iqbal Town, Lahore', '0300-1110006'),
('Zubair', 'Khan', '1980-11-11', 'Male', 'Township, Lahore', '0300-1110007'),
('Maryam', 'Siddiqui', '1992-04-14', 'Female', 'Faisal Town, Lahore', '0300-1110008'),
('Kamran', 'Akmal', '1970-09-05', 'Male', 'Gulshan-e-Ravi, Lahore', '0300-1110009'),
('Nadia', 'Ali', '1983-06-25', 'Female', 'Muslim Town, Lahore', '0300-1110010');

-- 6. Appointments (10 records)
INSERT INTO Appointments (PatientID, DoctorID, BranchID, ApptDate, Status) VALUES
(1, 1, 1, '2026-06-01 10:00:00', 'Completed'),
(2, 2, 2, '2026-06-01 11:00:00', 'Completed'),
(3, 1, 1, '2026-06-01 12:00:00', 'Completed'),
(4, 3, 2, '2026-06-02 09:00:00', 'Scheduled'),
(5, 4, 1, '2026-06-02 10:00:00', 'Scheduled'),
(6, 5, 1, '2026-06-02 11:00:00', 'Scheduled'),
(7, 1, 1, '2026-06-03 09:30:00', 'Scheduled'),
(8, 2, 2, '2026-06-03 10:30:00', 'Scheduled'),
(9, 4, 1, '2026-06-04 14:00:00', 'Scheduled'),
(10, 3, 2, '2026-06-04 15:00:00', 'Scheduled');

-- 7. Medicines (10 records)
INSERT INTO Medicines (MedicineName, Manufacturer, Category, UnitPrice) VALUES
('Panadol', 'GSK', 'Painkiller', 10.5),
('Augmentin', 'GSK', 'Antibiotic', 125.0),
('Disprin', 'Reckitt', 'Blood Thinner', 5.0),
('Lipiget', 'Getz Pharma', 'Cholesterol', 45.0),
('Glucophage', 'Merck', 'Diabetes', 30.0),
('Ventolin', 'GSK', 'Asthma', 250.0),
('Risek', 'Getz Pharma', 'Acidity', 18.0),
('Zithromax', 'Pfizer', 'Antibiotic', 550.0),
('Atarax', 'GSK', 'Allergy', 40.0),
('Surbex-Z', 'Abbott', 'Multivitamin', 12.0);

-- 8. Pharmacy Inventory (10 records)
INSERT INTO PharmacyInventory (BranchID, MedicineID, Quantity, ExpiryDate) VALUES
(1, 1, 500, '2027-12-31'),
(1, 2, 200, '2026-11-30'),
(2, 3, 300, '2027-06-30'),
(2, 4, 150, '2026-09-15'),
(3, 5, 400, '2027-01-01'),
(3, 6, 120, '2026-08-20'),
(4, 7, 250, '2027-03-10'),
(4, 8, 80, '2026-12-25'),
(5, 9, 100, '2027-05-05'),
(5, 10, 120, '2026-10-10');

-- 9. Sales (5 records)
INSERT INTO Sales (BranchID, PatientID, TotalAmount) VALUES
(1, 1, 450.5),
(2, 2, 800.0),
(1, 3, 250.0),
(3, 4, 1200.0),
(5, 5, 300.0);

-- 10. Sale Items (10 records)
INSERT INTO SaleItems (SaleID, MedicineID, Quantity, Price) VALUES
(1, 1, 2, 21.0),
(1, 2, 1, 125.0),
(2, 4, 1, 45.0),
(2, 3, 2, 10.0),
(3, 2, 1, 125.0),
(4, 8, 2, 1100.0),
(4, 1, 1, 10.0),
(5, 5, 1, 30.0),
(1, 6, 1, 250.0),
(2, 7, 1, 18.0);
