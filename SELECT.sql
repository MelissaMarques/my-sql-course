SELECT 
    PatientId
    , AdmittedDate
    , DischargeDate
    , DATEADD (WEEK, -2, AdmittedDate) AS ReminderDate
    , DATEDIFF(DAY, AdmittedDate, DischargeDate) As LengthOfStay
    , Hospital 
    , Ward
FROM PatientStay
WHERE Hospital NOT IN ('Kingston','PRUH')
ORDER BY AdmittedDate ASC, DischargeDate DESC, PatientId DESC

SELECT COUNT (*) AS NumbPatients FROM PatientStay

SELECT TOP 5
    Hospital, Ward
    ,COUNT (*) AS NumbPatients
    ,SUM (Tariff) AS TotalTariff
    ,AVG (Tariff) As AverageTariff
FROM PatientStay
GROUP BY Hospital, Ward
ORDER BY TotalTariff DESC

SELECT 
    ps. AdmittedDate
    ,ps.PatientId
    ,ps.Hospital 
FROM PatientStay ps

Select * from PatientStay ps LEFT JOIN DimHospital h ON ps.Hospital = h.Hospital


Select 
    ps.PatientId
    , ps.AdmittedDate
    , ps.Hospital
    , h.Hospital
    , h.HospitalType
FROM PatientStay ps FULL OUTER JOIN DimHospitalBad h ON ps.Hospital = h.Hospital


 
Select 
    ps.PatientId
    , ps.Ethnicity
    , COALESCE (ps.Ethnicity,'missing') AS EthISNULL
    , COUNT (PS.PatientId) AS Num1
FROM PatientStay ps
-- WHERE ps.Ethnicity IS NULL


SELECT DISTINCT Ethnicity FROM PatientStay










--SELECT ps.*, h.HospitalType FROM PatientStay ps JOIN DimHospital h ON ps.Hospital = h.Hospital














--SELECT * FROM DimHospital




-- SELECT DATEADD (week, -2, '2024-02-28') AS Result
--AND AdmittedDate BETWEEN '2024-02-26' AND '2024-02-28'
--AND Ward LIKE 'D%'
-- AND Ward IN ('Day Surgery','General Surgery')
-- AND Ward = 'Dermatology'