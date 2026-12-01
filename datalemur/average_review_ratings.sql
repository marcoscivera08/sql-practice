-- Problem:    Average Review Ratings (Amazon)
-- Link:       https://datalemur.com/questions/sql-avg-review-ratings
-- Difficulty: Easy
-- Concepts:   EXTRACT(MONTH), GROUP BY two columns, ROUND(AVG), ORDER BY two columns
-- Date:       2026-12-01
-- Notes:      Logic right first try; used a column name (review_id) instead of the
--             table name (reviews) in FROM - check the schema header.
--             EXTRACT(MONTH FROM date) is PostgreSQL's way to get the month.

SELECT EXTRACT(MONTH FROM submit_date) AS mth,
       product_id AS product,
       ROUND(AVG(stars), 2) AS avg_stars
FROM reviews
GROUP BY mth, product
ORDER BY mth, product;
