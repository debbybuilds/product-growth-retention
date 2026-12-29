import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

sns.set_theme(style="whitegrid")

# 1. Load processed datasets
funnel = pd.read_csv("data/processed/funnel_by_device.csv")
cohorts = pd.read_csv("data/processed/cohort_retention.csv")
purchases = pd.read_csv("data/processed/repeat_purchase_summary.csv")

print("=== 1. STRICT ORDERED FUNNEL BY DEVICE ===")
funnel["view_to_cart_pct"] = (funnel["step2_add_to_cart"] / funnel["step1_view_item"] * 100).round(2)
funnel["cart_to_checkout_pct"] = (funnel["step3_begin_checkout"] / funnel["step2_add_to_cart"] * 100).round(2)
funnel["checkout_to_purchase_pct"] = (funnel["step4_purchase"] / funnel["step3_begin_checkout"] * 100).round(2)
funnel["overall_conv_pct"] = (funnel["step4_purchase"] / funnel["step1_view_item"] * 100).round(2)
print(funnel.to_string(index=False))

print("\n=== 2. COHORT RETENTION (ELIGIBLE COHORTS ONLY) ===")
cohorts["ret_d7_pct"] = (cohorts["returned_d7"] / cohorts["cohort_size"] * 100).round(2)
cohorts["ret_d30_pct"] = (cohorts["returned_d30"] / cohorts["cohort_size"] * 100).round(2)

d7_valid = cohorts[cohorts["eligible_7d"] == True]
d30_valid = cohorts[cohorts["eligible_30d"] == True]
print(f"Eligible 7-day cohorts: {len(d7_valid)} | Avg D7 Retention: {d7_valid['ret_d7_pct'].mean():.2f}%")
print(f"Eligible 30-day cohorts: {len(d30_valid)} | Avg D30 Retention: {d30_valid['ret_d30_pct'].mean():.2f}%")

print("\n=== 3. REPEAT PURCHASE SUMMARY ===")
print(purchases.to_string(index=False))

# Save enriched CSVs for Tableau Public
funnel.to_csv("data/processed/funnel_by_device_enriched.csv", index=False)
cohorts.to_csv("data/processed/cohort_retention_enriched.csv", index=False)

# --- Chart 1: Ordered Funnel by Device ---
steps = ["step1_view_item", "step2_add_to_cart", "step3_begin_checkout", "step4_purchase"]
labels = ["View Item", "Add to Cart", "Begin Checkout", "Purchase"]
totals = [funnel[s].sum() for s in steps]
conv_from_prev = [100.0] + [round(totals[i] / totals[i - 1] * 100, 1) for i in range(1, len(totals))]

fig, ax = plt.subplots(figsize=(9, 5))
bars = ax.bar(labels, totals, color=["#2E6DA4", "#4A90D9", "#F0AD4E", "#5CB85C"])
for bar, total, pct in zip(bars, totals, conv_from_prev):
    ax.text(
        bar.get_x() + bar.get_width() / 2,
        bar.get_height() + 800,
        f"{total:,}\n({pct}% step conv.)",
        ha="center", va="bottom", fontsize=10, fontweight="bold"
    )
ax.set_title("Strict Ordered E-Commerce Funnel (All Devices)", fontsize=14, fontweight="bold", pad=15)
ax.set_ylabel("Unique Users")
ax.set_ylim(0, max(totals) * 1.18)
plt.tight_layout()
plt.savefig("images/ordered_funnel.png", dpi=300)
plt.close()

# --- Chart 2: Weekly Cohort Retention (7-Day vs 30-Day) ---
fig, ax = plt.subplots(figsize=(10, 5))
ax.plot(d7_valid["cohort_week"], d7_valid["ret_d7_pct"], marker="o", linewidth=2.2, label="7-Day Return Retention (%)", color="#2E6DA4")
ax.plot(d30_valid["cohort_week"], d30_valid["ret_d30_pct"], marker="s", linewidth=2.2, label="30-Day Return Retention (%)", color="#E67E22")
ax.set_title("Weekly Acquisition Cohort Retention (Fully Observed Windows)", fontsize=13, fontweight="bold", pad=15)
ax.set_xlabel("Cohort Week (Monday Start)")
ax.set_ylabel("Return Retention Rate (%)")
plt.xticks(rotation=45, ha="right")
ax.legend()
plt.tight_layout()
plt.savefig("images/cohort_retention_trend.png", dpi=300)
plt.close()

print("\nSaved charts to images/ordered_funnel.png and images/cohort_retention_trend.png")
