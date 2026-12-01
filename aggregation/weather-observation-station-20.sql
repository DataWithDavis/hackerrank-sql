-- Problem: Weather Observation Station 20
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-20/problem
-- Task: Median of LAT_N, rounded to 4 decimals
-- Approach: MySQL has no MEDIAN(); the median is the value with as many smaller values as bigger ones. Correlated subqueries count both sides for each row (works because STATION has an odd row count; with an even count, average the two middle values)

SELECT ROUND(S.LAT_N, 4)
FROM STATION S
WHERE (SELECT COUNT(*) FROM STATION WHERE LAT_N < S.LAT_N)
    = (SELECT COUNT(*) FROM STATION WHERE LAT_N > S.LAT_N);
