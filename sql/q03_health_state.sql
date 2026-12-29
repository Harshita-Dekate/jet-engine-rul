-- Question: How many training rows are Critical, Warning or Healthy in each subset?
WITH labelled AS (
    SELECT subset,
           CASE
               WHEN rul < 30 THEN 'Critical'
               WHEN rul <= 75 THEN 'Warning'
               ELSE 'Healthy'
           END AS state
    FROM telemetry
    WHERE split = 'train'
)
SELECT subset, state, COUNT(*) AS total
FROM labelled
GROUP BY subset, state