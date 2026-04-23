-- Create Doctor Table
CREATE TABLE doctor (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Create Patient Table
CREATE TABLE patient (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birth_date DATE,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Create Appointment Table
CREATE TABLE appointment (
    id SERIAL PRIMARY KEY,
    appointment_time TIMESTAMP NOT NULL,
    reason TEXT,
    doctor_id INT,
    patient_id INT
);

-- Create Insurance Table
CREATE TABLE insurance (
    id SERIAL PRIMARY KEY,
    policy_number VARCHAR(50) UNIQUE NOT NULL,
    provider VARCHAR(100) NOT NULL,
    valid_until DATE
);