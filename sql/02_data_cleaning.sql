-- Customer Support Analytics
-- Data Cleaning

-- Create a separate table for data cleaning
CREATE TABLE support_tickets_clean AS
SELECT *
FROM support_tickets_raw;

-- Verify the record count before cleaning
SELECT COUNT(*) AS total_rows
FROM support_tickets_clean;

-- Remove duplicate ticket records using ROW_NUMBER and ctid
DELETE FROM support_tickets_clean
WHERE ctid IN (
    SELECT ctid
    FROM (
        SELECT ctid,
            ROW_NUMBER() OVER (
                PARTITION BY ticket_id
                ORDER BY ctid
            ) AS row_num
        FROM support_tickets_clean
    ) AS ranked_tickets
    WHERE row_num > 1
);

-- Verify record count after deduplication
SELECT COUNT(*) AS total_records
FROM support_tickets_clean;

-- Confirm no duplicate Ticket IDs remain
SELECT ticket_id, COUNT(*)
FROM support_tickets_clean
GROUP BY ticket_id
HAVING COUNT(*) > 1;

-- Identify records with missing ticket types
SELECT *
FROM support_tickets_clean
WHERE ticket_type IS NULL;


-- Replace missing ticket types with Unknown

UPDATE support_tickets_clean
SET ticket_type = 'Unknown'
WHERE ticket_type IS NULL;


-- Verify no missing ticket types remain
SELECT COUNT(*)
FROM support_tickets_clean
WHERE ticket_type IS NULL;


-- Verify records classified as Unknown
SELECT COUNT(*)
FROM support_tickets_clean
WHERE ticket_type = 'Unknown';

-- Identify records with missing technicians
SELECT *
FROM support_tickets_clean
WHERE technician IS NULL;


-- Replace missing technician values with Unknown
UPDATE support_tickets_clean
SET technician = 'Unknown'
WHERE technician IS NULL;


-- Verify no missing technician values remain
SELECT COUNT(*)
FROM support_tickets_clean
WHERE technician IS NULL;


-- Verify technicians classified as Unknown
SELECT COUNT(*)
FROM support_tickets_clean
WHERE technician = 'Unknown';

-- Update negative completion hours using calculated values
UPDATE support_tickets_clean
SET completion_hours = ROUND(
    (EXTRACT(EPOCH FROM (resolved_date - created_date)) / 3600)::numeric, 2
)
WHERE completion_hours < 0;


-- Verify no negative completion hours remain
SELECT COUNT(*)
FROM support_tickets_clean
WHERE completion_hours < 0;


-- Validate the three corrected ticket records
SELECT ticket_id, completion_hours
FROM support_tickets_clean
WHERE ticket_id IN ('TKT-10462', 'TKT-10910', 'TKT-11078');

-- Standardize inconsistent priority capitalization
UPDATE support_tickets_clean
SET priority = INITCAP(priority)
WHERE priority <> INITCAP(priority);


-- Verify standardized priority categories and counts
SELECT priority, COUNT(*) AS ticket_count
FROM support_tickets_clean
GROUP BY priority;


-- Confirm no inconsistent priority capitalization remains
SELECT COUNT(priority)
FROM support_tickets_clean
WHERE priority <> INITCAP(priority);

-- Identify SLA categories and record counts
SELECT sla_met, COUNT(*) AS ticket_count
FROM support_tickets_clean
GROUP BY sla_met;

-- Standardize inconsistent SLA capitalization
UPDATE support_tickets_clean
SET sla_met = INITCAP(sla_met)
WHERE sla_met <> INITCAP(sla_met);

-- Verify standardized SLA categories and counts
SELECT sla_met, COUNT(*) AS ticket_count
FROM support_tickets_clean
GROUP BY sla_met;

-- Confirm no inconsistent SLA capitalization remains
SELECT COUNT(*)
FROM support_tickets_clean
WHERE sla_met <> INITCAP(sla_met);

-- Compare raw and cleaned dataset record counts

SELECT 'Raw Dataset' AS dataset,
       COUNT(*) AS total_records
FROM support_tickets_raw

UNION ALL

SELECT 'Clean Dataset' AS dataset,
       COUNT(*) AS total_records
FROM support_tickets_clean;


-- Generate consolidated data-quality validation report

SELECT 'Total records' AS validation_check,
       COUNT(*) AS result
FROM support_tickets_clean

UNION ALL

SELECT 'Unique Ticket IDs',
       COUNT(DISTINCT ticket_id)
FROM support_tickets_clean

UNION ALL

SELECT 'Missing ticket types',
       COUNT(*)
FROM support_tickets_clean
WHERE ticket_type IS NULL

UNION ALL

SELECT 'Missing technicians',
       COUNT(*)
FROM support_tickets_clean
WHERE technician IS NULL

UNION ALL

SELECT 'Negative completion hours',
       COUNT(*)
FROM support_tickets_clean
WHERE completion_hours < 0

UNION ALL

SELECT 'Unique priority categories',
       COUNT(DISTINCT priority)
FROM support_tickets_clean

UNION ALL

SELECT 'Unique SLA categories',
       COUNT(DISTINCT sla_met)
FROM support_tickets_clean

UNION ALL

SELECT 'Unknown ticket types',
       COUNT(*)
FROM support_tickets_clean
WHERE ticket_type = 'Unknown'

UNION ALL

SELECT 'Unknown technicians',
       COUNT(*)
FROM support_tickets_clean
WHERE technician = 'Unknown';


-- Validate permitted priority and SLA categories

SELECT 'Invalid priority values' AS validation_check,
       COUNT(*) AS result
FROM support_tickets_clean
WHERE priority NOT IN ('Critical', 'High', 'Medium', 'Low')
   OR priority IS NULL

UNION ALL

SELECT 'Invalid SLA values',
       COUNT(*)
FROM support_tickets_clean
WHERE sla_met NOT IN ('Yes', 'No')
   OR sla_met IS NULL;