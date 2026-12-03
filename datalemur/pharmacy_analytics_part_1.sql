-- Problem:    Pharmacy Analytics (Part 1) (CVS Health)
-- Link:       https://datalemur.com/questions/top-profitable-drugs
-- Difficulty: Easy
-- Concepts:   Arithmetic between columns, ORDER BY alias DESC, LIMIT
-- Date:       2026-12-03
-- Notes:      Solved first try. No GROUP BY because each drug appears once;
--             if a drug could repeat -> SUM(total_sales) - SUM(cogs) with GROUP BY drug.

SELECT drug,
       ROUND(total_sales - cogs, 2) AS total_profit
FROM pharmacy_sales
ORDER BY total_profit DESC
LIMIT 3;
