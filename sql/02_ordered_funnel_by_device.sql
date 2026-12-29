-- Strict chronological ordered funnel by device category
WITH user_events AS (
  SELECT
    user_pseudo_id,
    device.category AS device_category,
    MIN(IF(event_name = 'view_item', event_timestamp, NULL)) AS first_view_ts,
    MIN(IF(event_name = 'add_to_cart', event_timestamp, NULL)) AS first_cart_ts,
    MIN(IF(event_name = 'begin_checkout', event_timestamp, NULL)) AS first_checkout_ts,
    MIN(IF(event_name = 'purchase', event_timestamp, NULL)) AS first_purchase_ts
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  WHERE event_name IN ('view_item', 'add_to_cart', 'begin_checkout', 'purchase')
  GROUP BY 1, 2
)
SELECT
  device_category,
  COUNTIF(first_view_ts IS NOT NULL) AS step1_view_item,
  COUNTIF(first_view_ts IS NOT NULL AND first_cart_ts >= first_view_ts) AS step2_add_to_cart,
  COUNTIF(first_view_ts IS NOT NULL AND first_cart_ts >= first_view_ts AND first_checkout_ts >= first_cart_ts) AS step3_begin_checkout,
  COUNTIF(first_view_ts IS NOT NULL AND first_cart_ts >= first_view_ts AND first_checkout_ts >= first_cart_ts AND first_purchase_ts >= first_checkout_ts) AS step4_purchase
FROM user_events
GROUP BY 1
ORDER BY step1_view_item DESC;
