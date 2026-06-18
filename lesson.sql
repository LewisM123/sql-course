/*
Example lesson stub
Name: LM
date: 18/06/26

*/
--This is my select statement
SELECT
	ps.PatientId
	
	,ps.Hospital
	
	,ps.Ward
	
	,DATEADD(WEEK, -2, ps.AdmittedDate) AS ReminderDate
	
	,ps.AdmittedDate
	
	,ps.dischargeDate
	
	,DATEDIFF(DAY, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
	
	,ps.Tariff
FROM
	PatientStay ps
WHERE ps.Hospital IN ('Kingston', 'PRUH')
--AND ps.ward LIKE '%Surgery'
--AND ps.AdmittedDate BETWEEN '2024-02-27'AND '2024-02-29'
ORDER BY ps.Tariff DESC , ps.PatientId DESC


SELECT
	ps.Hospital
	,ps.Ward
	
	,COUNT(*) AS NumberOfPatients 
	
	,SUM(ps.Tariff) AS TotalTariff
	
	,AVG(ps.Tariff) AS AverageTariff
FROM
	PatientStay ps
GROUP BY ps.Hospital , ps.Ward
ORDER BY TotalTariff DESC


SELECT
	ps.PatientId	
	,ps.hospital
	,h.Hospital	
	,h.HospitalType
	,ps.Tariff * 1.5 AS Budget
FROM
	PatientStay ps
	RIGHT JOIN
	DimHospitalBad h
	ON 
	ps.Hospital = h.Hospital