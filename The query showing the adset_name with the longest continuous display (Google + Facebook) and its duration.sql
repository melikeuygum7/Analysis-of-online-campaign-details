-- En uzun kesintisiz gösterime (impressions > 0) sahip adset_name
-- (Google + Facebook) ve süresi
-- Yöntem: gaps-and-islands.
-- 1) Her adset için gösterim olan günler DISTINCT olarak alınır.
-- 2) ad_date - ROW_NUMBER() ile kesintisiz ada (grp) bulunur.
-- 3) Her ada için gün sayısı = kesintisiz süre. En uzu
WITH facebook_impressions AS (
    SELECT
        s.adset_name,
        d.ad_date::DATE AS ad_date
    FROM public.facebook_ads_basic_daily d
    JOIN public.facebook_adset s
        ON d.adset_id = s.adset_id
    WHERE d.impressions > 0
),
google_impressions AS (
    SELECT
        adset_name,
        ad_date::DATE AS ad_date
    FROM public.google_ads_basic_daily
    WHERE impressions > 0
),
all_days AS (
    SELECT adset_name, ad_date FROM facebook_impressions
    UNION
    SELECT adset_name, ad_date FROM google_impressions
),
dedup AS (
    SELECT DISTINCT adset_name, ad_date
    FROM all_days
),
ranked AS (
    SELECT
        adset_name,
        ad_date,
        ad_date - (ROW_NUMBER() OVER (
            PARTITION BY adset_name ORDER BY ad_date
        )::INT) AS grp
    FROM dedup
),
islands AS (
    SELECT
        adset_name,
        grp,
        MIN(ad_date) AS streak_start,
        MAX(ad_date) AS streak_end,
        COUNT(*) AS streak_days
    FROM ranked
    GROUP BY adset_name, grp
)
SELECT
    adset_name,
    TO_CHAR(streak_start, 'YYYY-MM-DD') AS streak_start,
    TO_CHAR(streak_end, 'YYYY-MM-DD') AS streak_end,
    streak_days AS kesintisiz_gun_sayisi
FROM islands
ORDER BY streak_days DESC, streak_start
LIMIT 1;