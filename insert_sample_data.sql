-- Run this in MySQL Workbench to insert sample data
USE paperless_rx;

-- Clear existing (if any failed partial inserts)
DELETE FROM prescription_medicines;
DELETE FROM prescriptions;
DELETE FROM patients;
DELETE FROM users;

-- Insert users
INSERT INTO users (username, password, role, full_name, email, phone, license_no) VALUES
('dr.smith',  'password123', 'DOCTOR',   'Dr. Rajesh Kumar',  'dr.rajesh@hospital.com', '9001112222', 'MED-2024-001'),
('dr.priya',  'password123', 'DOCTOR',   'Dr. Priya Sharma',  'dr.priya@hospital.com',  '9003334444', 'MED-2024-002'),
('pharma1',   'password123', 'PHARMACY', 'MedPlus Pharmacy',  'medplus@pharma.com',      '9005556666', 'PH-2024-001'),
('patient1',  'password123', 'PATIENT',  'Alice Johnson',     'alice@email.com',         '9876543210', NULL),
('patient2',  'password123', 'PATIENT',  'Bob Williams',      'bob@email.com',           '9876541234', NULL);

-- Insert sample patients
INSERT INTO patients (patient_code, full_name, dob, gender, blood_group, phone, email, allergies, user_id, doctor_id)
VALUES
('PAT-001', 'Alice Johnson', '1990-05-15', 'Female', 'O+', '9876543210', 'alice@email.com', 'None',
  (SELECT id FROM users WHERE username='patient1'),
  (SELECT id FROM users WHERE username='dr.smith')),
('PAT-002', 'Bob Williams', '1985-08-22', 'Male', 'A+', '9876541234', 'bob@email.com', 'Penicillin',
  (SELECT id FROM users WHERE username='patient2'),
  (SELECT id FROM users WHERE username='dr.smith'));

-- Verify
SELECT username, password, role FROM users;
SELECT patient_code, full_name FROM patients;
