-- Simplified Schema Generation

DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Branches;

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
