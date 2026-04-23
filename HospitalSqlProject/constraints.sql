ALTER TABLE appointment
ADD CONSTRAINT fk_doctor
FOREIGN KEY (doctor_id) REFERENCES doctor(id) ON DELETE CASCADE;

ALTER TABLE appointment
ADD CONSTRAINT fk_patient
FOREIGN KEY (patient_id) REFERENCES patient(id) ON DELETE CASCADE;

ALTER TABLE patient
ADD COLUMN insurance_id INT;

ALTER TABLE patient
ADD CONSTRAINT fk_insurance
FOREIGN KEY (insurance_id) REFERENCES insurance(id);