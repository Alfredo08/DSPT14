SELECT EXTRACT(MONTH FROM a.appointment_date) AS "Mes", a.notes, 
	   CONCAT(p.first_name, ' ', p.last_name) AS "Paciente", 
	   UPPER(SUBSTRING(p.first_name FROM 1 FOR 3)) AS "Inciales",
	   CONCAT(d.first_name, ' ', d.last_name ) AS "Doctor"
FROM appointments a JOIN patients p
	ON a.patient_id = p.patient_id
	JOIN doctors d
	ON d.doctor_id = a.doctor_id 
WHERE p.patient_id = 1;

SELECT *
FROM doctors;

SELECT *
FROM appointments a RIGHT JOIN doctors d
	ON d.doctor_id = a.doctor_id;

DELETE FROM appointments 
WHERE appointment_id = 4;

SELECT CONCAT(p.first_name, ' ', p.last_name) AS "Paciente",
	   COUNT(p.first_name)
FROM appointments a JOIN patients p
	ON a.patient_id = p.patient_id
	JOIN doctors d
	ON d.doctor_id = a.doctor_id
GROUP BY (p.first_name, p.last_name) 
ORDER BY p.first_name ASC;

ALTER TABLE doctores
RENAME TO doctors; 