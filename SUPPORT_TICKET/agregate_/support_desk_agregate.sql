USE SUPPORTTICKET;
GO

-- 1
SELECT COUNT(*) AS [ticket_count] FROM TICKET;

-- 2
SELECT COUNT(*) AS [open_tickets] FROM TICKET
WHERE status = 'Open';

-- 3
SELECT COUNT(DISTINCT requester_id) AS [distinct_requesters] FROM TICKET;

-- 4
SELECT category_id, COUNT(*) AS [ticket_count]
FROM TICKET
GROUP BY category_id
ORDER BY ticket_count DESC, category_id;

-- 5
SELECT MIN(tag_id) AS [min_tag], MAX(tag_id) AS [max_tag] FROM TICKET_TAG;

-- 6
SELECT ticket_id
FROM TICKET_TAG
GROUP BY ticket_id
HAVING COUNT(*) > 1;

-- 7
SELECT category_id, COUNT(*) AS [ticket_count]
FROM TICKET
WHERE status = 'Open'
GROUP BY category_id;

-- 8
SELECT category_id
FROM TICKET
GROUP BY category_id
HAVING COUNT(*) > 1;

-- 9
SELECT category_id, COUNT(*) AS [ticket_count]
FROM TICKET
GROUP BY category_id
ORDER BY ticket_count DESC, category_id;

-- 10: filter in WHERE
SELECT c.category_id, COUNT(t.ticket_id) AS [open_tickets]
FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON t.category_id = c.category_id
WHERE t.status = 'Open'
GROUP BY c.category_id;

-- 10: filter in ON
SELECT c.category_id, COUNT(t.ticket_id) AS [open_tickets]
FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON t.category_id = c.category_id AND t.status = 'Open'
GROUP BY c.category_id;

-- 11
SELECT TOP 2 category_id, COUNT(*) AS [ticket_count]
FROM TICKET
GROUP BY category_id
ORDER BY ticket_count DESC, category_id;

-- 12
SELECT c.category_id, COUNT(*) AS [ticket_count]
FROM TICKET_CATEGORY c
JOIN TICKET t ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING COUNT(*) > 1;
-- WHERE runs before GROUP BY and SELECT, so the alias ticket_count doesn't exist yet.
-- HAVING runs after grouping, so it can use COUNT(*).