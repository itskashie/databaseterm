-- Simplified Data Insertion

INSERT INTO Branches (BranchName) VALUES 
('Central Hospital'), 
('North Clinic');

INSERT INTO Patients (FullName) VALUES 
('Alice Smith'), 
('Bob Jones');

INSERT INTO Appointments (PatientID, BranchID, ApptDate) VALUES 
(1, 1, '2026-06-01 10:00:00'),
(2, 2, '2026-06-02 14:00:00');
