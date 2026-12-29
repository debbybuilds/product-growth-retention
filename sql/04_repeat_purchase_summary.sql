-- Repeat purchase rate and revenue summary (deduplicated by transaction_id)
WITH purchaser_orders AS (
  SELECT
    user_pseudo_id,
    COUNT(DISTINCT ecommerce.transaction_id) AS order_count,
    SUM(ecommerce.purchase_revenue) AS user_revenue_usd
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL
    AND ecommerce.transaction_id != '(not set)'
  GROUP BY 1
)
SELECT
  COUNT(DISTINCT user_pseudo_id) AS total_purchasers,
  COUNTIF(order_count >= 2) AS repeat_purchasers,
  COUNTIF(order_count = 1) AS one_time_purchasers,
  ROUND(100.0 * COUNTIF(order_count >= 2) / COUNT(DISTINCT user_pseudo_id), 2) AS repeat_purchase_rate_pct,
  ROUND(SUM(user_revenue_usd), 2) AS total_revenue_usd,
  ROUND(SUM(user_revenue_usd) / COUNT(DISTINCT user_pseudo_id), 2) AS avg_revenue_per_purchaser_usd
FROM purchaser_orders;
