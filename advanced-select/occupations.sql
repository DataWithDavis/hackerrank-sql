-- Problem: Occupations
-- Link: https://www.hackerrank.com/challenges/occupations/problem
-- Task: Pivot OCCUPATIONS into Doctor, Professor, Singer, Actor columns with names sorted alphabetically, NULL when a column runs out
-- Approach: ROW_NUMBER() OVER (PARTITION BY Occupation ORDER BY Name) numbers names within each job; GROUP BY that number and MAX(CASE ...) spreads names into columns (pivot)

SELECT
  MAX(CASE WHEN Occupation = 'Doctor'    THEN Name END),
  MAX(CASE WHEN Occupation = 'Professor' THEN Name END),
  MAX(CASE WHEN Occupation = 'Singer'    THEN Name END),
  MAX(CASE WHEN Occupation = 'Actor'     THEN Name END)
FROM (
  SELECT Name, Occupation,
         ROW_NUMBER() OVER (PARTITION BY Occupation ORDER BY Name) AS rn
  FROM OCCUPATIONS
) AS t
GROUP BY rn
ORDER BY rn;
