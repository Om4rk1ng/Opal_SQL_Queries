USE SUPPORTTICKET;
GO

SELECT * FROM TICKET;

SELECT company_name AS company_name
FROM CUSTOMER_PROFILE
ORDER BY company_name ASC;

SELECT ticket_number, status
FROM TICKET
WHERE status = 'Open';

SELECT ticket_number, channel
FROM TICKET
WHERE channel IN ('Email', 'Chat');

SELECT category_name
FROM TICKET_CATEGORY
WHERE parent_category_id IS NULL;

SELECT message_id, author_id, message_body, created_at
FROM TICKET_MESSAGE
WHERE ticket_id = 100
ORDER BY created_at ASC;

SELECT message_id, ticket_id, message_body
FROM TICKET_MESSAGE
WHERE is_internal = 1;

SELECT category_name
FROM TICKET_CATEGORY
WHERE category_name LIKE 'L%';

SELECT company_name
FROM CUSTOMER_PROFILE
WHERE company_name LIKE '%e%';

SELECT file_name
FROM TICKET_ATTACHMENT
WHERE file_name LIKE '%.png';

SELECT TOP 2 ticket_number, status
FROM TICKET
ORDER BY ticket_number DESC;

SELECT TOP 3 first
FROM USER_TABLE
ORDER BY first ASC;