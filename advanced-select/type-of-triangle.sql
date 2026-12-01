-- Problem: Type of Triangle
-- Link: https://www.hackerrank.com/challenges/what-type-of-triangle/problem
-- Task: Classify each row of TRIANGLES as Equilateral, Isosceles, Scalene or Not A Triangle
-- Approach: CASE WHEN checks top to bottom, so test Not A Triangle (two sides sum <= third) first, then Equilateral before Isosceles

SELECT
  CASE
    WHEN A + B <= C OR A + C <= B OR B + C <= A THEN 'Not A Triangle'
    WHEN A = B AND B = C                         THEN 'Equilateral'
    WHEN A = B OR B = C OR A = C                 THEN 'Isosceles'
    ELSE                                              'Scalene'
  END
FROM TRIANGLES;
