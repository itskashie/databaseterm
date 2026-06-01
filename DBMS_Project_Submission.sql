-- Very Simple Hospital Database Setup

-- 1. Drop existing tables if they exist
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Branches;

-- 2. Create simplified tables
CREATE TABLE Branches (
    BranchID SERIAL PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL
);

CREATE TABLE Patients (
    PatientID SERIAL PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE Appointments (
    ApptID SERIAL PRIMARY KEY,
    PatientID INT REFERENCES Patients(PatientID),
    BranchID INT REFERENCES Branches(BranchID),
    ApptDate TIMESTAMP NOT NULL
);

-- 3. Insert some test data
INSERT INTO Branches (BranchName) VALUES 
('Central Hospital'), 
('North Clinic');

INSERT INTO Patients (FullName) VALUES 
('Alice Smith'), 
('Bob Jones');

INSERT INTO Appointments (PatientID, BranchID, ApptDate) VALUES 
(1, 1, '2026-06-01 10:00:00'),
(2, 2, '2026-06-02 14:00:00');

-- 4. Simple Queries

-- Query A: See all patients
SELECT * FROM Patients;

-- Query B: See all appointments with patient and branch names
SELECT p.FullName, b.BranchName, a.ApptDate 
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Branches b ON a.BranchID = b.BranchID;
