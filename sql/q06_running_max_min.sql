-- Question: What are the highest and lowest sensor_4 values seen so far for one engine?
SELECT engine_id, time_in_cycles, sensor_4,
       MAX(sensor_4) OVER w AS max_so_far,
       MIN(sensor_4) OVER w AS min_so_far
FROM telemetry
WHERE engine_id = 'FD001_train_1'
WINDOW w AS (
    PARTITION BY engine_id
    ORDER BY time_in_cycles
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)
LIMIT 10