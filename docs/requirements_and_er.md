# Requirement Analysis & ER Model Design

## Key Entities and Attributes

### 1. Branch Management
- **Branch**: `BranchID`, `BranchName`, `Location`, `ContactNumber`
- **Department**: `DeptID`, `DeptName`, `BranchID` (FK)

### 2. Human Resources
- **Staff**: `StaffID`, `Name`, `Role` (Doctor, Nurse, Admin), `DeptID` (FK), `Salary`, `ContactInfo`
- **Doctor**: `DoctorID` (FK to StaffID), `Specialization`, `LicenseNumber`

### 3. Patient Management
- **Patient**: `PatientID`, `FirstName`, `LastName`, `DOB`, `Gender`, `Address`, `EmergencyContact`
- **Appointment**: `ApptID`, `PatientID` (FK), `DoctorID` (FK), `BranchID` (FK), `ApptDate`, `Status` (Scheduled, Completed, Cancelled)
- **MedicalRecord**: `RecordID`, `PatientID` (FK), `DoctorID` (FK), `Diagnosis`, `Treatment`, `RecordDate`

### 4. Pharmaceutical Management
- **Medicine**: `MedicineID`, `Name`, `Manufacturer`, `Category`, `UnitPrice`
- **PharmacyInventory**: `InventoryID`, `BranchID` (FK), `MedicineID` (FK), `Quantity`, `ExpiryDate`
- **Sale**: `SaleID`, `BranchID` (FK), `PatientID` (FK), `SaleDate`, `TotalAmount`
- **SaleItems**: `ItemID`, `SaleID` (FK), `MedicineID` (FK), `Quantity`, `Price`

## Relationships
- A **Branch** has many **Departments**.
- A **Department** has many **Staff**.
- A **Doctor** (Staff) manages many **Appointments** and **MedicalRecords**.
- A **Patient** can have many **Appointments** and **MedicalRecords**.
- A **Branch** has a **PharmacyInventory**.
- A **Sale** belongs to a **Branch** and a **Patient**.
- A **Sale** contains multiple **SaleItems** (Medicines).

## Normalization Strategy
- **1NF**: Ensure atomic values and unique keys.
- **2NF**: Ensure no partial dependencies (already handled by unique IDs).
- **3NF**: Ensure no transitive dependencies (e.g., separating Department details from Staff table).
