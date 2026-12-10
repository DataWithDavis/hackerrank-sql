-- Problem: Ollivander's Inventory
-- Link: https://www.hackerrank.com/challenges/harry-potter-and-wands/problem
-- Task: id, age, coins_needed, power of the cheapest non-evil wand for each (power, age), sorted by power desc then age desc
-- Approach: MIN alone can't return the id, so keep a wand only if its price equals the minimum for its (code, power).
--           code and age are one-to-one, so matching code = matching age. Window version (ROW_NUMBER) below.

SELECT w.id, p.age, w.coins_needed, w.power
FROM Wands w
JOIN Wands_Property p ON w.code = p.code
WHERE p.is_evil = 0
  AND w.coins_needed = (
        SELECT MIN(w2.coins_needed)
        FROM Wands w2
        WHERE w2.code = w.code
          AND w2.power = w.power
      )
ORDER BY w.power DESC, p.age DESC;

-- Alternative (window function, "top 1 per group"):
-- SELECT id, age, coins_needed, power
-- FROM (
--   SELECT w.id, p.age, w.coins_needed, w.power,
--          ROW_NUMBER() OVER (PARTITION BY w.code, w.power ORDER BY w.coins_needed) AS rn
--   FROM Wands w JOIN Wands_Property p ON w.code = p.code
--   WHERE p.is_evil = 0
-- ) t
-- WHERE rn = 1
-- ORDER BY power DESC, age DESC;
