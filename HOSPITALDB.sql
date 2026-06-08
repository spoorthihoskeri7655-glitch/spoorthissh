SELECT * FROM Patients;
SELECT COUNT(*) AS Minor_Patient_Count 
FROM Patients 
WHERE Age < 18;
SELECT PatientName FROM Patients WHERE PatientName LIKE '% %' AND PatientName NOT LIKE '% % %';
SELECT PatientName, Age FROM Patients WHERE Age BETWEEN 30 AND 50;
SELECT PatientName, Department, Age FROM Patients WHERE Department = 'Cardiology' OR Age > 60;
SELECT PatientName, BillAmount FROM PatieSELECTnts WHERE BillAmount LIKE '%.50';
SELECT PatientName, AdmissionDate FROM Patients WHERE AdmissionDate >= '2026-05-08';
SELECT PatientName, AdmissionDate FROM Patients WHERE AdmissionDate >= '2026-05-05';
SELECT PatientName FROM Patients WHERE PatientName LIKE '% M%';
SELECT PatientName FROM Patients WHERE PatientName LIKE '% %';
SELECT PatientName, Department FROM Patients WHERE Department IN ('Cardiology', 'Neurology');
SELECT MAX(BillAmount) AS MaxYoungPatientBill FROM Patients WHERE Age < 50;
SELECT AVG(BillAmount) AS AdjustedAvgBill FROM Patients WHERE Age <= 100;
SELECT MIN(BillAmount) AS LowestBill FROM Patients;
SELECT Department, COUNT(*) AS HighBillCount FROM Patients WHERE BillAmount > 500.00 GROUP BY Department;
SELECT (MAX(BillAmount) - AVG(BillAmount)) AS Deflection FROM Patients;
SELECT (MAX(BillAmount) - MIN(BillAmount)) AS BillSpread FROM Patients;
SELECT PatientName, BillAmount, (BillAmount * 1.12) AS BillWithTax FROM Patients;
SELECT COUNT(*) AS DecimalBills FROM Patients WHERE BillAmount != ROUND(BillAmount, 0);
SELECT PatientName, CEIL(BillAmount) AS RoundedUpBill FROM Patients;
SELECT MAX(LENGTH(Department)) AS LongestDeptLength FROM Patients;
SELECT SUM(BillAmount) AS SeniorRevenue FROM Patients WHERE Age >= 60;
SELECT CONCAT('HOSP-', PatientID) AS DisplayID, PatientName FROM Patients;
SELECT DISTINCT SUBSTRING(Department, 1, 3) AS DeptCode FROM Patients;
SELECT DISTINCT UPPER(SUBSTRING(Department, 1, 3)) AS DeptCode FROM Patients;
SELECT REVERSE(PatientName) AS ReversedName FROM Patients;
SELECT PatientName, BillAmount,
       CASE 
           WHEN BillAmount < 500.00 THEN 'Budget'
           WHEN BillAmount BETWEEN 500.00 AND 1500.00 THEN 'Moderate'
           ELSE 'Premium'
       END AS BillTier
FROM Patients;
SELECT REPLACE(Department, 'Medicine', 'Care') AS NewDeptName FROM Patients WHERE Department = 'General Medicine';
SELECT SUM(LENGTH(PatientName)) AS TotalStringLength FROM Patients;
SELECT SUBSTRING_INDEX(PatientName, ' ', 1) AS FirstName, Department FROM Patients;
SELECT PatientName FROM Patients WHERE PatientName LIKE '%t';
UPDATE Patients SET AdmissionDate = DATE_ADD(AdmissionDate, INTERVAL 7 DAY);
SELECT PatientName, CASE WHEN Age > 50 AND Department IN ('Cardiology', 'Neurology') THEN 'High Risk' ELSE 'Normal' END AS RiskLevel FROM Patients;
SELECT Department FROM Patients GROUP BY Department HAVING MIN(BillAmount) > 400.00;
SELECT Department FROM Patients GROUP BY Department HAVING MAX(BillAmount) > 1000.00;
ALTER TABLE Patients ADD MedicalNotes VARCHAR(255) DEFAULT 'None';
UPDATE Patients SET BillAmount = BillAmount + 50.00 WHERE Department = 'General Medicine';
UPDATE Patients SET BillAmount = BillAmount - 50.00 WHERE AdmissionDate <= '2026-05-05';
SELECT MIN(AdmissionDate) AS FirstAdmission FROM Patients;
SELECT PatientName, MONTHNAME(AdmissionDate) AS MonthName FROM Patients;
UPDATE Patients SET BillAmount = 0.00 WHERE Age < 30;
SELECT * FROM Patients WHERE PatientID % 2 != 0;






