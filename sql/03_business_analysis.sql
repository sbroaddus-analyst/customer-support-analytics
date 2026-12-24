-- Customer Support Operational Performance Analysis
-- Author: Shalisha Broaddus
-- Platform: PostgreSQL | Source: support_tickets_clean (synthetic data)
-- Scope: workload, completion time, SLA compliance and data validation.
-- Resolved and Closed are treated as completed; Escalated is not.
-- SLA compliance for completed tickets means completion at or before deadline.
-- All queries are read-only. Technician productivity is outside scope.

-- 1. Operational KPIs
SELECT
    COUNT(*) AS total_tickets,
    SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END) AS completed_tickets,
    SUM(CASE WHEN status = 'Escalated' THEN 1 ELSE 0 END) AS escalated_tickets,
    ROUND(SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0), 2) AS completion_rate,
    ROUND(SUM(CASE WHEN status = 'Escalated' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0), 2) AS escalation_rate,
    ROUND(AVG(CASE WHEN status IN ('Resolved', 'Closed') THEN completion_hours END), 2)
        AS avg_completion_hours,
    ROUND(SUM(CASE WHEN sla_met = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0), 2) AS recorded_sla_compliance_rate,
    ROUND(SUM(CASE WHEN status IN ('Resolved', 'Closed') AND sla_met = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END), 0), 2)
        AS completed_sla_compliance_rate
FROM support_tickets_clean;

-- 2. Workload and average completion time by ticket type
-- Workload includes all statuses; average duration includes completed tickets only.
SELECT ticket_type,
    COUNT(*) AS ticket_count,
    ROUND(COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM support_tickets_clean), 0), 2) AS workload_percentage,
    ROUND(AVG(CASE WHEN status IN ('Resolved', 'Closed') THEN completion_hours END), 2)
        AS avg_completion_hours
FROM support_tickets_clean
GROUP BY ticket_type
ORDER BY ticket_count DESC, ticket_type;

-- 3. Workload, completion time and SLA performance by priority
-- SLA rates use completed tickets as the denominator.
SELECT priority,
    COUNT(*) AS ticket_count,
    ROUND(COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM support_tickets_clean), 0), 2) AS workload_percentage,
    SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END) AS completed_tickets,
    ROUND(AVG(CASE WHEN status IN ('Resolved', 'Closed') THEN completion_hours END), 2)
        AS avg_completion_hours,
    ROUND(SUM(CASE WHEN status IN ('Resolved', 'Closed') AND sla_met = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END), 0), 2)
        AS completed_sla_compliance_rate,
    ROUND(SUM(CASE WHEN status IN ('Resolved', 'Closed') AND sla_met = 'No' THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(SUM(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 ELSE 0 END), 0), 2)
        AS completed_sla_failure_rate
FROM support_tickets_clean
GROUP BY priority
ORDER BY completed_sla_compliance_rate ASC NULLS LAST;

-- 4. Validate completed-ticket SLA data before interpreting performance.
-- Missing/invalid indicators are counted separately from outcome discrepancies.
SELECT COUNT(*) AS completed_tickets_checked,
    COUNT(*) FILTER (WHERE completion_hours IS NULL OR sla_hours IS NULL) AS missing_sla_data,
    COUNT(*) FILTER (WHERE sla_met IS NULL OR sla_met NOT IN ('Yes', 'No')) AS invalid_sla_indicators,
    COUNT(*) FILTER (WHERE completion_hours IS NOT NULL AND sla_hours IS NOT NULL
        AND sla_met IN ('Yes', 'No')
        AND sla_met <> CASE WHEN completion_hours <= sla_hours THEN 'Yes' ELSE 'No' END)
        AS sla_discrepancies
FROM support_tickets_clean
WHERE status IN ('Resolved', 'Closed');

-- 5. Confirm escalation indicator agrees with recorded status.
-- This is a snapshot, not a history of escalation events.
SELECT status, escalated, COUNT(*) AS ticket_count
FROM support_tickets_clean
GROUP BY status, escalated
ORDER BY status, escalated;
