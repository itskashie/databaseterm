# Entity Relationship Diagram (Mermaid)

```mermaid
erDiagram
    BRANCH ||--o{ DEPARTMENT : "has"
    BRANCH ||--o{ PHARMACY-INVENTORY : "maintains"
    BRANCH ||--o{ APPOINTMENT : "hosts"
    BRANCH ||--o{ SALE : "records"
    
    DEPARTMENT ||--o{ STAFF : "contains"
    
    STAFF ||--|| DOCTOR : "is a"
    
    DOCTOR ||--o{ APPOINTMENT : "attends"
    DOCTOR ||--o{ MEDICAL-RECORD : "creates"
    
    PATIENT ||--o{ APPOINTMENT : "books"
    PATIENT ||--o{ MEDICAL-RECORD : "has"
    PATIENT ||--o{ SALE : "purchases"
    
    MEDICINE ||--o{ PHARMACY-INVENTORY : "stocked as"
    MEDICINE ||--o{ SALE-ITEM : "included in"
    
    SALE ||--o{ SALE-ITEM : "contains"
    
    BRANCH {
        int BranchID
        string BranchName
        string Location
    }
    
    DEPARTMENT {
        int DeptID
        string DeptName
    }
    
    STAFF {
        int StaffID
        string FullName
        string UserRole
        float Salary
    }
    
    DOCTOR {
        int DoctorID
        string Specialization
        string LicenseNumber
    }
    
    PATIENT {
        int PatientID
        string FirstName
        string LastName
        date DOB
    }
    
    APPOINTMENT {
        int ApptID
        datetime ApptDate
        string ApptStatus
    }
    
    MEDICAL-RECORD {
        int RecordID
        string Diagnosis
        text Treatment
        datetime RecordDate
    }
    
    MEDICINE {
        int MedicineID
        string MedicineName
        float UnitPrice
    }
    
    PHARMACY-INVENTORY {
        int InventoryID
        int Quantity
        date ExpiryDate
    }
    
    SALE {
        int SaleID
        datetime SaleDate
        float TotalAmount
    }
    
    SALE-ITEM {
        int ItemID
        int Quantity
        float PricePerUnit
    }
```
