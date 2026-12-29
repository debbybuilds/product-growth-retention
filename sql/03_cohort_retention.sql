-- Weekly acquisition cohort retention (7-day and 30-day) with observation window censoring
WITH max_date AS (
  SELECT PARSE_DATE('%Y%m%d', MAX(event_date)) AS dataset_end_date
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
),
first_visits AS (
  SELECT
    user_pseudo_id,
    MIN(PARSE_DATE('%Y%m%d', event_date)) AS cohort_date,
    DATE_TRUNC(MIN(PARSE_DATE('%Y%m%d', event_date)), WEEK(MONDAY)) AS cohort_week
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE event_name = 'first_visit'
  GROUP BY 1
),
user_activity AS (
  SELECT DISTINCT
    user_pseudo_id,
    PARSE_DATE('%Y%m%d', event_date) AS activity_date
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
),
cohort_flags AS (
  SELECT
    fv.cohort_week,
    fv.user_pseudo_id,
    DATE_DIFF(md.dataset_end_date, fv.cohort_date, DAY) >= 7 AS is_eligible_7d,
    DATE_DIFF(md.dataset_end_date, fv.cohort_date, DAY) >= 30 AS is_eligible_30d,
    MAX(IF(DATE_DIFF(ua.activity_date, fv.cohort_date, DAY) BETWEEN 1 AND 7, 1, 0)) AS returned_d7,
    MAX(IF(DATE_DIFF(ua.activity_date, fv.cohort_date, DAY) BETWEEN 1 AND 30, 1, 0)) AS returned_d30
  FROM first_visits fv
  CROSS JOIN max_date md
  LEFT JOIN user_activity ua
    ON fv.user_pseudo_id = ua.user_pseudo_id
  GROUP BY 1, 2, 3, 4
)
SELECT
  cohort_week,
  COUNT(DISTINCT user_pseudo_id) AS cohort_size,
  COUNTIF(is_eligible_7d) = COUNT(DISTINCT user_pseudo_id) AS eligible_7d,
  COUNTIF(is_eligible_30d) = COUNT(DISTINCT user_pseudo_id) AS eligible_30d,
  SUM(IF(is_eligible_7d, returned_d7, 0)) AS returned_d7,
  SUM(IF(is_eligible_30d, returned_d30, 0)) AS returned_d30
FROM cohort_flags
GROUP BY 1
ORDER BY 1;
