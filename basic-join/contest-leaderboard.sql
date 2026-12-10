-- Problem: Contest Leaderboard
-- Link: https://www.hackerrank.com/challenges/contest-leaderboard/problem
-- Task: Total score = sum of each hacker's best score per challenge; exclude totals of 0; sort by total desc, hacker_id
-- Approach: Two levels of aggregation: MAX(score) per (hacker, challenge) in a derived table,
--           then SUM per hacker. HAVING (not WHERE) filters the total, which only exists after grouping.

SELECT h.hacker_id, h.name, SUM(m.max_score) AS total
FROM Hackers h
JOIN (
    SELECT hacker_id, challenge_id, MAX(score) AS max_score
    FROM Submissions
    GROUP BY hacker_id, challenge_id
) m ON h.hacker_id = m.hacker_id
GROUP BY h.hacker_id, h.name
HAVING total > 0
ORDER BY total DESC, h.hacker_id;
