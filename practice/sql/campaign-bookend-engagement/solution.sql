--- ad_campaigns - starting and ending days
WITH enriched_ad_campaigns AS (
  SELECT
    ad_campaign,
    DATE(impression_time) AS impression_date,
    COUNT(impression_id) AS impression_count
  FROM
    ad_impressions
  GROUP BY
    ad_campaign,
    DATE(impression_time) 
), campaign_bounds AS (
  SELECT
    ad_campaign,
    impression_date,
    impression_count,
    MIN(impression_date) OVER (PARTITION BY ad_campaign) AS campaign_start,
    MAX(impression_date) OVER (PARTITION BY ad_campaign) AS campaign_end,
    SUM(impression_count) OVER (PARTITION BY ad_campaign) AS total_impressions
  FROM
    enriched_ad_campaigns
)
SELECT
  ad_campaign,
  ROUND(
        SUM(CASE WHEN impression_date= campaign_start THEN impression_count ELSE 0 END) * 100.0
        / MAX(total_impressions),
        3
    ) AS first_day_pct,
    ROUND(
        SUM(CASE WHEN impression_date= campaign_end THEN impression_count ELSE 0 END) * 100.0
        / MAX(total_impressions),
        3
    ) AS last_day_pct
FROM
  campaign_bounds
GROUP BY
  ad_campaign
ORDER BY
  ad_campaign
