-- Question: What is the 5-flight rolling average of sensor_4 for one engine?
SELECT engine_id, time_in_cycles, sensor_4,
       AVG(sensor_4) OVER (
           PARTITION BY engine_id
           ORDER BY time_in_cycles
           ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
       ) AS sensor_4_avg5
FROM telemetry
WHERE engine_id = 'FD001_train_1'
LIMIT 10