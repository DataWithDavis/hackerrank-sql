-- Problem: The PADS
-- Link: https://www.hackerrank.com/challenges/the-pads/problem
-- Task: (1) Names alphabetically with first letter of occupation in brackets; (2) count per occupation as a sentence, sorted by count then occupation
-- Approach: Two queries. String functions CONCAT, LEFT, LOWER; GROUP BY Occupation with COUNT(*); ORDER BY COUNT(*), Occupation

SELECT CONCAT(Name, '(', LEFT(Occupation, 1), ')')
FROM OCCUPATIONS
ORDER BY Name;

SELECT CONCAT('There are a total of ', COUNT(*), ' ', LOWER(Occupation), 's.')
FROM OCCUPATIONS
GROUP BY Occupation
ORDER BY COUNT(*), Occupation;
