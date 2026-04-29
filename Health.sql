CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    patient_phone VARCHAR(15)
);

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    appointment_datetime DATETIME,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
);

CREATE TABLE Consultation (
    consultation_id INT PRIMARY KEY,
    appointment_id INT,
    notes VARCHAR(255),
    FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id)
);

CREATE TABLE Consultation_Doctor (
    consultation_id INT,
    doctor_id INT,
    contribution VARCHAR(100),
    PRIMARY KEY (consultation_id, doctor_id),
    FOREIGN KEY (consultation_id) REFERENCES Consultation(consultation_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Diagnosis (
    diagnosis_id INT PRIMARY KEY,
    diagnosis_name VARCHAR(100)
);

CREATE TABLE Consultation_Diagnosis (
    consultation_id INT,
    diagnosis_id INT,
    PRIMARY KEY (consultation_id, diagnosis_id),
    FOREIGN KEY (consultation_id) REFERENCES Consultation(consultation_id),
    FOREIGN KEY (diagnosis_id) REFERENCES Diagnosis(diagnosis_id)
);

CREATE TABLE Medicine (
    medicine_id INT PRIMARY KEY,
    medicine_name VARCHAR(100),
    medicine_price DECIMAL(10,2)
);

CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    consultation_id INT,
    FOREIGN KEY (consultation_id) REFERENCES Consultation(consultation_id)
);

CREATE TABLE Prescription_Medicine (
    prescription_id INT,
    medicine_id INT,
    dosage VARCHAR(50),
    duration VARCHAR(50),
    PRIMARY KEY (prescription_id, medicine_id),
    FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id)
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    consultation_id INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (consultation_id) REFERENCES Consultation(consultation_id)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    bill_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    payment_status VARCHAR(50),
    FOREIGN KEY (bill_id) REFERENCES Billing(bill_id)
);

CREATE TABLE FollowUp (
    followup_id INT PRIMARY KEY,
    consultation_id INT,
    previous_consultation_id INT,
    FOREIGN KEY (consultation_id) REFERENCES Consultation(consultation_id),
    FOREIGN KEY (previous_consultation_id) REFERENCES Consultation(consultation_id)
);



INSERT INTO Patient VALUES 
(1, 'Ravi Kumar', '9876543210'),
(2, 'Anita Sharma', '9123456780'),
(3, 'Rahul Verma', '9988776655'),
(4, 'Sneha Reddy', '9012345678'),
(5, 'Kiran Das', '9090909090');


INSERT INTO Department VALUES 
(1, 'Cardiology'),
(2, 'General Medicine'),
(3, 'Neurology'),
(4, 'Orthopedics'),
(5, 'Dermatology');


INSERT INTO Doctor VALUES 
(1, 'Dr. Rao', 1),
(2, 'Dr. Mehta', 2),
(3, 'Dr. Singh', 3),
(4, 'Dr. Patel', 4),
(5, 'Dr. Khan', 5);


INSERT INTO Appointment VALUES 
(1, 1, '2026-04-28 10:00:00'),
(2, 2, '2026-04-28 11:00:00'),
(3, 3, '2026-04-29 09:30:00'),
(4, 4, '2026-04-29 12:00:00'),
(5, 5, '2026-04-30 14:00:00');


INSERT INTO Consultation VALUES 
(101, 1, 'Routine checkup'),
(102, 2, 'Follow-up'),
(103, 3, 'Headache issue'),
(104, 4, 'Fracture review'),
(105, 5, 'Skin allergy');


INSERT INTO Consultation_Doctor VALUES 
(101, 1, 'Primary'),
(101, 2, 'Assistant'),
(102, 2, 'Primary'),
(103, 3, 'Primary'),
(104, 4, 'Primary'),
(105, 5, 'Primary');


INSERT INTO Diagnosis VALUES 
(1, 'Fever'),
(2, 'Hypertension'),
(3, 'Migraine'),
(4, 'Fracture'),
(5, 'Allergy');


INSERT INTO Consultation_Diagnosis VALUES 
(101, 1),
(101, 2),
(102, 2),
(103, 3),
(104, 4),
(105, 5);


INSERT INTO Medicine VALUES 
(1, 'Paracetamol', 10.00),
(2, 'Amlodipine', 25.00),
(3, 'Sumatriptan', 50.00),
(4, 'Calcium', 20.00),
(5, 'Antihistamine', 15.00);


INSERT INTO Prescription VALUES 
(201, 101),
(202, 102),
(203, 103),
(204, 104),
(205, 105);


INSERT INTO Prescription_Medicine VALUES 
(201, 1, '2/day', '5 days'),
(201, 2, '1/day', '10 days'),
(202, 2, '1/day', '7 days'),
(203, 3, '1/day', '5 days'),
(204, 4, '2/day', '15 days'),
(205, 5, '1/day', '3 days');

INSERT INTO Billing VALUES 
(301, 101, 500.00),
(302, 102, 300.00),
(303, 103, 400.00),
(304, 104, 600.00),
(305, 105, 200.00);


INSERT INTO Payment VALUES 
(401, 301, 200.00, '2026-04-28', 'Partial'),
(402, 302, 300.00, '2026-04-28', 'Paid'),
(403, 303, 100.00, '2026-04-29', 'Partial'),
(404, 304, 0.00, '2026-04-29', 'Pending'),
(405, 305, 200.00, '2026-04-30', 'Paid');


INSERT INTO FollowUp VALUES 
(501, 102, 101),
(502, 103, 102),
(503, 104, 103),
(504, 105, 104),
(505, 101, 105);



SELECT p.patient_name, d.doctor_name, dg.diagnosis_name, m.medicine_name
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Consultation c ON a.appointment_id = c.appointment_id
JOIN Consultation_Doctor cd ON c.consultation_id = cd.consultation_id
JOIN Doctor d ON cd.doctor_id = d.doctor_id
LEFT JOIN Consultation_Diagnosis cdg ON c.consultation_id = cdg.consultation_id
LEFT JOIN Diagnosis dg ON cdg.diagnosis_id = dg.diagnosis_id
LEFT JOIN Prescription pr ON c.consultation_id = pr.consultation_id
LEFT JOIN Prescription_Medicine pm ON pr.prescription_id = pm.prescription_id
LEFT JOIN Medicine m ON pm.medicine_id = m.medicine_id
WHERE p.patient_id = 1;


SELECT d.doctor_name, COUNT(*) AS total
FROM Doctor d
JOIN Consultation_Doctor cd ON d.doctor_id = cd.doctor_id
GROUP BY d.doctor_name
ORDER BY total DESC
LIMIT 1;

SELECT p.patient_name, SUM(b.total_amount - IFNULL(pay.amount,0)) AS due
FROM Patient p
JOIN Appointment a ON p.patient_id = a.patient_id
JOIN Consultation c ON a.appointment_id = c.appointment_id
JOIN Billing b ON c.consultation_id = b.consultation_id
LEFT JOIN Payment pay ON b.bill_id = pay.bill_id
GROUP BY p.patient_name
HAVING due > 0;

START TRANSACTION;

INSERT INTO Consultation VALUES (106, 1, 'Checkup');
INSERT INTO Consultation_Diagnosis VALUES (106, 1);
INSERT INTO Prescription VALUES (206, 106);
INSERT INTO Prescription_Medicine VALUES (206, 1, '2/day', '5 days');
INSERT INTO Billing VALUES (306, 106, 450);
INSERT INTO Payment VALUES (406, 306, 0, '2026-05-01', 'Pending');

COMMIT;