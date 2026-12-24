-- Customer Support Analytics
-- Data Profiling

-- Check total number of raw records
SELECT COUNT(*) AS total_rows
FROM support_tickets_raw;

-- Preview the raw dataset
SELECT *
FROM support_tickets_raw
LIMIT 10;

-- Identify duplicate ticket IDs
SELECT
    ticket_id,
    COUNT(*) AS occurrence_count
FROM support_tickets_raw
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC;

-- Check for missing ticket types
SELECT COUNT(*) AS missing_ticket_type
FROM support_tickets_raw
WHERE ticket_type IS NULL;

-- Check for missing technicians
SELECT COUNT(*) AS missing_technician
FROM support_tickets_raw
WHERE technician IS NULL;