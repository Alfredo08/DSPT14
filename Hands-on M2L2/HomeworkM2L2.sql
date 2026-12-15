--HOMEWORK M2L2--

-- Tabla: patients
CREATE TABLE patients (
    patient_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

-- Tabla: doctors
CREATE TABLE doctors (
    doctor_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    specialty VARCHAR(100),
    is_active BOOLEAN DEFAULT true
);

-- Tabla: appointments
CREATE TABLE appointments (
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT REFERENCES patients(patient_id),
    doctor_id INT REFERENCES doctors(doctor_id),
    appointment_date DATE,
    notes TEXT
);

INSERT INTO patients (first_name, last_name, birth_date, email, phone) 
VALUES ('Laura', 'Pérez', '1988-03-22', 'laura.perez@email.com', '123456789');

INSERT INTO patients (first_name, last_name, birth_date, email, phone) 
VALUES ('Diego', 'Torres', '1978-03-22', 'diego.torres@email.com', '987654321');

SELECT *
FROM patients;

SELECT *
FROM doctors;

SELECT *
FROM appointments;

-- 1. Insertar pacientes
INSERT INTO patients (first_name, last_name, birth_date, email, phone) VALUES
('María',   'González', '1990-04-12', 'maria.gonzalez@email.com', '844-123-4567'),
('Carlos',  'Ramírez',  '1985-09-30', 'carlos.ramirez@email.com', '844-234-5678'),
('Lucía',   'Fernández','2001-01-22', 'lucia.fernandez@email.com','844-345-6789'),
('Javier',  'Morales',  '1972-11-05', 'javier.morales@email.com', NULL);

-- 2. Insertar doctores
-- (is_active se omite en algunos para usar el DEFAULT true)
INSERT INTO doctors (first_name, last_name, specialty) VALUES
('Ana',     'Torres',  'Cardiología'),
('Roberto', 'Silva',   'Pediatría');

INSERT INTO doctors (first_name, last_name, specialty, is_active) VALUES
('Elena',   'Vargas',  'Dermatología', false);

-- 3. Insertar turnos (appointments)
INSERT INTO appointments (patient_id, doctor_id, appointment_date, notes) VALUES
(1, 1, '2025-01-15', 'Control de presión arterial. Se recomienda dieta baja en sodio.'),
(2, 2, '2025-01-16', 'Revisión general. Sin hallazgos relevantes.'),
(3, 1, '2025-01-20', NULL),   -- Turno sin notas médicas
(4, 3, '2025-01-22', 'Consulta por dermatitis. Se indica tratamiento tópico.');

SELECT * 
FROM appointments 
WHERE appointment_date > '2025-01-18';

SELECT * 
FROM patients 
WHERE birth_date >= '1990-02-05';

SELECT *
FROM appointments 
WHERE doctor_id = 1;
