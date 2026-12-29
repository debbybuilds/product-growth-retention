# Product & Growth Decision Memo: E-Commerce Funnel & Retention

- **To:** Product & Growth Leadership
- **From:** Product Analytics
- **Dataset:** Google Analytics 4 Sample E-Commerce (`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`, `2020-11-01` to `2021-01-31`, 92 days, 4,295,584 events, 270,154 unique `user_pseudo_id`s)[span_0](start_span)[span_0](end_span)
- **Interactive Dashboard:** https://public.tableau.com/app/profile/deborah.ologundudu2984/viz/ProductGrowthRetention-GA4E-Commerce/Cohorts

## Executive Summary
Across the 92-day observation window[span_1](start_span)[span_1](end_span), the storefront generates **$330,348.00** in purchase revenue across **3,713** purchasers (**$88.97** average revenue per purchaser), with an **11.85%** repeat purchase rate (**440** repeat buyers vs. **3,273** one-time buyers)[span_2](start_span)[span_2](end_span). Strict chronological funnel analysis shows that the primary conversion bottleneck is **product-detail-to-cart** (`view_item` -> `add_to_cart`), where roughly **80%** of item viewers do not add an item to their cart across desktop (**20.34%** conversion), mobile (**20.70%**), and tablet (**19.64%**)[span_3](start_span)[span_3](end_span). Among eligible acquisition cohorts, average return retention is **8.79%** at 7 days (13 eligible cohorts) and **12.13%** at 30 days (10 eligible cohorts)[span_4](start_span)[span_4](end_span).

## Key Findings & Analytical Caveats
1. **Top-of-mid-funnel friction (`view_item` -> `add_to_cart`):**
   - Desktop: **35,717** `view_item` -> **7,264** `add_to_cart` (**20.34%**) -> **2,715** `begin_checkout` (**37.38%** of cart) -> **1,499** `purchase` (**55.21%** of checkout; **4.20%** overall)[span_5](start_span)[span_5](end_span).
   - Mobile: **24,140** `view_item` -> **4,998** `add_to_cart` (**20.70%**) -> **1,910** `begin_checkout` (**38.22%** of cart) -> **1,079** `purchase` (**56.49%** of checkout; **4.47%** overall)[span_6](start_span)[span_6](end_span).
   - Tablet: **1,395** `view_item` -> **274** `add_to_cart` (**19.64%**) -> **104** `begin_checkout` (**37.96%** of cart) -> **59** `purchase` (**56.73%** of checkout; **4.23%** overall)[span_7](start_span)[span_7](end_span).
   - Once users reach checkout, over half complete purchase across every device[span_8](start_span)[span_8](end_span).
2. **Cohort retention & observation censoring:**
   - Weekly cohort retention is evaluated strictly on `first_visit` cohorts with full observation windows remaining before `2021-01-31`[span_9](start_span)[span_9](end_span) (`eligible_7d` = 13 cohorts, average **8.79%**; `eligible_30d` = 10 cohorts, average **12.13%**)[span_10](start_span)[span_10](end_span).
   - *Caveat:* Later cohorts (`2021-01-04` onward) lack a full 30-day window inside the dataset; reporting unadjusted D30 figures for those weeks would understate retention due to right-censoring.
3. **Repeat purchase & correlational limits:**
   - **11.85%** of purchasers place 2+ distinct transactions (`ecommerce.transaction_id` non-null and not `(not set)`). Device and cohort patterns are observational and do not establish causality without controlled experimentation.

## Recommended Action & Proposed Experiment
- **Recommendation:** Prioritize improving product page clarity, stock/variant availability cues, and add-to-cart affordances on `view_item` pages rather than overhauling checkout flows first.
- **Proposed A/B Test:** Randomize product detail page (`view_item`) sessions 50/50 between current PDP layout (Control) and an enhanced PDP surfacing upfront variant/size availability, shipping/return summary, and a persistent/high-contrast Add to Cart CTA (Treatment).
  - **Primary Metric:** Ordered `view_item` -> `add_to_cart` conversion rate per user/session.
  - **Guardrail Metrics:** `begin_checkout` -> `purchase` conversion rate, page load/engagement stability, and revenue per `view_item` user.
