# Paperless Prescription System
**Java Swing UI · Java Backend · MySQL Database**

---

## Setup Instructions

### Step 1 – Install Prerequisites
- **Java JDK 11+**: https://adoptium.net
- **MySQL 8+**: https://dev.mysql.com/downloads/mysql/
- Ensure `javac` and `java` are in your PATH.

### Step 2 – Download MySQL JDBC Driver
1. Go to: https://dev.mysql.com/downloads/connector/j/
2. Download the **Platform Independent** ZIP.
3. Extract and place `mysql-connector-j-x.x.x.jar` inside the `lib\` folder.

### Step 3 – Set Up the Database
Open MySQL Workbench or mysql CLI and run:
```sql
SOURCE d:/Project java/database_setup.sql;
```

### Step 4 – Configure Database Credentials
Open `src\DatabaseConnection.java` and update lines 5–6:
```java
private static String DB_USER = "root";     // ← your MySQL username
private static String DB_PASS = "root";     // ← your MySQL password
```

### Step 5 – Compile
Double-click `compile.bat` or run in terminal:
```
cd "d:\Project java"
compile.bat
```

### Step 6 – Run
Double-click `run.bat` or:
```
run.bat
```

---

## Default Login Accounts

| Role     | Username   | Password    |
|----------|------------|-------------|
| Doctor   | dr.smith   | password123 |
| Doctor   | dr.priya   | password123 |
| Pharmacy | pharma1    | password123 |
| Patient  | patient1   | password123 |
| Patient  | patient2   | password123 |

---

## Features

### 🩺 Doctor
- Add / Edit patient records (code, DOB, gender, blood group, allergies, history)
- Create prescriptions with multiple medicines (name, dosage, frequency, duration)
- View and cancel own prescriptions

### 🏪 Pharmacy Owner
- View all pending prescriptions from all doctors
- View full details (patient, diagnosis, medicines)
- Mark as **Dispensed** (updates database with timestamp)
- Full dispense history with status tracking

### 👤 Patient
- View all prescriptions linked to their account
- View detailed prescription with medicine list
- **Download** prescription as a formatted `.txt` file
- View personal medical profile

---

## Project Structure
```
d:\Project java\
├── src\                  ← Java source files (no packages)
│   ├── Main.java
│   ├── DatabaseConnection.java
│   ├── User.java / Patient.java / Prescription.java / PrescriptionMedicine.java
│   ├── UserDAO.java / PatientDAO.java / PrescriptionDAO.java
│   ├── UITheme.java
│   ├── RoleSelectScreen.java / LoginScreen.java
│   ├── DoctorDashboard.java / PharmacyDashboard.java / PatientDashboard.java
├── lib\                  ← mysql-connector-j.jar (you download)
├── out\                  ← compiled .class files (auto-created)
├── database_setup.sql
├── compile.bat
├── run.bat
└── README.md
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `Driver not found` | Make sure the `.jar` is in `lib\` |
| `Database not connected` (red dot) | Check MySQL is running; verify credentials in `DatabaseConnection.java` |
| `No patient record linked` | Doctor must create a patient record and link it to the patient's user account by matching user_id |
| Compilation errors | Make sure JDK 11+ is installed and JAVA_HOME is set |
