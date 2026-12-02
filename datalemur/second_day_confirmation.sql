-- Problem:    Second Day Confirmation (TikTok)
-- Link:       https://datalemur.com/questions/second-day-confirmation
-- Difficulty: Easy
-- Concepts:   JOIN, casting timestamp to date (::DATE), date + 1
-- Date:       2026-12-02
-- Notes:      Solved first try. Timestamps carry hours: compare dates only with ::DATE.
--             DISTINCT guards against several confirmation texts on the same day.

SELECT DISTINCT e.user_id
FROM emails e
JOIN texts t ON e.email_id = t.email_id
WHERE t.signup_action = 'Confirmed'
  AND t.action_date::DATE = e.signup_date::DATE + 1;
