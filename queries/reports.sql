-- Integrated Multi-Branch Healthcare and Pharmaceutical Management System
-- SELECT Queries for Data Retrieval, Aggregation, and Analysis

-- 1. List all patients along with the branch where they have appointments.
SELECT p.FirstName, p.LastName, b.BranchName, a.ApptDate
FROM Patients p
JOIN Appointments a ON p.PatientID = a.PatientID
JOIN Branches b ON a.BranchID = b.BranchID
ORDER BY a.ApptDate;

-- 2. Count the number of appointments per doctor.
SELECT s.FullName AS DoctorName, d.Specialization, COUNT(a.ApptID) AS AppointmentCount
FROM Doctors d
JOIN Staff s ON d.DoctorID = s.StaffID
LEFT JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY s.FullName, d.Specialization
ORDER BY AppointmentCount DESC;

-- 3. Calculate total revenue generated from pharmacy sales at each branch.
SELECT b.BranchName, SUM(s.TotalAmount) AS TotalRevenue
FROM Branches b
LEFT JOIN Sales s ON b.BranchID = s.BranchID
GROUP BY b.BranchName;

-- 4. Find all medicines that are low in stock (less than 150 units in any branch).
SELECT b.BranchName, m.MedicineName, pi.Quantity
FROM PharmacyInventory pi
JOIN Medicines m ON pi.MedicineID = m.MedicineID
JOIN Branches b ON pi.BranchID = b.BranchID
WHERE pi.Quantity < 150;

-- 5. List patients who have completed appointments but haven't bought any medicine in the sales records.
SELECT DISTINCT p.FirstName, p.LastName
FROM Patients p
JOIN Appointments a ON p.PatientID = a.PatientID
WHERE a.ApptStatus = 'Completed'
AND p.PatientID NOT IN (SELECT PatientID FROM Sales WHERE PatientID IS NOT NULL);

-- 6. Retrieve detailed medical records for a specific patient (e.g., Jane Smith).
SELECT p.FirstName, p.LastName, mr.Diagnosis, mr.Treatment, mr.RecordDate, s.FullName AS DoctorName
FROM Patients p
JOIN MedicalRecords mr ON p.PatientID = mr.PatientID
JOIN Staff s ON mr.DoctorID = s.StaffID
WHERE p.FirstName = 'Jane' AND p.LastName = 'Smith';

-- 7. Get the average salary of staff members by their role.
SELECT UserRole, ROUND(AVG(Salary), 2) AS AverageSalary
FROM Staff
GROUP BY UserRole;

-- 8. Find branches that have departments of type 'Pharmacy'.
SELECT DISTINCT b.BranchName, b.Location
FROM Branches b
JOIN Departments d ON b.BranchID = d.BranchID
WHERE d.DeptName = 'Pharmacy';

-- 9. List the top 3 most expensive medicines in the pharmaceutical inventory.
SELECT MedicineName, Category, UnitPrice
FROM Medicines
ORDER BY UnitPrice DESC
LIMIT 3;

-- 10. Show the total number of patients treated at each branch (based on medical records).
SELECT b.BranchName, COUNT(DISTINCT mr.PatientID) AS PatientsTreated
FROM Branches b
JOIN Appointments a ON b.BranchID = a.BranchID
JOIN MedicalRecords mr ON a.PatientID = mr.PatientID AND a.DoctorID = mr.DoctorID
GROUP BY b.BranchName;

-- 11. (Bonus) Find medicines that are expiring within the next 2 years from today.
SELECT m.MedicineName, b.BranchName, pi.ExpiryDate
FROM PharmacyInventory pi
JOIN Medicines m ON pi.MedicineID = m.MedicineID
JOIN Branches b ON pi.BranchID = b.BranchID
WHERE pi.ExpiryDate <= date('now', '+2 years');
