# Funnel SQL results


## q1_overall_funnel

| stage | users | pct_of_viewers |
|---|---|---|
| view | 20000 | 100.0 |
| add_to_cart | 8059 | 40.3 |
| purchase | 2474 | 12.4 |

## q2_step_dropoff

| stage | users | prev_users | step_conversion_pct | step_dropoff_pct |
|---|---|---|---|---|
| view | 20000 | None | None | None |
| add_to_cart | 8059 | 20000 | 40.3 | 59.7 |
| purchase | 2474 | 8059 | 30.7 | 69.3 |

## q3_funnel_by_device

| device | users | carted | purchased | view_to_cart_pct | cart_to_purchase_pct |
|---|---|---|---|---|---|
| desktop | 6457 | 2994 | 1382 | 46.4 | 46.2 |
| tablet | 1604 | 609 | 185 | 38.0 | 30.4 |
| mobile | 11939 | 4456 | 907 | 37.3 | 20.4 |

## q4_funnel_by_channel

| channel | users | overall_conversion_pct |
|---|---|---|
| paid_search | 5980 | 13.0 |
| social | 4015 | 12.5 |
| organic | 6925 | 12.2 |
| email | 3080 | 11.4 |

## q5_cart_abandoners_by_category

| category | abandoned_carts |
|---|---|
| electronics | 1450 |
| fashion | 1395 |
| home | 1372 |
| beauty | 1368 |

## q6_time_to_purchase

| purchasers | avg_minutes_to_purchase | min_minutes | max_minutes |
|---|---|---|---|
| 2474 | 27.7 | 2.3 | 54.9 |

## q7_weekly_trend

| week | viewers | buyers | conversion_pct | cumulative_buyers |
|---|---|---|---|---|
| 2026-W39 | 1385 | 171 | 12.3 | 171 |
| 2026-W40 | 2247 | 304 | 13.5 | 475 |
| 2026-W41 | 2328 | 266 | 11.4 | 741 |
| 2026-W42 | 2296 | 272 | 11.8 | 1013 |
| 2026-W43 | 2424 | 316 | 13.0 | 1329 |
| 2026-W44 | 2363 | 278 | 11.8 | 1607 |
| 2026-W45 | 2385 | 302 | 12.7 | 1909 |
| 2026-W46 | 2341 | 277 | 11.8 | 2186 |
| 2026-W47 | 2246 | 287 | 12.8 | 2473 |

## q8_segment_ranking

| device | channel | carted | purchased | cart_to_purchase_pct | worst_rank |
|---|---|---|---|---|---|
| mobile | email | 696 | 128 | 18.4 | 1 |
| mobile | social | 904 | 175 | 19.4 | 2 |
| mobile | organic | 1502 | 298 | 19.8 | 3 |
| mobile | paid_search | 1354 | 306 | 22.6 | 4 |
| tablet | paid_search | 177 | 49 | 27.7 | 5 |
