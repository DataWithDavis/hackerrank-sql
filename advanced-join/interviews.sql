-- Problem: Interviews
-- Link: https://www.hackerrank.com/challenges/interviews/problem
-- Task: Per contest: contest_id, hacker_id, name and sums of submissions, accepted submissions, views, unique views; skip all-zero contests
-- Approach: Join fan-out trap: a challenge can have several View_Stats AND several Submission_Stats rows,
--           so joining both directly multiplies rows and inflates every sum. Pre-aggregate each stats table
--           to one row per challenge_id first, LEFT JOIN them (keep challenges with no stats), then SUM per contest.

SELECT con.contest_id, con.hacker_id, con.name,
       SUM(s.total_submissions), SUM(s.total_accepted_submissions),
       SUM(v.total_views), SUM(v.total_unique_views)
FROM Contests con
JOIN Colleges col   ON con.contest_id = col.contest_id
JOIN Challenges ch  ON col.college_id = ch.college_id
LEFT JOIN (
    SELECT challenge_id,
           SUM(total_views) AS total_views,
           SUM(total_unique_views) AS total_unique_views
    FROM View_Stats
    GROUP BY challenge_id
) v ON ch.challenge_id = v.challenge_id
LEFT JOIN (
    SELECT challenge_id,
           SUM(total_submissions) AS total_submissions,
           SUM(total_accepted_submissions) AS total_accepted_submissions
    FROM Submission_Stats
    GROUP BY challenge_id
) s ON ch.challenge_id = s.challenge_id
GROUP BY con.contest_id, con.hacker_id, con.name
HAVING SUM(s.total_submissions) + SUM(s.total_accepted_submissions)
     + SUM(v.total_views) + SUM(v.total_unique_views) > 0
ORDER BY con.contest_id;
