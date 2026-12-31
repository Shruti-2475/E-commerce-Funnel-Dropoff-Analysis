-- ============================================================
-- Q1. Overall funnel: users reaching each stage
-- ============================================================
-- name: q1_overall_funnel
SELECT event_type                       AS stage,
       COUNT(DISTINCT user_id)          AS users,
       ROUND(100.0 * COUNT(DISTINCT user_id) /
             (SELECT COUNT(DISTINCT user_id) FROM events WHERE event_type = 'view'), 1) AS pct_of_viewers
FROM events
GROUP BY event_type
ORDER BY users DESC;

-- ============================================================
-- Q2. Step conversion and drop-off using window function LAG
-- ============================================================
-- name: q2_step_dropoff
WITH stage_counts AS (
    SELECT CASE event_type WHEN 'view' THEN 1 WHEN 'add_to_cart' THEN 2 ELSE 3 END AS step_no,
           event_type AS stage,
           COUNT(DISTINCT user_id) AS users
    FROM events GROUP BY event_type
)
SELECT stage, users,
       LAG(users) OVER (ORDER BY step_no)                                    AS prev_users,
       ROUND(100.0 * users / LAG(users) OVER (ORDER BY step_no), 1)          AS step_conversion_pct,
       ROUND(100.0 - 100.0 * users / LAG(users) OVER (ORDER BY step_no), 1)  AS step_dropoff_pct
FROM stage_counts
ORDER BY step_no;

-- ============================================================
-- Q3. Funnel by device (JOIN + conditional aggregation)
-- ============================================================
-- name: q3_funnel_by_device
SELECT u.device,
       COUNT(DISTINCT u.user_id)                                                      AS users,
       COUNT(DISTINCT CASE WHEN e.event_type = 'add_to_cart' THEN u.user_id END)      AS carted,
       COUNT(DISTINCT CASE WHEN e.event_type = 'purchase'    THEN u.user_id END)      AS purchased,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN e.event_type = 'add_to_cart' THEN u.user_id END)
             / COUNT(DISTINCT u.user_id), 1)                                          AS view_to_cart_pct,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN e.event_type = 'purchase' THEN u.user_id END)
             / NULLIF(COUNT(DISTINCT CASE WHEN e.event_type = 'add_to_cart' THEN u.user_id END), 0), 1) AS cart_to_purchase_pct
FROM users u
JOIN events e ON e.user_id = u.user_id
GROUP BY u.device
ORDER BY cart_to_purchase_pct DESC;

-- ============================================================
-- Q4. Funnel by acquisition channel
-- ============================================================
-- name: q4_funnel_by_channel
SELECT u.channel,
       COUNT(DISTINCT u.user_id) AS users,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN e.event_type = 'purchase' THEN u.user_id END)
             / COUNT(DISTINCT u.user_id), 1) AS overall_conversion_pct
FROM users u JOIN events e ON e.user_id = u.user_id
GROUP BY u.channel
ORDER BY overall_conversion_pct DESC;

-- ============================================================
-- Q5. Cart abandoners: users who added to cart but never purchased (anti-join)
-- ============================================================
-- name: q5_cart_abandoners_by_category
SELECT u.category, COUNT(*) AS abandoned_carts
FROM users u
WHERE EXISTS     (SELECT 1 FROM events e WHERE e.user_id = u.user_id AND e.event_type = 'add_to_cart')
  AND NOT EXISTS (SELECT 1 FROM events e WHERE e.user_id = u.user_id AND e.event_type = 'purchase')
GROUP BY u.category
ORDER BY abandoned_carts DESC;

-- ============================================================
-- Q6. Time from first view to purchase (self-join via CTE; SQLite JULIANDAY)
--     MySQL: TIMESTAMPDIFF(MINUTE, a, b) | Postgres: EXTRACT(EPOCH FROM b - a)/60
-- ============================================================
-- name: q6_time_to_purchase
WITH first_view AS (
    SELECT user_id, MIN(event_time) AS t FROM events WHERE event_type = 'view' GROUP BY user_id
), purchase AS (
    SELECT user_id, MIN(event_time) AS t FROM events WHERE event_type = 'purchase' GROUP BY user_id
)
SELECT COUNT(*)                                                                  AS purchasers,
       ROUND(AVG((JULIANDAY(p.t) - JULIANDAY(f.t)) * 24 * 60), 1)                AS avg_minutes_to_purchase,
       ROUND(MIN((JULIANDAY(p.t) - JULIANDAY(f.t)) * 24 * 60), 1)                AS min_minutes,
       ROUND(MAX((JULIANDAY(p.t) - JULIANDAY(f.t)) * 24 * 60), 1)                AS max_minutes
FROM first_view f JOIN purchase p ON p.user_id = f.user_id;

-- ============================================================
-- Q7. Weekly conversion trend with running total (window SUM OVER)
-- ============================================================
-- name: q7_weekly_trend
WITH weekly AS (
    SELECT STRFTIME('%Y-W%W', event_time) AS week,
           COUNT(DISTINCT CASE WHEN event_type = 'view'     THEN user_id END) AS viewers,
           COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS buyers
    FROM events GROUP BY week
    HAVING viewers >= 100   -- drop the partial final week (only 2 viewers) so it doesn't distort the trend
)
SELECT week, viewers, buyers,
       ROUND(100.0 * buyers / viewers, 1)               AS conversion_pct,
       SUM(buyers) OVER (ORDER BY week)                 AS cumulative_buyers
FROM weekly ORDER BY week;

-- ============================================================
-- Q8. Rank device x channel segments by cart-to-purchase rate (RANK + HAVING)
-- ============================================================
-- name: q8_segment_ranking
WITH seg AS (
    SELECT u.device, u.channel,
           COUNT(DISTINCT CASE WHEN e.event_type = 'add_to_cart' THEN u.user_id END) AS carted,
           COUNT(DISTINCT CASE WHEN e.event_type = 'purchase'    THEN u.user_id END) AS purchased
    FROM users u JOIN events e ON e.user_id = u.user_id
    GROUP BY u.device, u.channel
    HAVING carted >= 100
)
SELECT device, channel, carted, purchased,
       ROUND(100.0 * purchased / carted, 1) AS cart_to_purchase_pct,
       RANK() OVER (ORDER BY 1.0 * purchased / carted ASC) AS worst_rank
FROM seg ORDER BY worst_rank LIMIT 5;
