SELECT FirstName, LastNjame, Age 
FROM Students 
WHERE Age > 20;
SELECT CONCAT(FirstName, ' ', LastName) AS FullName 
FROM Students;
SELECT EnrollmentDate, COUNT(*) AS TotalEnrolled 
FROM Students 
GROUP BY EnrollmentDate;
SELECT FirstName, Age,
       CASE 
           WHEN Age >= 21 THEN 'Full Adult'
           ELSE 'Young Adult'
       END AS AgeGroup
FROM Students;
SELECT FirstName, EnrollmentDate 
FROM Students 
WHERE EnrollmentDate > '2026-09-02';
ALTER TABLE Students 
ADD Email VARCHAR(100);
TRUNCATE TABLE Students;


SELECT COUNT(*) AS TotalStudents 
FROM Students;
SELECT AVG(Age) AS AverageAge 
FROM Students;
SELECT FirstName, LastName 
FROM Students 
WHERE EnrollmentDate = '2026-09-01';
SELECT LastName, FirstName 
FROM Students 
ORDER BY LastName ASC;
UPDATE Students 
SET Age = 22 
WHERE StudentID = 2;
SELECT FirstName, LastName 
FROM Students 
WHERE LastName LIKE 'D%' OR LastName LIKE 'G%';
SELECT FirstName, LastName, Age 
FROM Students 
WHERE Age BETWEEN 20 AND 22;
SELECT MAX(EnrollmentDate) AS LatestEnrollment 
FROM Students;
DELETE FROM Students 
WHERE StudentID = 3;
SELECT FirstName, LastName, Age 
FROM Students 
ORDER BY Age ASC 
LIMIT 1;

