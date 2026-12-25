-- Görev 3: Haftalık en yüksek toplam value'ya sahip kampanya
-- Hafta: DATE_TRUNC('week', ad_date) (Pazartesi başlangıçlı)
-- Çıktı: hafta başlangıcı/bitişi, kampanya adı ve rekor value.

WITH facebook_enriched AS (
    SELECT
        d.ad_date,
        c.campaign_name,
        d.value
    FROM public.facebook_ads_basic_daily d
    JOIN public.facebook_campaign c
        ON d.campaign_id = c.campaign_id
),
all_ads AS (
    SELECT ad_date, campaign_name, value
    FROM facebook_enriched
    UNION ALL
    SELECT ad_date, campaign_name, value
    FROM public.google_ads_basic_daily
),
weekly_value AS (
    SELECT
        DATE_TRUNC('week', ad_date)::DATE AS week_start,
        (DATE_TRUNC('week', ad_date)::DATE + INTERVAL '6 days')::DATE AS week_end,
        campaign_name,
        SUM(value) AS total_value
    FROM all_ads
    GROUP BY 1, 2, 3
)
SELECT
    TO_CHAR(week_start, 'YYYY-MM-DD') AS week_start,
    TO_CHAR(week_end, 'YYYY-MM-DD') AS week_end,
    campaign_name,
    ROUND(total_value::NUMERIC, 2) AS total_value
FROM weekly_value
ORDER BY total_value DESC
LIMIT 1;