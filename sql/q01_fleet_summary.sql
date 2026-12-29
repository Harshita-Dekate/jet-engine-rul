 -- Question: How many engines are in each subset and split?
SELECT subset, split, COUNT(*) AS engines
FROM engines
GROUP BY subset, split