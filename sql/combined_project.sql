-- Very Simple Hospital Database Setup

-- 1. Create simplified tables
CREATE TABLE IF NOT EXISTS Branches (
    BranchID INTEGER PRIMARY KEY AUTOINCREMENT,
    BranchName TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Patients (
    PatientID INTEGER PRIMARY KEY AUTOINCREMENT,
    FullName TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Appointments (
    ApptID INTEGER PRIMARY KEY AUTOINCREMENT,
    PatientID INTEGER,
    BranchID INTEGER,
    ApptDate DATETIME NOT NULL,
    FOREIGN KEY(PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY(BranchID) REFERENCES Branches(BranchID)
);

-- 2. Insert some test data
INSERT INTO Branches (BranchName) VALUES 
('Central Hospital'), ('North Clinic');

INSERT INTO Patients (FullName) VALUES 
('Alice Smith'), ('Bob Jones');

INSERT INTO Appointments (PatientID, BranchID, ApptDate) VALUES 
(1, 1, '2026-06-01 10:00:00'),
(2, 2, '2026-06-02 14:00:00');

-- 3. Simple Queries

-- Query A: See all patients
SELECT * FROM Patients;

-- Query B: See all appointments with patient and branch names
SELECT p.FullName, b.BranchName, a.ApptDate 
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Branches b ON a.BranchID = b.BranchID;
