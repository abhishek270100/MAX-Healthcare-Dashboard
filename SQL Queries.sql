CREATE DATABASE MAX_Hospital_Analytics;
GO
USE MAX_Hospital_Analytics;
GO

/*
QUESTION 1: Find the Total Number of Patients
*/
SELECT COUNT(Patient_ID) AS Total_Patients FROM Hospital_Data;
GO

/*
QUESTION 2: Calculate the Total Revenue
*/
SELECT SUM([Billing_Amount]) AS Total_Revenue FROM Hospital_Data;
GO

/*
QUESTION 3: Calculate the Average Billing Amount
*/
SELECT AVG([Billing_Amount]) AS Average_Billing FROM Hospital_Data;
GO

/*
QUESTION 4: Calculate the Average Feedback Rating
*/
SELECT AVG(Feedback) AS Average_Feedback FROM Hospital_Data;
GO

/*
QUESTION 5: Find Total Patients by Diagnosis
*/
SELECT Diagnosis, COUNT(*) AS Total_Patients FROM Hospital_Data GROUP BY Diagnosis ORDER BY Total_Patients DESC;
GO

/*
QUESTION 6: Analyze Bed Occupancy Distribution
*/
SELECT Bed_Occupancy, COUNT(*) AS Total_Patients FROM Hospital_Data GROUP BY Bed_Occupancy;
GO

/*
QUESTION 7: Calculate Revenue by Test
*/
SELECT Test, SUM([Billing_Amount]) AS Total_Revenue FROM Hospital_Data GROUP BY Test ORDER BY Total_Revenue DESC;
GO

/*
QUESTION 8: Calculate Revenue by Doctor
*/
SELECT Doctor, SUM([Billing_Amount]) AS Total_Revenue FROM Hospital_Data GROUP BY Doctor ORDER BY Total_Revenue DESC;
GO

/*
QUESTION 9: Count Patients by Bed Occupancy
*/
SELECT Bed_Occupancy, COUNT(*) AS Total_Patients FROM Hospital_Data GROUP BY Bed_Occupancy ORDER BY Total_Patients DESC;
GO

/*
QUESTION 10: Calculate Revenue by Diagnosis
*/
SELECT Diagnosis, SUM([Billing_Amount]) AS Revenue FROM Hospital_Data GROUP BY Diagnosis;
GO

/*
QUESTION 11: Count Patients Treated by Each Doctor
*/
SELECT Doctor, COUNT(*) AS Patients FROM Hospital_Data GROUP BY Doctor;
GO

/*
QUESTION 12: Calculate Monthly Revenue
*/
SELECT YEAR(Admit_Date) AS Yr, MONTH(Admit_Date) AS Mn, SUM([Billing_Amount]) AS Revenue FROM Hospital_Data GROUP BY YEAR(Admit_Date), MONTH(Admit_Date);
GO

/*
QUESTION 13: Calculate Monthly Patient Count
*/
SELECT YEAR(Admit_Date) AS Yr, MONTH(Admit_Date) AS Mn, COUNT(*) AS Patients FROM Hospital_Data GROUP BY YEAR(Admit_Date), MONTH(Admit_Date);
GO

/*
QUESTION 14: Compare Insurance Amount with Billing Amount
*/
SELECT SUM([Health_Insurance_Amount]) AS Insurance, SUM([Billing_Amount]) AS Billing FROM Hospital_Data;
GO

/*
QUESTION 15: Find Top 10 Highest Billing Patients
*/
SELECT TOP 10 Patient_ID, [Billing_Amount] FROM Hospital_Data ORDER BY [Billing_Amount] DESC;
GO

