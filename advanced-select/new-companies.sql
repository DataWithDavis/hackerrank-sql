-- Problem: New Companies
-- Link: https://www.hackerrank.com/challenges/the-company/problem
-- Task: For each company: code, founder, and counts of lead managers, senior managers, managers and employees, ordered by company_code
-- Approach: One correlated subquery per table; COUNT(DISTINCT ...) because the tables may contain duplicate rows

SELECT c.company_code,
       c.founder,
       (SELECT COUNT(DISTINCT lead_manager_code)   FROM Lead_Manager   l WHERE l.company_code = c.company_code),
       (SELECT COUNT(DISTINCT senior_manager_code) FROM Senior_Manager s WHERE s.company_code = c.company_code),
       (SELECT COUNT(DISTINCT manager_code)        FROM Manager        m WHERE m.company_code = c.company_code),
       (SELECT COUNT(DISTINCT employee_code)       FROM Employee       e WHERE e.company_code = c.company_code)
FROM Company c
ORDER BY c.company_code;
