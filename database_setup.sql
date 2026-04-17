-- ============================================================
--  Paperless Prescription System – MySQL Setup Script
--  Run this once before starting the application.
-- ============================================================

CREATE DATABASE IF NOT EXISTS paperless_rx CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE paperless_rx;

-- ── Users (all roles) ────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role ENUM(
        'DOCTOR',
        'PHARMACY',
        'PATIENT'
    ) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    license_no VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Patients ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_code VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    gender ENUM('Male', 'Female', 'Other'),
    blood_group VARCHAR(5),
    phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT,
    allergies TEXT,
    medical_history TEXT,
    user_id INT,
    doctor_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE SET NULL,
    FOREIGN KEY (doctor_id) REFERENCES users (id) ON DELETE SET NULL
);

-- ── Prescriptions ────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS prescriptions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prescription_no VARCHAR(30) UNIQUE NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    diagnosis TEXT,
    instructions TEXT,
    status ENUM(
        'PENDING',
        'DISPENSED',
        'CANCELLED'
    ) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dispensed_at TIMESTAMP NULL,
    dispensed_by INT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients (id),
    FOREIGN KEY (doctor_id) REFERENCES users (id),
    FOREIGN KEY (dispensed_by) REFERENCES users (id) ON DELETE SET NULL
);

-- ── Prescription Medicines ───────────────────────────────────
CREATE TABLE IF NOT EXISTS prescription_medicines (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prescription_id INT NOT NULL,
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50),
    frequency VARCHAR(50),
    duration VARCHAR(50),
    special_instructions TEXT,
    FOREIGN KEY (prescription_id) REFERENCES prescriptions (id) ON DELETE CASCADE
);

-- ============================================================
--  Sample Data  (password = password123 for all accounts)
-- ============================================================
INSERT IGNORE INTO
    users (
        username,
        password,
        role,
        full_name,
        email,
        phone,
        license_no
    )
VALUES (
        'dr.smith',
        'password123',
        'DOCTOR',
        'Dr. Rajesh Kumar',
        'dr.rajesh@hospital.com',
        '9001112222',
        'MED-2024-001'
    ),
    (
        'dr.priya',
        'password123',
        'DOCTOR',
        'Dr. Priya Sharma',
        'dr.priya@hospital.com',
        '9003334444',
        'MED-2024-002'
    ),
    (
        'pharma1',
        'password123',
        'PHARMACY',
        'MedPlus Pharmacy',
        'medplus@pharma.com',
        '9005556666',
        'PH-2024-001'
    ),
    (
        'patient1',
        'password123',
        'PATIENT',
        'Alice Johnson',
        'alice@email.com',
        '9876543210',
        NULL
    ),
    (
        'patient2',
        'password123',
        'PATIENT',
        'Bob Williams',
        'bob@email.com',
        '9876541234',
        NULL
    );

-- Sample Patients (linked to user accounts)
INSERT IGNORE INTO
    patients (
        patient_code,
        full_name,
        dob,
        gender,
        blood_group,
        phone,
        email,
        allergies,
        user_id,
        doctor_id
    )
SELECT 'PAT-001', 'Haru', '1990-05-15', 'Female', 'O+', '9876543210', 'alice@email.com', 'None', (
        SELECT id
        FROM users
        WHERE
            username = 'patient1'
    ), (
        SELECT id
        FROM users
        WHERE
            username = 'dr.smith'
    );

INSERT IGNORE INTO
    patients (
        patient_code,
        full_name,
        dob,
        gender,
        blood_group,
        phone,
        email,
        allergies,
        user_id,
        doctor_id
    )
SELECT 'PAT-002', 'Bob Williams', '1985-08-22', 'Male', 'A+', '9876541234', 'bob@email.com', 'Penicillin', (
        SELECT id
        FROM users
        WHERE
            username = 'patient2'
    ), (
        SELECT id
        FROM users
        WHERE
            username = 'dr.smith'
    );

-- ============================================================
--  Verification
-- ============================================================
SELECT 'Database setup complete!' AS Status;

SELECT role, COUNT(*) AS Count FROM users GROUP BY role;