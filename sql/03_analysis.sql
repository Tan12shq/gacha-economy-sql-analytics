-- ============================================================================
-- GACHA ECONOMY & PULL ANALYTICS - BUSINESS INTELLIGENCE QUERIES
-- ============================================================================

-- Q1: Banner 5-Star Yield, Average Pity & 50/50 Win Rate
-- Business Goal: Evaluate banner pull efficiency and featured win rates.
SELECT 
    b.banner_name,
    b.featured_character,
    b.banner_type,
    COUNT(p.pull_id) AS total_five_stars,
    ROUND(AVG(p.pity_count), 2) AS avg_pity_to_five_star,
    ROUND(
        SUM(CASE WHEN p.is_featured THEN 1 ELSE 0 END) * 100.0 / COUNT(p.pull_id), 
        2
    ) AS featured_win_rate_pct
FROM pull_history p
JOIN banners b ON p.banner_id = b.banner_id
WHERE p.rarity = 5
GROUP BY b.banner_name, b.featured_character, b.banner_type
ORDER BY total_five_stars DESC;


-- Q2: Player Spend vs. 5-Star Acquisition (ARPU & Monetization Tiering)
-- Business Goal: Compare F2P vs. paying player efficiency and revenue per user.
WITH player_spend AS (
    SELECT 
        player_id,
        COALESCE(SUM(amount_usd), 0) AS total_spent_usd
    FROM transactions
    GROUP BY player_id
),
player_five_stars AS (
    SELECT 
        player_id,
        COUNT(*) AS five_star_count,
        SUM(CASE WHEN is_featured THEN 1 ELSE 0 END) AS featured_count
    FROM pull_history
    WHERE rarity = 5
    GROUP BY player_id
)
SELECT 
    pl.username,
    pl.server_region,
    CASE WHEN pl.is_f2p THEN 'F2P' ELSE 'Spender' END AS player_tier,
    COALESCE(ps.total_spent_usd, 0.00) AS total_spent_usd,
    COALESCE(pf.five_star_count, 0) AS total_five_stars,
    COALESCE(pf.featured_count, 0) AS featured_five_stars,
    CASE 
        WHEN COALESCE(pf.five_star_count, 0) > 0 
        THEN ROUND(COALESCE(ps.total_spent_usd, 0) / pf.five_star_count, 2)
        ELSE 0.00 
    END AS cost_per_five_star_usd
FROM players pl
LEFT JOIN player_spend ps ON pl.player_id = ps.player_id
LEFT JOIN player_five_stars pf ON pl.player_id = pf.player_id
ORDER BY total_spent_usd DESC;


-- Q3: Pity Streak & Pull Interval Tracking (Window Functions)
-- Business Goal: Track sequential 5-star drops per player and pulls between drops.
SELECT 
    pl.username,
    b.banner_name,
    p.pull_timestamp,
    p.item_name,
    p.pity_count,
    ROW_NUMBER() OVER (
        PARTITION BY p.player_id 
        ORDER BY p.pull_timestamp
    ) AS five_star_sequence_num,
    LAG(p.item_name) OVER (
        PARTITION BY p.player_id 
        ORDER BY p.pull_timestamp
    ) AS previous_five_star
FROM pull_history p
JOIN players pl ON p.player_id = pl.player_id
JOIN banners b ON p.banner_id = b.banner_id
WHERE p.rarity = 5
ORDER BY pl.username, p.pull_timestamp;


-- Q4: Regional Revenue & Conversion Summary
-- Business Goal: Identify highest-monetizing server regions.
SELECT 
    pl.server_region,
    COUNT(DISTINCT pl.player_id) AS total_players,
    COUNT(DISTINCT t.player_id) AS paying_players,
    ROUND(
        COUNT(DISTINCT t.player_id) * 100.0 / COUNT(DISTINCT pl.player_id), 
        2
    ) AS conversion_rate_pct,
    COALESCE(SUM(t.amount_usd), 0.00) AS regional_revenue_usd
FROM players pl
LEFT JOIN transactions t ON pl.player_id = t.player_id
GROUP BY pl.server_region
ORDER BY regional_revenue_usd DESC;
