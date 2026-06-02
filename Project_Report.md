# Project Report
## Integrated Multi-Branch Healthcare and Pharmaceutical Management System

## 1. Project Overview and Problem Statement
The objective of this project is to design and implement a robust Relational Database Management System (RDBMS) for a healthcare provider operating across multiple branches. The system integrates various facets of healthcare operations, including:
- **Multi-Branch Operations**: Managing hospitals and clinics in different locations.
- **Human Resources**: Tracking staff roles (Doctors, Nurses, Pharmacists) and departmental assignments.
- **Patient Management**: Handling registrations, appointments, and long-term medical records.
- **Pharmaceutical Inventory**: Monitoring medicine stock levels, manufacturers, and expiration dates across branches.
- **Integrated Sales**: Recording over-the-counter medicine sales linked to patients and branches.

### Problem Statement
Modern healthcare providers face significant challenges in synchronizing data between multiple branches and departments. Traditional siloed systems for pharmacies and patient care lead to inventory discrepancies and fragmented medical histories. This project solves these issues by providing a centralized database architecture that ensures data integrity, minimizes redundancy (3NF normalization), and supports complex analytical reporting for better decision-making.

---

## 2. Database Design

### ER Diagram
The system follows a modular architecture where core entities are linked via foreign key relationships to ensure referential integrity.

![ER Diagram](docs/assets/er_diagram.png)

### Relational Schema (3NF)
- **Branches** (BranchID, BranchName, Location, Contact)
- **Departments** (DeptID, DeptName, BranchID)
- **Staff** (StaffID, FullName, UserRole, Salary, DeptID)
- **Doctors** (DoctorID, Specialization, LicenseNumber) — *ISA relationship with Staff*
- **Patients** (PatientID, FirstName, LastName, DOB, Gender, Address, Contact)
- **Appointments** (ApptID, PatientID, DoctorID, BranchID, ApptDate, Status)
- **MedicalRecords** (RecordID, PatientID, DoctorID, Diagnosis, Treatment, RecordDate)
- **Medicines** (MedicineID, MedicineName, Manufacturer, Category, UnitPrice)
- **PharmacyInventory** (InventoryID, BranchID, MedicineID, Quantity, ExpiryDate)
- **Sales** (SaleID, BranchID, PatientID, SaleDate, TotalAmount)
- **SaleItems** (ItemID, SaleID, MedicineID, Quantity, Price)

---

## 3. Sample Queries and Results

Below are 10 sample queries demonstrating data retrieval, aggregation, and complex joins.

### Query 1: Comprehensive Appointment Report
```sql
SELECT 
    a.ApptID, 
    p.FirstName || ' ' || p.LastName AS Patient, 
    s.FullName AS Doctor, 
    b.BranchName
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID
JOIN Staff s ON d.DoctorID = s.StaffID
JOIN Branches b ON a.BranchID = b.BranchID;
```

### Query 2: Branch Revenue Analysis
```sql
SELECT b.BranchName, SUM(s.TotalAmount) AS TotalRevenue
FROM Branches b
LEFT JOIN Sales s ON b.BranchID = s.BranchID
GROUP BY b.BranchName;
```

### Query 3: Low Stock Medicines Alert
```sql
SELECT b.BranchName, m.MedicineName, pi.Quantity
FROM PharmacyInventory pi
JOIN Medicines m ON pi.MedicineID = m.MedicineID
JOIN Branches b ON pi.BranchID = b.BranchID
WHERE pi.Quantity < 150;
```

---

## Conclusion
The database successfully handles the complexities of a multi-branch healthcare system. It achieves 3rd Normal Form (3NF) to prevent data anomalies and provides comprehensive tracking of clinical and pharmaceutical workflows, meeting all project requirements and standards.
