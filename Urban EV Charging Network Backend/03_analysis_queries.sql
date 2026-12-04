USE ev_charging_network;

-- Q1. Top Revenue-Generating Stations (INNER JOIN + GROUP BY + ORDER BY)

SELECT 
    s.station_name,
    s.area,
    COUNT(cs.session_id) AS total_sessions,
    SUM(cs.energy_kwh) AS total_kwh,
    SUM(cs.total_cost) AS total_revenue_inr
FROM stations s
INNER JOIN chargers c ON s.station_id = c.station_id
INNER JOIN charging_sessions cs ON c.charger_id = cs.charger_id
GROUP BY s.station_id, s.station_name, s.area
ORDER BY total_revenue_inr DESC;

-- Q2. High-Performing Stations Earning Over ₹1,000 (WHERE vs. HAVING)
-- Interview tip: WHERE filters raw rows BEFORE grouping; HAVING filters aggregated groups AFTER grouping.
SELECT 
    s.station_name,
    SUM(cs.total_cost) AS total_revenue_inr
FROM stations s
INNER JOIN chargers c ON s.station_id = c.station_id
INNER JOIN charging_sessions cs ON c.charger_id = cs.charger_id
WHERE cs.energy_kwh >= 20
GROUP BY s.station_id, s.station_name
HAVING SUM(cs.total_cost) > 1000;

-- Q3. Chargers That Have NEVER Been Used (LEFT JOIN + IS NULL)
-- Classic interview question!
SELECT 
    c.charger_id,
    s.station_name,
    c.connector_type,
    c.status
FROM chargers c
INNER JOIN stations s ON c.station_id = s.station_id
LEFT JOIN charging_sessions cs ON c.charger_id = cs.charger_id
WHERE cs.session_id IS NULL;

-- Q4. Offline / Maintenance Chargers With Active Tickets (Multi-table JOIN + WHERE)
SELECT 
    s.station_name,
    c.charger_id,
    c.status,
    mt.issue_description,
    mt.ticket_status
FROM chargers c
INNER JOIN stations s ON c.station_id = s.station_id
INNER JOIN maintenance_tickets mt ON c.charger_id = mt.charger_id
WHERE c.status IN ('Offline', 'Maintenance')
  AND mt.ticket_status != 'Resolved';

-- Q5. Peak Charging Hours of the Day (Date/Time Extraction + Aggregation)
SELECT 
    HOUR(start_time) AS hour_of_day,
    COUNT(*) AS sessions_started,
    ROUND(AVG(energy_kwh), 2) AS avg_kwh
FROM charging_sessions
GROUP BY HOUR(start_time)
ORDER BY sessions_started DESC;

-- Q6. CRUD Operations: Mark a Repaired Charger Back Online (UPDATE) & Clean Old Resolved Tickets (DELETE)
UPDATE chargers
SET status = 'Available'
WHERE charger_id = 7;

UPDATE maintenance_tickets
SET ticket_status = 'Resolved'
WHERE charger_id = 7 AND ticket_status = 'In_Progress';

DELETE FROM maintenance_tickets
WHERE ticket_status = 'Resolved' AND reported_at < '2026-12-01';