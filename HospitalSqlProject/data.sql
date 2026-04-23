-- Doctors
INSERT INTO doctor (name, specialization, email) VALUES
('Dr. John Smith', 'Cardiology', 'john@hospital.com'),
('Dr. Alice Brown', 'Neurology', 'alice@hospital.com');

-- Patients
INSERT INTO patient (name, birth_date, gender, email) VALUES
('Onkar Karande', '2003-05-10', 'Male', 'onkar@gmail.com'),
('Rahul Sharma', '1998-03-22', 'Male', 'rahul@gmail.com');

-- Insurance
INSERT INTO insurance (policy_number, provider, valid_until) VALUES
('POL123', 'LIC', '2027-01-01'),
('POL456', 'HDFC', '2026-06-01');

-- Update patient with insurance
UPDATE patient SET insurance_id = 1 WHERE id = 1;

-- Appointments
INSERT INTO appointment (appointment_time, reason, doctor_id, patient_id) VALUES
('2026-05-01 10:00:00', 'Heart Checkup', 1, 1),
('2026-05-02 12:00:00', 'Headache', 2, 2);