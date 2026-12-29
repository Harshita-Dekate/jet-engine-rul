-- Question: How do sensor_4 and sensor_11 differ between healthstates?
SELECT health_state,
       COUNT(*) AS total_rows,
       ROUND(AVG(sensor_4), 2) AS avg_sensor_4,
       ROUND(AVG(sensor_11), 2) AS avg_sensor_11
FROM telemetry
WHERE subset = 'FD001' AND split = 'train'
GROUP BY health_state
