SELECT table_name
FROM information_schema.tables
WHERE table_name = 'uber_requests';
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'uber_requests';
CREATE TABLE uber_requests (
    request_id TEXT,
    pickup_point TEXT,
    driver_id TEXT,
    status TEXT,
    request_timestamp TEXT,
    drop_timestamp TEXT
);
SELECT COUNT(*) FROM uber_requests;
SELECT COUNT(*)
FROM uber_requests;

SELECT *
FROM uber_requests
LIMIT 10;

SELECT
    status,
    COUNT(*) AS total
FROM uber_requests
GROUP BY status
ORDER BY total DESC;

SELECT
    pickup_point,
    COUNT(*) AS requests
FROM uber_requests
GROUP BY pickup_point;

SELECT
    pickup_point,
    status,
    COUNT(*) AS total
FROM uber_requests
WHERE status <> 'Trip Completed'
GROUP BY pickup_point, status
ORDER BY total DESC;

SELECT
    COUNT(*) AS total_rows,
    COUNT(request_id) AS request_id_count,
    COUNT(driver_id) AS driver_id_count,
    COUNT(status) AS status_count,
    COUNT(request_timestamp) AS request_time_count,
    COUNT(drop_timestamp) AS drop_time_count
FROM uber_requests;

SELECT request_timestamp
FROM uber_requests
LIMIT 20;