CREATE DATABASE BTTH_SS10;

USE BTTH_SS10;

CREATE TABLE Patients (
	Patient_ID 	VARCHAR(5) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID VARCHAR(5),
    Heart_Rate INT CHECK (Heart_Rate > 0),
    Blood_Pressure VARCHAR(10),
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);
CREATE INDEX idx_patient_id_record_time
ON Vitals_Logs (Patient_ID,Record_Time);

CREATE VIEW ER_Dashboard_View
AS
SELECT
	v.Log_ID,
    v.Patient_ID,
    v.Blood_Pressure,
    v.Record_Time,
    p.Full_name,
    p.Admission_Time,
	CASE
		WHEN v.Heart_Rate IS NULL THEN'PENDING'
        ELSE v.Heart_Rate 
	END AS Heart_Rate,
	CASE 
		WHEN v.Heart_Rate>120 OR v.Heart_Rate <50 THEN'CRITICAL'
        ELSE 'STABLE'
	END AS Urgency_Level
FROM Vitals_Logs v
JOIN Patients p
ON v.Patient_ID = p.Patient_ID;

SELECT *
FROM ER_Dashboard_View;

UPDATE ER_Dashboard_View
SET Heart_Rate = 200
WHERE Patient_ID = 'BN001';