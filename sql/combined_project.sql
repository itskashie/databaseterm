-- Integrated Multi-Branch Healthcare and Pharmaceutical Management System
-- Combined SQL Script (Schema + Data + Queries)
-- Compatible with SQLite

-- ==========================================
-- 1. SCHEMA CREATION (DDL)
-- ==========================================

-- Drop tables if they exist
DROP TABLE IF EXISTS SaleItems;
DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS PharmacyInventory;
DROP TABLE IF EXISTS Medicines;
DROP TABLE IF EXISTS MedicalRecords;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Doctors;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Branches;

-- BRANCH & DEPARTMENT
CREATE TABLE Branches (
    BranchID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchName TEXT NOT NULL,
    Location TEXT,
    ContactNumber TEXT
);

CREATE TABLE Departments (
    DeptID INTEGER PRIMARY KEY AUTOINCREMENT,
    DeptName TEXT NOT NULL,
    BranchID INTEGER,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID) ON DELETE CASCADE
);

-- HUMAN RESOURCES
CREATE TABLE Staff (
    StaffID INTEGER PRIMARY KEY AUTOINCREMENT,
    FullName TEXT NOT NULL,
    UserRole TEXT CHECK (UserRole IN ('Doctor', 'Nurse', 'Admin', 'Pharmacist')),
    Salary DECIMAL(10, 2),
    ContactInfo TEXT,
    DeptID INTEGER,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID) ON DELETE SET NULL
);

CREATE TABLE Doctors (
    DoctorID INTEGER PRIMARY KEY,
    Specialization TEXT,
    LicenseNumber TEXT UNIQUE NOT NULL,
    FOREIGN KEY (DoctorID) REFERENCES Staff(StaffID) ON DELETE CASCADE
);

-- PATIENT MANAGEMENT
CREATE TABLE Patients (
    PatientID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    DOB DATE NOT NULL,
    Gender TEXT CHECK (Gender IN ('Male', 'Female', 'Other')),
    HomeAddress TEXT,
    EmergencyContact TEXT
);

CREATE TABLE Appointments (
    ApptID INTEGER PRIMARY KEY AUTOINCREMENT,
    PatientID INTEGER,
    DoctorID INTEGER,
    BranchID INTEGER,
    ApptDate DATETIME NOT NULL,
    ApptStatus TEXT DEFAULT 'Scheduled' CHECK (ApptStatus IN ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID) ON DELETE CASCADE
);

CREATE TABLE MedicalRecords (
    RecordID INTEGER PRIMARY KEY AUTOINCREMENT,
    PatientID INTEGER,
    DoctorID INTEGER,
    Diagnosis TEXT,
    Treatment TEXT,
    RecordDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL
);

-- PHARMACEUTICAL MANAGEMENT
CREATE TABLE Medicines (
    MedicineID INTEGER PRIMARY KEY AUTOINCREMENT,
    MedicineName TEXT NOT NULL,
    Manufacturer TEXT,
    Category TEXT,
    UnitPrice DECIMAL(10, 2) NOT NULL
);

CREATE TABLE PharmacyInventory (
    InventoryID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchID INTEGER,
    MedicineID INTEGER,
    Quantity INTEGER NOT NULL DEFAULT 0,
    ExpiryDate DATE NOT NULL,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID) ON DELETE CASCADE,
    FOREIGN KEY (MedicineID) REFERENCES Medicines(MedicineID) ON DELETE CASCADE
);

CREATE TABLE Sales (
    SaleID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchID INTEGER,
    PatientID INTEGER,
    SaleDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(12, 2) DEFAULT 0,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID) ON DELETE CASCADE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE SET NULL
);

CREATE TABLE SaleItems (
    ItemID INTEGER PRIMARY KEY AUTOINCREMENT,
    SaleID INTEGER,
    MedicineID INTEGER,
    Quantity INTEGER NOT NULL,
    PricePerUnit DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID) ON DELETE CASCADE,
    FOREIGN KEY (MedicineID) REFERENCES Medicines(MedicineID) ON DELETE CASCADE
);

-- ==========================================
-- 2. DATA INSERTION (DML)
-- ==========================================

-- Insert Branches
INSERT INTO Branches (BranchName, Location, ContactNumber) VALUES
('City Central Hospital', 'Downtown, Cityville', '555-0101'),
('Eastside Medical Clinic', 'Upper East, Cityville', '555-0102'),
('West Valley Health Center', 'West Valley, Metropolis', '555-0103');

-- Insert Departments
INSERT INTO Departments (DeptName, BranchID) VALUES
('General Medicine', 1), ('Pediatrics', 1),
('Cardiology', 2), ('Radiology', 2),
('Pharmacy', 3), ('Emergency', 3);

-- Insert Staff
INSERT INTO Staff (FullName, UserRole, Salary, ContactInfo, DeptID) VALUES
('Dr. Alice Smith', 'Doctor', 120000.00, 'alice.smith@hospital.com', 1),
('Dr. Bob Jones', 'Doctor', 135000.00, 'bob.jones@hospital.com', 3),
('Dr. Carol White', 'Doctor', 110000.00, 'carol.white@hospital.com', 2),
('Dr. David Brown', 'Doctor', 140000.00, 'david.brown@hospital.com', 3),
('Dr. Eve Green', 'Doctor', 115000.00, 'eve.green@hospital.com', 1),
('Frank Miller', 'Pharmacist', 85000.00, 'frank.pharmacist@hospital.com', 5),
('Grace Lee', 'Nurse', 70000.00, 'grace.nurse@hospital.com', 1),
('Hank Wilson', 'Admin', 60000.00, 'hank.admin@hospital.com', 2),
('Ivy Chen', 'Pharmacist', 82000.00, 'ivy.pharmacist@hospital.com', 5),
('Jack Taylor', 'Nurse', 68000.00, 'jack.nurse@hospital.com', 6);

-- Insert Doctors
INSERT INTO Doctors (DoctorID, Specialization, LicenseNumber) VALUES
(1, 'General Practitioner', 'MD-12345'),
(2, 'Cardiologist', 'MD-23456'),
(3, 'Pediatrician', 'MD-34567'),
(4, 'Cardiologist', 'MD-45678'),
(5, 'General Practitioner', 'MD-56789');

-- Insert Patients
INSERT INTO Patients (FirstName, LastName, DOB, Gender, HomeAddress, EmergencyContact) VALUES
('John', 'Doe', '1985-05-15', 'Male', '123 Main St, Cityville', '555-9001'),
('Jane', 'Smith', '1992-08-22', 'Female', '456 Elm St, Cityville', '555-9002'),
('Michael', 'Johnson', '1978-01-10', 'Male', '789 Oak Ave, Metropolis', '555-9003'),
('Emily', 'Davis', '2005-11-30', 'Female', '321 Pine Rd, Cityville', '555-9004'),
('William', 'Wilson', '1960-04-05', 'Male', '654 Maple Ln, Metropolis', '555-9005'),
('Olivia', 'Taylor', '1998-07-12', 'Female', '987 Cedar Blvd, Cityville', '555-9006'),
('James', 'Anderson', '1982-09-25', 'Male', '147 Birch Way, Metropolis', '555-9007'),
('Sophia', 'Thomas', '1990-12-01', 'Female', '258 Spruce Ct, Cityville', '555-9008'),
('Robert', 'Moore', '1975-03-20', 'Male', '369 Walnut St, Metropolis', '555-9009'),
('Isabella', 'Jackson', '2010-06-18', 'Female', '159 Cherry Dr, Cityville', '555-9010'),
('David', 'Martin', '1988-02-14', 'Male', '753 Poplar Ave, Metropolis', '555-9011'),
('Mia', 'Thompson', '1995-10-08', 'Female', '951 Willow Ln, Cityville', '555-9012'),
('Chris', 'Garcia', '1980-05-30', 'Male', '357 Chestnut St, Metropolis', '555-9013'),
('Charlotte', 'Martinez', '1965-08-03', 'Female', '153 Ash Rd, Cityville', '555-9014'),
('Thomas', 'Robinson', '2000-12-25', 'Male', '751 Sequoia Dr, Metropolis', '555-9015');

-- Insert Appointments
INSERT INTO Appointments (PatientID, DoctorID, BranchID, ApptDate, ApptStatus) VALUES
(1, 1, 1, '2026-06-01 09:00:00', 'Scheduled'),
(2, 1, 1, '2026-06-01 10:00:00', 'Completed'),
(3, 2, 2, '2026-06-01 11:30:00', 'Completed'),
(4, 3, 1, '2026-06-02 09:15:00', 'Scheduled'),
(5, 4, 2, '2026-06-02 14:00:00', 'Scheduled'),
(6, 5, 1, '2026-06-03 10:00:00', 'Cancelled'),
(7, 1, 1, '2026-06-03 11:00:00', 'Scheduled'),
(8, 2, 2, '2026-06-03 15:30:00', 'Scheduled'),
(9, 3, 1, '2026-06-04 09:00:00', 'Scheduled'),
(10, 4, 2, '2026-06-04 11:00:00', 'Scheduled'),
(11, 5, 1, '2026-06-05 13:00:00', 'Scheduled'),
(12, 1, 1, '2026-06-05 14:00:00', 'Scheduled'),
(13, 2, 2, '2026-06-06 10:30:00', 'Scheduled'),
(14, 3, 1, '2026-06-06 11:30:00', 'Scheduled'),
(15, 4, 2, '2026-06-07 09:00:00', 'Scheduled'),
(1, 2, 2, '2026-06-10 10:00:00', 'Scheduled'),
(2, 3, 1, '2026-06-10 11:00:00', 'Scheduled'),
(3, 1, 1, '2026-06-11 09:00:00', 'Scheduled'),
(4, 5, 1, '2026-06-11 14:00:00', 'Scheduled'),
(5, 2, 2, '2026-06-12 10:00:00', 'Scheduled');

-- Insert Medical Records
INSERT INTO MedicalRecords (PatientID, DoctorID, Diagnosis, Treatment) VALUES
(2, 1, 'Common Cold', 'Rest and hydration, Paracetamol 500mg'),
(3, 2, 'Hypertension', 'Lisinopril 10mg daily, low salt diet'),
(1, 1, 'Annual Checkup', 'Vitals normal, recommended exercise'),
(7, 1, 'Fever', 'Ibuprofen and follow-up in 3 days'),
(15, 4, 'Chest Pain', 'ECG conducted, referred for further tests');

-- Insert Medicines
INSERT INTO Medicines (MedicineName, Manufacturer, Category, UnitPrice) VALUES
('Paracetamol', 'PharmaCorp', 'Analgesic', 5.50),
('Amoxicillin', 'BioHealth', 'Antibiotic', 12.00),
('Lisinopril', 'MediLine', 'Antihypertensive', 15.00),
('Metformin', 'GlycoFree', 'Antidiabetic', 10.00),
('Atorvastatin', 'HeartCare', 'Cholesterol', 20.00),
('Omeprazole', 'GastroEase', 'Antacid', 8.50),
('Cetirizine', 'AllerStop', 'Antihistamine', 7.00),
('Ibuprofen', 'ReliefInc', 'NSAID', 6.00),
('Azithromycin', 'MicroKill', 'Antibiotic', 25.00),
('Salbutamol', 'AirWay', 'Bronchodilator', 18.00);

-- Insert Pharmacy Inventory
INSERT INTO PharmacyInventory (BranchID, MedicineID, Quantity, ExpiryDate) VALUES
(1, 1, 500, '2027-12-31'), (1, 2, 200, '2027-06-30'), (1, 8, 300, '2027-09-30'),
(2, 3, 150, '2028-01-15'), (2, 5, 100, '2027-11-20'), (2, 6, 250, '2028-03-10'),
(3, 1, 400, '2027-12-31'), (3, 4, 180, '2027-08-15'), (3, 10, 120, '2027-12-01'),
(1, 7, 150, '2027-05-20'), (2, 9, 80, '2027-10-10');

-- Insert Sales
INSERT INTO Sales (BranchID, PatientID, SaleDate, TotalAmount) VALUES
(1, 2, '2026-05-01 10:30:00', 11.00),
(2, 3, '2026-05-02 12:00:00', 45.00),
(1, 1, '2026-05-03 15:45:00', 16.50),
(3, 5, '2026-05-04 09:20:00', 20.00),
(1, 7, '2026-05-05 11:00:00', 12.00);

-- Insert Sale Items
INSERT INTO SaleItems (SaleID, MedicineID, Quantity, PricePerUnit) VALUES
(1, 1, 2, 5.50),
(2, 3, 3, 15.00),
(3, 1, 3, 5.50),
(4, 4, 2, 10.00),
(5, 2, 1, 12.00);
