-- ========================================
-- Steam Gaming Analytics
-- SQL Portfolio Project
-- ========================================



-- Verify the total number of imported games

SELECT COUNT(*) AS total_games
from steam_games;

--Compare free and paid steam games

SELECT
	price_category,
	COUNT(*) AS total_games,
	ROUND(
		COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
		2

	) AS percentage
FROM steam_games
GROUP BY price_category
ORDER BY total_games DESC;

-- Compare players activity between free and paid games

SELECT
	price_category,
	COUNT(*) AS total_games,
	ROUND(AVG(peak_ccu), 2) AS avg_peak_ccu,
	MAX(peak_ccu) AS max_peak_ccu,
	COUNT(*) FILTER(WHERE peak_ccu=0) AS zero_ccu_games,
	ROUND(
		COUNT(*) FILTER(WHERE peak_ccu=0)*100.0
			/COUNT(*),
			2
	) AS zero_ccu_percentage
FROM steam_games
Group BY price_category
ORDER BY avg_peak_ccu DESC

--count games by genre

SELECT
	TRIM(genre) AS genre,
	COUNT(*) AS total_games
FROM steam_games
CROSS JOIN LATERAL UNNEST(
	STRING_TO_ARRAY(genres, ',')
)AS genre
WHERE TRIM(genre)<> 'Unknown'
	AND TRIM(genre)<> ''
GROUP BY TRIM(genre)
ORDER BY total_games DESC
LIMIT 10;

-- Average Peak CCU by Genre

SELECT
	TRIM(genre) AS genre,
	COUNT(*) AS total_games,
	ROUND(AVG(peak_ccu), 2) AS avg_peak_ccu,
	MAX(peak_ccu) AS max_peak_ccu
FROM steam_games
CROSS JOIN LATERAL UNNEST(
	STRING_TO_ARRAY(genres, ',')
) AS genre
WHERE TRIM(genre) NOT IN ('Unknown', '')
GROUP BY TRIM(genre)
ORDER BY avg_peak_ccu DESC

--Top 10 Most Reviewed Steam Games

SELECT
	name,
	positive,
	negative,
	(positive+negative) AS total_reviews,
	ROUND(
		positive*100.0/
		NULLIF(positive+negative, 0),
		2
	) AS positive_review_percentage
FROM steam_games
WHERE (positive+negative)>0
ORDER BY total_reviews DESC
LIMIT 10;

-- POsitive Review Percentage
-- Amoung the 10 MOst Reviewed Games

WITH top_reviewed AS(
	SELECT
		name,
		positive,
		negative,
		(positive+negative) AS total_reviews
	FROM steam_games
	WHERE (positive+negative)>0
	ORDER BY total_reviews DESC
	LIMIT 10
)

SELECT
	name,
	total_reviews,
	ROUND(
		positive * 100.0 / total_reviews,
		2
	) AS positive_review_percentage
FROM top_reviewed
ORDER BY positive_review_percentage DESC;

--Review Stentiment by Game Price

SELECT
	CASE
	WHEN price=0 THEN 'Free'
	WHEN price<10 THEN 'Under $10'
	WHEN price<30 THEN '$10-$29.99'
	WHEN price<60 THEN '$30-$59.99'
	ELSE '$60+'
END AS price_range,

COUNT(*) AS total_games,

ROUND(
	SUM(positive)*100.0/
	NULLIF(SUM(positive+negative), 0),
	2
) AS positive_review_percentage

FROM steam_games
WHERE positive+negative>0
GROUP BY
	CASE
	WHEN price=0 THEN 'Free'
	WHEN price<10 THEN 'Under $10'
	WHEN price<30 THEN '$10-$29.99'
	WHEN price<60 THEN '$30-$59.99'
	ELSE '$60+'
END

ORDER BY MIN(price);

--Average Positive Review Percentage by Price

WITH game_ratings AS (
    SELECT
        name,
        price,
        CASE
            WHEN price = 0 THEN 'Free'
            WHEN price < 10 THEN 'Under $10'
            WHEN price < 30 THEN '$10-$29.99'
            WHEN price < 60 THEN '$30-$59.99'
            ELSE '$60+'
        END AS price_range,

        positive * 100.0 /
        NULLIF(positive + negative, 0) AS positive_percentage

    FROM steam_games
    WHERE positive + negative >= 20
)

SELECT
    price_range,
    COUNT(*) AS games_analyzed,
    ROUND(AVG(positive_percentage), 2)
        AS avg_positive_percentage
FROM game_ratings
GROUP BY price_range
ORDER BY MIN(price);

-- Steam Games Releases by Year

SELECT release_year, COUNT(*) AS total_games
FROM steam_games
GROUP BY release_year
ORDER BY release_year;

-- Monthlly Game Releases in 2026

SELECT 
	EXTRACT(MONTH FROM release_date)::INTEGER AS release_month,
	COUNT(*) AS total_games
FROM steam_games
WHERE release_year = 2026
GROUP BY release_month
ORDER BY release_month;

-- Identify Playtest Listings

SELECT
	COUNT(*) AS total_playtest_listings,
	COUNT(*) FILTER(
		WHERE release_year = 2026
	) AS playtest_2026
FROM steam_games
WHERE name ILIKE '%playtest';

-- Games With no Recorded Reviews

SELECT
	COUNT(*) AS total_games,
	COUNT(*) FILTER (
		WHERE positive+negative=0
	) AS games_without_reviews,
	ROUND(
		COUNT(*) FILTER(
			WHERE positive+negative=0
		) *100.0 / COUNT(*),
		2
	) AS percentage_without_reviews
FROM steam_games;

-- Create Review Sentimate View

CREATE OR REPLACE VIEW steam_review_analysis AS

SELECT
	app_id,
	name,
	price,
	price_category,
	positive,
	negative,

	(positive+negative) AS total_reviews,

	CASE
		WHEN (positive+negative)>0
		THEN ROUND(
			positive*100.0/(positive+negative),
			2
		)
		ELSE NULL
	END AS positive_review_percentage

FROM steam_games;

SELECT *
FROM steam_review_analysis
LIMIT 10;

-- Verify Review Sentiment Calculations

SELECT
    name,
    total_reviews,
    positive_review_percentage
FROM steam_review_analysis
WHERE total_reviews > 0
ORDER BY total_reviews DESC
LIMIT 10;

-- Create Power BI Dashboard View

CREATE OR REPLACE VIEW steam_dashboard AS

SELECT
	g.app_id,
	g.name,
	g.release_date,
	g.release_year,
	g.price,
	g.price_category,
	g.estimated_owners,
	g.peak_ccu,
	g.developers,
	g.genres,
	r.total_reviews,
	r.positive_review_percentage

FROM steam_games AS g

LEFT JOIN steam_review_analysis AS r
	ON g.app_id=r.app_id;


SELECT COUNT(*) AS total_games
FROM steam_dashboard;