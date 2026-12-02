-- Problem: Average Population of Each Continent
-- Link: https://www.hackerrank.com/challenges/average-population-of-each-continent/problem
-- Task: Each continent with the average city population, rounded down
-- Approach: JOIN, then GROUP BY COUNTRY.CONTINENT and FLOOR(AVG(CITY.POPULATION)). INNER JOIN drops countries with no cities

SELECT COUNTRY.CONTINENT, FLOOR(AVG(CITY.POPULATION))
FROM CITY
JOIN COUNTRY ON CITY.COUNTRYCODE = COUNTRY.CODE
GROUP BY COUNTRY.CONTINENT;
