-- Problem:    Pharmacy Analytics (Part 2) (CVS Health)
-- Link:       https://datalemur.com/questions/non-profitable-drugs
-- Difficulty: Easy
-- Concepts:   WHERE (row condition), GROUP BY, SUM of an expression, COUNT
-- Date:       2026-12-04
-- Notes:      "Drug had a loss" is per row -> WHERE cogs > total_sales.
--             An alias can't be used inside its own calculation.
--             With GROUP BY, a computed column needs an aggregate: SUM(cogs - total_sales).

SELECT manufacturer,
       COUNT(*) AS drug_count,
       ROUND(SUM(cogs - total_sales), 2) AS total_loss
FROM pharmacy_sales
WHERE cogs > total_sales
GROUP BY manufacturer
ORDER BY total_loss DESC;
