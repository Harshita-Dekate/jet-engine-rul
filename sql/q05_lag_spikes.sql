-- Question: In which flights did sensor_4 change suddenly for one engine?

WITH changes AS (
    SELECT engine_id, time_in_cycles, split,
           sensor_4 - LAG(sensor_4) OVER (
               PARTITION BY engine_id ORDER BY time_in_cycles
           ) AS change
    FROM telemetry
    WHERE subset = 'FD001'
),
limits AS (
    SELECT 3 * AVG(ABS(change)) AS threshold
    FROM changes
    WHERE split = 'train'
)
SELECT engine_id, time_in_cycles, change, threshold,
       CASE WHEN ABS(change) > threshold THEN 1 ELSE 0 END AS spike
FROM changes, limits
WHERE engine_id = 'FD001_train_1'
ORDER BY ABS(change) DESC
LIMIT 10
