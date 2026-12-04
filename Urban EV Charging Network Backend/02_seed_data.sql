USE ev_charging_network;

INSERT INTO stations (station_name, area, total_bays) VALUES
('BKC G-Block Fast Hub', 'BKC', 6),
('Phoenix Marketcity Hub', 'Kurla', 4),
('Hiranandani EV Plaza', 'Powai', 4),
('MIDC Tech Park Hub', 'Andheri East', 5);

INSERT INTO chargers (station_id, connector_type, power_kw, rate_per_kwh, status) VALUES
(1, 'CCS2', 60.00, 20.00, 'Available'),
(1, 'CCS2', 50.00, 18.00, 'In_Use'),
(2, 'CCS2', 30.00, 17.00, 'Available'),
(2, 'Type 2', 22.00, 15.00, 'Offline'),
(3, 'CCS2', 50.00, 19.00, 'Available'),
(4, 'Type 2', 22.00, 15.00, 'Available'),   -- Unused charger (edge case)
(4, 'CCS2', 60.00, 21.00, 'Maintenance');

INSERT INTO vehicles (owner_name, model_name, battery_kwh, registration_no) VALUES
('Aarav Mehta', 'Tata Nexon EV', 40.50, 'MH02EV1021'),
('Priya Nair', 'MG ZS EV', 50.30, 'MH03EV4490'),
('Rohan Kulkarni', 'Hyundai Creta EV', 51.40, 'MH01EV7782'),
('Sneha Desai', 'Mahindra XEV 9e', 59.00, 'MH04EV3315');

INSERT INTO charging_sessions (charger_id, vehicle_id, start_time, end_time, energy_kwh, total_cost) VALUES
(1, 1, '2026-12-01 09:15:00', '2026-12-01 10:05:00', 28.00, 560.00),
(1, 4, '2026-12-01 18:10:00', '2026-12-01 19:00:00', 42.00, 840.00),
(2, 2, '2026-12-01 18:30:00', '2026-12-01 19:20:00', 35.00, 630.00),
(3, 3, '2026-12-02 13:00:00', '2026-12-02 14:10:00', 30.00, 510.00),
(5, 1, '2026-12-02 18:45:00', '2026-12-02 19:30:00', 25.00, 475.00),
(1, 2, '2026-12-03 18:05:00', '2026-12-03 18:55:00', 38.00, 760.00),
(5, 4, '2026-12-03 20:00:00', '2026-12-03 21:00:00', 45.00, 855.00);

INSERT INTO maintenance_tickets (charger_id, issue_description, reported_at, ticket_status) VALUES
(4, 'Network telemetry timeout - charger offline', '2026-12-02 11:20:00', 'Open'),
(7, 'CCS2 connector latch sensor fault', '2026-12-03 14:40:00', 'In_Progress'),
(1, 'Touchscreen calibration glitch', '2026-11-28 08:00:00', 'Resolved');