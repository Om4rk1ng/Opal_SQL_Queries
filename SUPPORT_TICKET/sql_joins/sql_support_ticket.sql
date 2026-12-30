use SUPPORTTICKET;

-- 1
SELECT t.ticket_number, c.category_name
FROM TICKET t
INNER JOIN TICKET_CATEGORY c ON t.category_id = c.category_id
ORDER BY t.ticket_number;

-- 2
SELECT t.ticket_number, u.email AS agent_email, a.responsibility
FROM TICKET t
INNER JOIN TICKET_ASSIGNMENT a ON a.ticket_id = t.ticket_id
INNER JOIN USER_TABLE u ON u.user_id = a.agent_id
ORDER BY t.ticket_number, u.email;

-- 3
SELECT c.category_name, t.ticket_number
FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON t.category_id = c.category_id
ORDER BY c.category_name, t.ticket_number;

-- 4
SELECT c.category_name
FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON t.category_id = c.category_id
WHERE t.ticket_id IS NULL
ORDER BY c.category_name;

-- 5
SELECT g.tag_name, tt.ticket_id
FROM TICKET_TAG tt
RIGHT JOIN TAG g ON g.tag_id = tt.tag_id
ORDER BY g.tag_name, tt.ticket_id;

-- 6
SELECT c.category_name, t.ticket_number
FROM TICKET_CATEGORY c
FULL OUTER JOIN TICKET t ON t.category_id = c.category_id
ORDER BY c.category_name, t.ticket_number;

-- 7
SELECT g.tag_name, r.role_name
FROM TAG g
CROSS JOIN ROLE r
ORDER BY g.tag_name, r.role_name;

-- 8
SELECT child.category_name AS child_category, parent.category_name AS parent_category
FROM TICKET_CATEGORY child
INNER JOIN TICKET_CATEGORY parent ON parent.category_id = child.parent_category_id
ORDER BY parent.category_name, child.category_name;

-- 9
SELECT t.ticket_number, g.tag_name
FROM TICKET_TAG tt
INNER JOIN TICKET t ON t.ticket_id = tt.ticket_id
INNER JOIN TAG g ON g.tag_id = tt.tag_id
ORDER BY t.ticket_number, g.tag_name;

-- 10
SELECT t.ticket_number, u.email AS customer_email, p.company_name, c.category_name
FROM TICKET t
INNER JOIN USER_TABLE u ON u.user_id = t.requester_id
INNER JOIN CUSTOMER_PROFILE p ON p.user_id = u.user_id
INNER JOIN TICKET_CATEGORY c ON c.category_id = t.category_id
ORDER BY t.ticket_number;

-- 11
SELECT m.message_id, t.ticket_number, u.email AS author_email, f.file_name
FROM TICKET_MESSAGE m
INNER JOIN TICKET t ON t.ticket_id = m.ticket_id
INNER JOIN USER_TABLE u ON u.user_id = m.author_id
LEFT JOIN TICKET_ATTACHMENT f ON f.message_id = m.message_id
ORDER BY m.message_id;

-- 12
SELECT t.ticket_number, m.message_id, m.message_body
FROM TICKET t
LEFT JOIN TICKET_MESSAGE m ON m.ticket_id = t.ticket_id AND m.is_internal = 0
ORDER BY t.ticket_number, m.message_id;