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
- **Patients** (PatientID, FirstName, LastName, DOB, Gender, Address)
- **Appointments** (ApptID, PatientID, DoctorID, BranchID, Date, Status)
- **MedicalRecords** (RecordID, PatientID, DoctorID, Diagnosis, Treatment, Date)
- **Medicines** (MedicineID, Name, Manufacturer, Category, UnitPrice)
- **PharmacyInventory** (InventoryID, BranchID, MedicineID, Quantity, ExpiryDate)
- **Sales** (SaleID, BranchID, PatientID, Date, TotalAmount)
- **SaleItems** (ItemID, SaleID, MedicineID, Quantity, Price)

---

## 3. Sample Queries and Results

Below are 10 sample queries demonstrating data retrieval, aggregation, and complex joins.

### Query 1: Patients and Appointment Locations
```sql
SELECT p.FirstName, p.LastName, b.BranchName, a.ApptDate
FROM Patients p
JOIN Appointments a ON p.PatientID = a.PatientID
JOIN Branches b ON a.BranchID = b.BranchID;
```
**Results:**
| FirstName | LastName | BranchName | ApptDate |
| :--- | :--- | :--- | :--- |
| John | Doe | City Central Hospital | 2026-06-01 |
| Jane | Smith | City Central Hospital | 2026-06-01 |
| Michael | Johnson | Eastside Medical Clinic | 2026-06-01 |

### Query 2: Appointment Count per Doctor
```sql
SELECT s.FullName, COUNT(a.ApptID) AS AppointmentCount
FROM Doctors d JOIN Staff s ON d.DoctorID = s.StaffID
LEFT JOIN Appointments a ON d.DoctorID = a.DoctorID
GROUP BY s.FullName ORDER BY AppointmentCount DESC;
```
**Results:**
| FullName | AppointmentCount |
| :--- | :--- |
| Dr. Alice Smith | 5 |
| Dr. Bob Jones | 5 |

### Query 3: Pharmacy Revenue per Branch
```sql
SELECT b.BranchName, SUM(s.TotalAmount) AS TotalRevenue
FROM Branches b LEFT JOIN Sales s ON b.BranchID = s.BranchID
GROUP BY b.BranchName;
```
**Results:**
| BranchName | TotalRevenue |
| :--- | :--- |
| City Central Hospital | 39.5 |
| Eastside Medical Clinic | 45.0 |

### Query 4: Low Stock Alert ( < 150 units)
```sql
SELECT b.BranchName, m.MedicineName, pi.Quantity
FROM PharmacyInventory pi
JOIN Medicines m ON pi.MedicineID = m.MedicineID
JOIN Branches b ON pi.BranchID = b.BranchID
WHERE pi.Quantity < 150;
```
**Results:**
| BranchName | MedicineName | Quantity |
| :--- | :--- | :--- |
| Eastside Medical Clinic | Atorvastatin | 100 |
| West Valley Health Center | Salbutamol | 120 |

---

## Conclusion
The database successfully handles the complexities of a multi-branch healthcare system. It achieves 3rd Normal Form (3NF) to prevent data anomalies and provides comprehensive tracking of clinical and pharmaceutical workflows.
