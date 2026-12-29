-- 1. Coverage & Volume Audit
SELECT
  MIN(event_date) AS min_date,
  MAX(event_date) AS max_date,
  COUNT(DISTINCT event_date) AS total_days,
  COUNT(*) AS total_events,
  COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;

-- 2. Event Names Breakdown (Funnel candidates)
SELECT
  event_name,
  COUNT(*) AS event_count,
  COUNT(DISTINCT user_pseudo_id) AS unique_users
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY 1
ORDER BY 2 DESC;
