-- Simplified Report Queries

-- Query 1: See all patients
SELECT * FROM Patients;

-- Query 2: See all appointments with patient and branch names
SELECT p.FullName, b.BranchName, a.ApptDate 
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Branches b ON a.BranchID = b.BranchID;
