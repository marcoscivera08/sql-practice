-- Problem:    Compressed Mean (Alibaba)
-- Link:       https://datalemur.com/questions/alibaba-compressed-mean
-- Difficulty: Easy
-- Concepts:   Weighted average, integer division, ::DECIMAL cast, ROUND
-- Date:       2026-12-03
-- Notes:      Compressed data: each row = N orders with X items -> weighted mean
--             SUM(item_count * occurrences) / SUM(occurrences), not AVG(item_count).
--             SUMs are integers -> cast before dividing (::DECIMAL).
--             ROUND(x, n) in PostgreSQL needs DECIMAL/NUMERIC, not FLOAT.

SELECT ROUND(total_items::DECIMAL / total_orders, 1) AS mean
FROM (
    SELECT SUM(item_count * order_occurrences) AS total_items,
           SUM(order_occurrences) AS total_orders
    FROM items_per_order
) AS t;
