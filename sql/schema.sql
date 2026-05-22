-- Integrated Multi-Branch Healthcare and Pharmaceutical Management System
-- Schema Design (DDL)

-- BRANCH & DEPARTMENT
CREATE TABLE Branches (
    BranchID SERIAL PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    Location VARCHAR(255),
    ContactNumber VARCHAR(20)
);

CREATE TABLE Departments (
    DeptID SERIAL PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL,
    BranchID INT REFERENCES Branches(BranchID) ON DELETE CASCADE
);

-- HUMAN RESOURCES
CREATE TABLE Staff (
    StaffID SERIAL PRIMARY KEY,
    FullName VARCHAR(150) NOT NULL,
    UserRole VARCHAR(50) CHECK (UserRole IN ('Doctor', 'Nurse', 'Admin', 'Pharmacist')),
    Salary DECIMAL(10, 2),
    ContactInfo VARCHAR(255),
    DeptID INT REFERENCES Departments(DeptID) ON DELETE SET NULL
);

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY REFERENCES Staff(StaffID) ON DELETE CASCADE,
    Specialization VARCHAR(100),
    LicenseNumber VARCHAR(50) UNIQUE NOT NULL
);

-- PATIENT MANAGEMENT
CREATE TABLE Patients (
    PatientID SERIAL PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female', 'Other')),
    HomeAddress VARCHAR(255),
    EmergencyContact VARCHAR(20)
);

CREATE TABLE Appointments (
    ApptID SERIAL PRIMARY KEY,
    PatientID INT REFERENCES Patients(PatientID) ON DELETE CASCADE,
    DoctorID INT REFERENCES Doctors(DoctorID) ON DELETE SET NULL,
    BranchID INT REFERENCES Branches(BranchID) ON DELETE CASCADE,
    ApptDate TIMESTAMP NOT NULL,
    ApptStatus VARCHAR(20) DEFAULT 'Scheduled' CHECK (ApptStatus IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE MedicalRecords (
    RecordID SERIAL PRIMARY KEY,
    PatientID INT REFERENCES Patients(PatientID) ON DELETE CASCADE,
    DoctorID INT REFERENCES Doctors(DoctorID) ON DELETE SET NULL,
    Diagnosis TEXT,
    Treatment TEXT,
    RecordDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- PHARMACEUTICAL MANAGEMENT
CREATE TABLE Medicines (
    MedicineID SERIAL PRIMARY KEY,
    MedicineName VARCHAR(150) NOT NULL,
    Manufacturer VARCHAR(100),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10, 2) NOT NULL
);

CREATE TABLE PharmacyInventory (
    InventoryID SERIAL PRIMARY KEY,
    BranchID INT REFERENCES Branches(BranchID) ON DELETE CASCADE,
    MedicineID INT REFERENCES Medicines(MedicineID) ON DELETE CASCADE,
    Quantity INT NOT NULL DEFAULT 0,
    ExpiryDate DATE NOT NULL
);

CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    BranchID INT REFERENCES Branches(BranchID) ON DELETE CASCADE,
    PatientID INT REFERENCES Patients(PatientID) ON DELETE SET NULL,
    SaleDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(12, 2) DEFAULT 0
);

CREATE TABLE SaleItems (
    ItemID SERIAL PRIMARY KEY,
    SaleID INT REFERENCES Sales(SaleID) ON DELETE CASCADE,
    MedicineID INT REFERENCES Medicines(MedicineID) ON DELETE CASCADE,
    Quantity INT NOT NULL,
    PricePerUnit DECIMAL(10, 2) NOT NULL
);
