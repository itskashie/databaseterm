-- Comprehensive Healthcare Management System Schema
-- Normalized to 3NF

-- 1. Branches
CREATE TABLE IF NOT EXISTS Branches (
    BranchID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchName TEXT NOT NULL,
    Location TEXT NOT NULL,
    Contact TEXT NOT NULL
);

-- 2. Departments linked to Branches
CREATE TABLE IF NOT EXISTS Departments (
    DeptID INTEGER PRIMARY KEY AUTOINCREMENT,
    DeptName TEXT NOT NULL,
    BranchID INTEGER NOT NULL,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

-- 3. Staff and Doctors (ISA Relationship)
CREATE TABLE IF NOT EXISTS Staff (
    StaffID INTEGER PRIMARY KEY AUTOINCREMENT,
    FullName TEXT NOT NULL,
    UserRole TEXT NOT NULL CHECK(UserRole IN ('Doctor', 'Nurse', 'Pharmacist', 'Admin')),
    Salary REAL NOT NULL CHECK(Salary > 0),
    DeptID INTEGER NOT NULL,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE IF NOT EXISTS Doctors (
    DoctorID INTEGER PRIMARY KEY,
    Specialization TEXT NOT NULL,
    LicenseNumber TEXT UNIQUE NOT NULL,
    FOREIGN KEY (DoctorID) REFERENCES Staff(StaffID)
);

-- 4. Patients
CREATE TABLE IF NOT EXISTS Patients (
    PatientID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    DOB DATE NOT NULL,
    Gender TEXT CHECK(Gender IN ('Male', 'Female', 'Other')),
    Address TEXT NOT NULL,
    Contact TEXT UNIQUE NOT NULL
);

-- 5. Appointments
CREATE TABLE IF NOT EXISTS Appointments (
    ApptID INTEGER PRIMARY KEY AUTOINCREMENT,
    PatientID INTEGER NOT NULL,
    DoctorID INTEGER NOT NULL,
    BranchID INTEGER NOT NULL,
    ApptDate DATETIME NOT NULL,
    Status TEXT DEFAULT 'Scheduled' CHECK(Status IN ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

-- 6. Medical Records
CREATE TABLE IF NOT EXISTS MedicalRecords (
    RecordID INTEGER PRIMARY KEY AUTOINCREMENT,
    PatientID INTEGER NOT NULL,
    DoctorID INTEGER NOT NULL,
    Diagnosis TEXT NOT NULL,
    Treatment TEXT NOT NULL,
    RecordDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- 7. Pharmaceutical Management
CREATE TABLE IF NOT EXISTS Medicines (
    MedicineID INTEGER PRIMARY KEY AUTOINCREMENT,
    MedicineName TEXT NOT NULL,
    Manufacturer TEXT NOT NULL,
    Category TEXT NOT NULL,
    UnitPrice REAL NOT NULL CHECK(UnitPrice > 0)
);

CREATE TABLE IF NOT EXISTS PharmacyInventory (
    InventoryID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchID INTEGER NOT NULL,
    MedicineID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL CHECK(Quantity >= 0),
    ExpiryDate DATE NOT NULL,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (MedicineID) REFERENCES Medicines(MedicineID)
);

-- 8. Sales and Billing
CREATE TABLE IF NOT EXISTS Sales (
    SaleID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchID INTEGER NOT NULL,
    PatientID INTEGER NOT NULL,
    SaleDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount REAL DEFAULT 0,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

CREATE TABLE IF NOT EXISTS SaleItems (
    ItemID INTEGER PRIMARY KEY AUTOINCREMENT,
    SaleID INTEGER NOT NULL,
    MedicineID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL CHECK(Quantity > 0),
    Price REAL NOT NULL,
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
    FOREIGN KEY (MedicineID) REFERENCES Medicines(MedicineID)
);
