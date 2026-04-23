-- 1. Get all patients with their doctors
SELECT p.name AS patient, d.name AS doctor
FROM patient p
JOIN appointment a ON p.id = a.patient_id
JOIN doctor d ON d.id = a.doctor_id;

-- 2. Count appointments per doctor
SELECT d.name, COUNT(a.id) AS total_appointments
FROM doctor d
LEFT JOIN appointment a ON d.id = a.doctor_id
GROUP BY d.name;

-- 3. Find patients with insurance
SELECT p.name, i.provider
FROM patient p
JOIN insurance i ON p.insurance_id = i.id;

-- 4. Find doctors with no appointments
SELECT d.name
FROM doctor d
LEFT JOIN appointment a ON d.id = a.doctor_id
WHERE a.id IS NULL;

-- 5. Latest appointment
SELECT *
FROM appointment
ORDER BY appointment_time DESC
LIMIT 1;

-- 6. Patients older than 25 years
SELECT name
FROM patient
WHERE AGE(CURRENT_DATE, birth_date) > INTERVAL '25 years';

-- 7. Count patients per doctor
SELECT d.name, COUNT(DISTINCT a.patient_id)
FROM doctor d
LEFT JOIN appointment a ON d.id = a.doctor_id
GROUP BY d.name;

-- 8. Find appointments in next 7 days
SELECT *
FROM appointment
WHERE appointment_time BETWEEN NOW() AND NOW() + INTERVAL '7 days';