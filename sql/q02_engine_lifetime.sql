-- Question: What is the shortest, longest and average lifetime of train engines in each subset?
SELECT subset,
       MIN(max_cycle) AS shortest,
       MAX(max_cycle) AS longest,
       ROUND(AVG(max_cycle), 1) AS average
FROM engines
WHERE split = 'train'
GROUP BY subset