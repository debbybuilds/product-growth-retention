# Product Growth & Retention Analysis (GA4 E-Commerce)

End-to-end product analytics case study analyzing user acquisition cohorts, strict chronological conversion funnels by device, and repeat purchase behavior using Google BigQuery SQL, Python validation/visualization, and an interactive 3-tab Tableau Public dashboard.

- **Tableau Public Dashboard:** [Product Growth & Retention - GA4 E-Commerce](https://public.tableau.com/app/profile/deborah.ologundudu2984/viz/ProductGrowthRetention-GA4E-Commerce/GrowthOverview)
- **Decision Memo:** [docs/decision_memo.md](docs/decision_memo.md)

## Headline Metrics (`2020-11-01` to `2021-01-31`)
- **Dataset Scope:** 92 days, **4,295,584** events, **270,154** unique `user_pseudo_id`s (`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`).
- **Funnel Bottleneck:** ~80% drop-off from `view_item` to `add_to_cart` across all devices (**20.34%** desktop, **20.70%** mobile, **19.64%** tablet), compared to **55.21%–56.73%** `begin_checkout` -> `purchase` conversion.
- **Cohort Retention (Eligible Cohorts):** **8.79%** average 7-day return retention (13 eligible cohorts) and **12.13%** average 30-day return retention (10 eligible cohorts).
- **Repeat Purchase & Revenue:** **3,713** total purchasers, **440** repeat purchasers (**11.85%** repeat purchase rate), **$330,348.00** total revenue, and **$88.97** average revenue per purchaser.

## Visuals

![Strict Ordered E-Commerce Funnel](images/ordered_funnel.png)

![Weekly Acquisition Cohort Retention](images/cohort_retention_trend.png)

## Repository Structure
- `README.md` — Project overview and headline findings
- `docs/decision_memo.md` — Executive summary, caveats, and proposed A/B test
- `data/processed/` — BigQuery exports and Python-enriched CSVs
- `notebooks/01_eda_and_validation.py` — Validation and chart generation script
- `images/` — Publication-ready charts (`ordered_funnel.png`, `cohort_retention_trend.png`)

## Methodology & Data Quality Notes
1. **Strict Ordered Funnel:** Requires each user's first qualifying event to occur in chronological order (`first_view_ts <= first_cart_ts <= first_checkout_ts <= first_purchase_ts`).
2. **Observation Window Censoring:** Because the public sample ends on `2021-01-31`, cohort return rates are gated by `eligible_7d` and `eligible_30d` flags so truncated tail cohorts do not distort averages.
3. **Transaction Deduplication:** Purchase counts and revenue aggregate distinct non-null `ecommerce.transaction_id` values excluding `'(not set)'`.
