# QUERY FOR DUPLICATED VALUES ON REM_REPORTS


SELECT 
    num_report, 
    COUNT(num_report)
FROM
    rem_reports
WHERE deleted=0 AND type_report = 0
GROUP BY num_report
HAVING COUNT(num_report) >= 2;