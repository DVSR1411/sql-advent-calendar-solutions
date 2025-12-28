-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH data AS (
    SELECT 
        sender_id,
        CAST(sent_at AS date) AS sent_at,
        COUNT(message_id) AS count
    FROM npn_messages
    GROUP BY sender_id, CAST(sent_at AS date)
),
values AS (
    SELECT 
        *,
        RANK() OVER (
            PARTITION BY sent_at 
            ORDER BY count DESC
        ) AS rank
    FROM data
)
SELECT 
    nu.user_name,
    v.sent_at,
    v.count
FROM npn_users AS nu
JOIN values AS v 
    ON v.sender_id = nu.user_id
WHERE v.rank = 1;
