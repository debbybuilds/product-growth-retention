# Data Source & Dictionary

- Source: Google Analytics 4 Obfuscated Sample E-Commerce Dataset (bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*)
- Date Range: 2020-11-01 to 2021-01-31 (92 days)
- Scale: 4,295,584 events | 270,154 unique user_pseudo_id values
- Access: Public dataset via Google BigQuery Sandbox (raw event tables are not committed).

## Processed Datasets (data/processed/)

- funnel_by_device.csv: 1 row per device_category. Strict chronological counts (first_view_ts <= first_cart_ts <= first_checkout_ts <= first_purchase_ts).
- funnel_by_device_enriched.csv: 1 row per device_category. Adds step-to-step conversion percentages (view_to_cart_pct, cart_to_checkout_pct, checkout_to_purchase_pct, overall_conv_pct).
- cohort_retention.csv: 1 row per Monday cohort_week. Includes cohort_size (first_visit users), eligible_7d / eligible_30d window flags, returned_d7, returned_d30.
- cohort_retention_enriched.csv: 1 row per Monday cohort_week. Adds ret_d7_pct and ret_d30_pct return rates (evaluated on eligible cohorts only).
- repeat_purchase_summary.csv: Single summary row. Distinct transaction_id counts (excluding null and not set), repeat_purchase_rate_pct, total_revenue_usd, avg_revenue_per_purchaser_usd.
