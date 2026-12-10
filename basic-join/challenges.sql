-- Problem: Challenges
-- Link: https://www.hackerrank.com/challenges/challenges/problem
-- Task: hacker_id, name and number of challenges created; drop tied counts unless the count is the maximum
-- Approach: CTE computes each hacker's count once. Keep a count if it equals the max,
--           or if only one hacker has it (GROUP BY cnt HAVING COUNT(*) = 1).

WITH counts AS (
    SELECT h.hacker_id, h.name, COUNT(c.challenge_id) AS cnt
    FROM Hackers h
    JOIN Challenges c ON h.hacker_id = c.hacker_id
    GROUP BY h.hacker_id, h.name
)
SELECT hacker_id, name, cnt
FROM counts
WHERE cnt = (SELECT MAX(cnt) FROM counts)
   OR cnt IN (SELECT cnt FROM counts GROUP BY cnt HAVING COUNT(*) = 1)
ORDER BY cnt DESC, hacker_id;
