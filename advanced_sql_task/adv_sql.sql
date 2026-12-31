USE SUPPORTTICKET;
GO

SELECT t.ticket_id,
       COUNT(DISTINCT tt.tag_id) AS tag_count,
       COUNT(DISTINCT m.message_id) AS message_count,
       COUNT(DISTINCT a.attachment_id) AS attachment_count
FROM TICKET t
LEFT JOIN TICKET_TAG tt ON tt.ticket_id = t.ticket_id
LEFT JOIN TICKET_MESSAGE m ON m.ticket_id = t.ticket_id
LEFT JOIN TICKET_ATTACHMENT a ON a.message_id = m.message_id
GROUP BY t.ticket_id
ORDER BY t.ticket_id;

SELECT ticket_id
FROM TICKET_MESSAGE
GROUP BY ticket_id
HAVING COUNT(CASE WHEN is_internal = 0 THEN 1 END) >= 2
   AND COUNT(CASE WHEN is_internal = 1 THEN 1 END) >= 1
ORDER BY ticket_id;

SELECT t.category_id, t.ticket_id, t.status, g.total
FROM TICKET t
JOIN (
  SELECT category_id, MAX(ticket_id) AS latest_id, COUNT(*) AS total
  FROM TICKET
  GROUP BY category_id
) g ON g.latest_id = t.ticket_id
ORDER BY t.category_id;


SELECT c.category_id,
       COUNT(DISTINCT t.ticket_id) AS open_tickets,
       COUNT(m.message_id) AS messages
FROM TICKET_CATEGORY c
LEFT JOIN TICKET t ON t.category_id = c.category_id AND t.status = 'Open'
LEFT JOIN TICKET_MESSAGE m ON m.ticket_id = t.ticket_id
GROUP BY c.category_id
ORDER BY open_tickets DESC, c.category_id;

 D-- Defects in the original query:
-- 1. Alias scope: WHERE runs before SELECT, so open_tickets does not exist yet. I removed it.
-- 2. Filter placement: status = 'Open' in WHERE removes categories with no open tickets.
--    In ON, every category stays.
-- 3. Fan-out: a ticket with 3 messages becomes 3 rows, so it was counted 3 times.
--    COUNT(DISTINCT t.ticket_id) counts it once.
-- 4. Counting choice: COUNT(*) counts joined rows, so both columns were the same and
--    empty categories would show 1. COUNT(column) ignores NULLs and gives 0.
--===============================================================
USE DOCMANAGEMENT;
GO

SELECT d.document_id,
       COUNT(DISTINCT v.version_id) AS version_count,
       COUNT(DISTINCT s.share_id) AS active_share_count,
       COUNT(DISTINCT l.lock_id) AS lock_count
FROM DOCUMENT d
LEFT JOIN DOCUMENT_VERSION v ON v.document_id = d.document_id
LEFT JOIN DOCUMENT_SHARE s ON s.document_id = d.document_id AND s.is_active = 1
LEFT JOIN DOCUMENT_LOCK l ON l.document_id = d.document_id
GROUP BY d.document_id
ORDER BY d.document_id;

SELECT document_id
FROM DOCUMENT_VERSION
GROUP BY document_id
HAVING COUNT(*) > 1
   AND COUNT(DISTINCT uploaded_by) > 1
ORDER BY document_id;

SELECT v.document_id, v.version_number, v.uploaded_by, g.total
FROM DOCUMENT_VERSION v
JOIN (
  SELECT document_id, MAX(version_number) AS latest_version, COUNT(*) AS total
  FROM DOCUMENT_VERSION
  GROUP BY document_id
) g ON g.document_id = v.document_id AND g.latest_version = v.version_number
ORDER BY v.document_id;

SELECT f.folder_id,
       COUNT(DISTINCT v.document_id) AS versioned_docs,
       CASE WHEN SUM(v.file_size_bytes) IS NULL THEN 0
            ELSE SUM(v.file_size_bytes) / 1024 END AS total_kb
FROM FOLDER f
LEFT JOIN DOCUMENT d ON d.folder_id = f.folder_id
LEFT JOIN DOCUMENT_VERSION v ON v.document_id = d.document_id
GROUP BY f.folder_id
ORDER BY total_kb DESC, f.folder_id;

-- Defects in the original query:
-- 1. Alias scope: WHERE runs before SELECT, so total_kb does not exist yet. I removed it.
-- 2. Filter placement: size > 0 in WHERE removes folders with no versions, because their
--    size is NULL. I removed it so every folder stays.
-- 3. Fan-out: joining DOCUMENT_SHARE repeats each version once per share, so SUM was too high.
--    Shares are not needed here, so I removed that join.
-- 4. Counting choice: COUNT(*) counts joined rows, not documents.
--    COUNT(DISTINCT v.document_id) counts each versioned document once.
-- 5. NULL handling: SUM returns NULL for folders with no versions, so CASE shows 0.
--======================================================================

USE HelpDesk;
GO

SELECT t.ticket_id,
       COUNT(DISTINCT a.technician_id) AS assignee_count,
       COUNT(DISTINCT c.comment_id) AS comment_count
FROM TICKET t
LEFT JOIN TICKET_ASSIGNMENT a ON a.ticket_id = t.ticket_id
LEFT JOIN TICKET_COMMENT c ON c.ticket_id = t.ticket_id
GROUP BY t.ticket_id
ORDER BY t.ticket_id;

SELECT t.team_id
FROM TICKET t
LEFT JOIN TICKET_SLA s ON s.ticket_id = t.ticket_id
GROUP BY t.team_id
HAVING COUNT(CASE WHEN t.status = 'Open' THEN 1 END) >= 2
   AND COUNT(CASE WHEN s.breached = 1 THEN 1 END) >= 1
ORDER BY t.team_id;

SELECT t.team_id, t.ticket_id, t.priority, g.total
FROM TICKET t
JOIN (
  SELECT team_id, MAX(ticket_id) AS latest_id, COUNT(*) AS total
  FROM TICKET
  GROUP BY team_id
) g ON g.latest_id = t.ticket_id
ORDER BY t.team_id;

SELECT m.team_id,
       COUNT(DISTINCT t.ticket_id) AS open_tickets,
       COUNT(c.comment_id) AS comments
FROM TEAM m
LEFT JOIN TICKET t ON t.team_id = m.team_id AND t.status = 'Open'
LEFT JOIN TICKET_COMMENT c ON c.ticket_id = t.ticket_id
GROUP BY m.team_id
ORDER BY open_tickets DESC, m.team_id;

-- Defects in the original query:
-- 1. Alias scope: WHERE runs before SELECT, so open_tickets does not exist yet. I removed it.
-- 2. Filter placement: status = 'Open' in WHERE removes teams with no open tickets.
--    In ON, every team stays.
-- 3. Fan-out: a ticket with 3 comments becomes 3 rows, so it was counted 3 times.
--    COUNT(DISTINCT t.ticket_id) counts it once.
-- 4. Counting choice: COUNT(*) counts joined rows, so both columns were the same and
--    empty teams would show 1. COUNT(column) ignores NULLs and gives 0.