-- Problem: Binary Tree Nodes
-- Link: https://www.hackerrank.com/challenges/binary-search-tree-1/problem
-- Task: Label each node in BST as Root, Inner or Leaf, ordered by N
-- Approach: P IS NULL -> Root; N appears in the P column -> Inner (has children); otherwise Leaf. Use IN rather than NOT IN, because NOT IN returns nothing when the subquery contains a NULL

SELECT N,
  CASE
    WHEN P IS NULL THEN 'Root'
    WHEN N IN (SELECT P FROM BST) THEN 'Inner'
    ELSE 'Leaf'
  END
FROM BST
ORDER BY N;
