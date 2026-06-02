-- 10 Analytical Queries for Healthcare Management System

-- Query 1: List all appointments with Patient and Doctor names and Branch Location
SELECT 
    a.ApptID, 
    p.FirstName || ' ' || p.LastName AS PatientName, 
    s.FullName AS DoctorName, 
    b.BranchName, 
    a.ApptDate
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
JOIN Staff s ON d.DoctorID = s.StaffID
JOIN Branches b ON a.BranchID = b.BranchID;

-- Query 2: Count of appointments per Branch
SELECT b.BranchName, COUNT(a.ApptID) AS AppointmentCount
FROM Branches b
LEFT JOIN Appointments a ON b.BranchID = a.BranchID
GROUP BY b.BranchName
ORDER BY AppointmentCount DESC;

-- Query 3: Total Revenue per Branch from Sales
SELECT b.BranchName, SUM(s.TotalAmount) AS TotalRevenue
FROM Branches b
LEFT JOIN Sales s ON b.BranchID = s.BranchID
GROUP BY b.BranchName;

-- Query 4: Doctors with more than 2 appointments
SELECT s.FullName, COUNT(a.ApptID) AS ApptCount
FROM Staff s
JOIN Doctors d ON s.StaffID = d.DoctorID
JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY s.FullName
HAVING ApptCount > 2;

-- Query 5: Medicines reaching low stock levels (< 150 units) across branches
SELECT b.BranchName, m.MedicineName, pi.Quantity
FROM PharmacyInventory pi
JOIN Medicines m ON pi.MedicineID = m.MedicineID
JOIN Branches b ON pi.BranchID = b.BranchID
WHERE pi.Quantity < 150;

-- Query 6: Patient medical history summary
SELECT p.FirstName || ' ' || p.LastName AS PatientName, mr.Diagnosis, mr.Treatment, mr.RecordDate
FROM Patients p
JOIN MedicalRecords mr ON p.PatientID = mr.PatientID;

-- Query 7: Average Salary of Staff by Role
SELECT UserRole, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY UserRole;

-- Query 8: Find patients who have never had an appointment (Subquery)
SELECT FirstName, LastName
FROM Patients
WHERE PatientID NOT IN (SELECT DISTINCT PatientID FROM Appointments);

-- Query 9: Most expensive medicine sold
SELECT m.MedicineName, MAX(si.Price) AS HighestPrice
FROM SaleItems si
JOIN Medicines m ON si.MedicineID = m.MedicineID;

-- Query 10: Department-wise staff distribution
SELECT d.DeptName, COUNT(s.StaffID) AS StaffCount
FROM Departments d
LEFT JOIN Staff s ON d.DeptID = s.DeptID
GROUP BY d.DeptName;
