-- Problem: African Cities
-- Link: https://www.hackerrank.com/challenges/african-cities/problem
-- Task: Names of all cities where CONTINENT is Africa
-- Approach: Same join as Population Census; select CITY.NAME (plain NAME is ambiguous because COUNTRY also has NAME)

SELECT CITY.NAME
FROM CITY
JOIN COUNTRY ON CITY.COUNTRYCODE = COUNTRY.CODE
WHERE COUNTRY.CONTINENT = 'Africa';
