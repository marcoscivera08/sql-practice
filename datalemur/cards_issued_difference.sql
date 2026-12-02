-- Problem:    Cards Issued Difference (JPMorgan)
-- Link:       https://datalemur.com/questions/cards-issued-difference
-- Difficulty: Easy
-- Concepts:   MAX - MIN per group, ORDER BY alias DESC
-- Date:       2026-12-02
-- Notes:      Solved first try. Aggregates can be combined arithmetically
--             in SELECT (MAX(x) - MIN(x)) as long as they're not nested.

SELECT card_name,
       MAX(issued_amount) - MIN(issued_amount) AS difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;
