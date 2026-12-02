-- Problem: Population Census
-- Link: https://www.hackerrank.com/challenges/asian-population/problem
-- Task: Sum of populations of all cities where CONTINENT is Asia
-- Approach: JOIN CITY to COUNTRY on CITY.COUNTRYCODE = COUNTRY.CODE, filter on COUNTRY.CONTINENT, SUM city populations. Prefix columns (both tables have POPULATION and NAME)

SELECT SUM(CITY.POPULATION)
FROM CITY
JOIN COUNTRY ON CITY.COUNTRYCODE = COUNTRY.CODE
WHERE COUNTRY.CONTINENT = 'Asia';
