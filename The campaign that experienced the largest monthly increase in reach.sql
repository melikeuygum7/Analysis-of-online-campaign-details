-- Görev 4: Aylık bazda en büyük erişim (reach) artışı yaşayan kampanya
-- Mantık: kampanya x ay bazında SUM(reach), sonra LAG ile bir önceki aya göre
-- mutlak artış (reach_growth) hesaplanır. En büyük artış rekor olarak seçilir.

WITH facebook_enriched AS (
    SELECT
        d.ad_date,
        c.campaign_name,
        d.reach
    FROM public.facebook_ads_basic_daily d
    JOIN public.facebook_campaign c
        ON d.campaign_id = c.campaign_id
),
all_ads AS (
    SELECT ad_date, campaign_name, reach
    FROM facebook_enriched
    UNION ALL
    SELECT ad_date, campaign_name, reach
    FROM public.google_ads_basic_daily
),
monthly_reach AS (
    SELECT
        DATE_TRUNC('month', ad_date)::DATE AS month_start,
        campaign_name,
        SUM(reach) AS total_reach
    FROM all_ads
    GROUP BY 1, 2
),
reach_with_lag AS (
    SELECT
        month_start,
        campaign_name,
        total_reach,
        LAG(total_reach) OVER (
            PARTITION BY campaign_name ORDER BY month_start
        ) AS prev_month_reach,
        total_reach - LAG(total_reach) OVER (
            PARTITION BY campaign_name ORDER BY month_start
        ) AS reach_growth,
        ROUND(
            ((total_reach - LAG(total_reach) OVER (
                PARTITION BY campaign_name ORDER BY month_start
            ))::NUMERIC
            / NULLIF(LAG(total_reach) OVER (
                PARTITION BY campaign_name ORDER BY month_start
            ), 0)
            * 100)::NUMERIC,
            2
        ) AS growth_pct
    FROM monthly_reach
)
SELECT
    TO_CHAR(month_start, 'YYYY-MM') AS ay,
    campaign_name,
    prev_month_reach,
    total_reach,
    reach_growth,
    growth_pct
FROM reach_with_lag
WHERE prev_month_reach IS NOT NULL
ORDER BY reach_growth DESC
LIMIT 1;