-- Problem Statement

-- Assume you have an events table on Facebook app analytics. Write a query to calculate the click-through rate (CTR) for the app in 2022 and round the results to 2 decimal places.

-- Definition and Note:

-- Percentage of click-through rate (CTR) = 100.0 * Number of clicks / Number of impressions

-- To avoid integer division, multiply the CTR by 100.0, not 100.

-- Approach
-- Pattern: Conditional Aggregation, GROUP BY
-- Technique: Use SUM(CASE WHEN ...) to count clicks and impressions separately. Filter events for 2022, calculate CTR using 100.0 to avoid integer division, and round the result to 2 decimal places.
-- Time complexity idea: O(n), where n is the number of rows scanned in the events table. Grouping by app_id adds aggregation overhead.
-- Solution (Postgre sql)
-- sql
SELECT
    app_id,
    ROUND(
        SUM(CASE WHEN event_type = 'click' THEN 1 ELSE 0 END)::DECIMAL
        / NULLIF(SUM(CASE WHEN event_type = 'impression' THEN 1 ELSE 0 END), 0)
        * 100.0,
        2
    ) AS ctr
FROM events
WHERE timestamp >= '2022-01-01'
  AND timestamp < '2023-01-01'
GROUP BY app_id;
