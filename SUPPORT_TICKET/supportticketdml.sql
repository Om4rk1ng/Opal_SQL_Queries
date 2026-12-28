-- =====================================================
-- RESET AND CREATE THE DATABASE
-- =====================================================
USE master;
GO
IF DB_ID('SupportTicket') IS NOT NULL
BEGIN
  ALTER DATABASE SupportTicket SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE SupportTicket;
END
GO
CREATE DATABASE SupportTicket;
GO
USE SupportTicket;
GO

-- =====================================================
-- TABLES
-- =====================================================
CREATE TABLE ROLE (
  role_id INT PRIMARY KEY IDENTITY(1,1),
  role_name VARCHAR(50) UNIQUE,
  description VARCHAR(255),
  created_at DATETIME2
);

CREATE TABLE USER_TABLE (
  user_id INT PRIMARY KEY IDENTITY(1,1),
  role_id INT,
  first VARCHAR(50),
  last VARCHAR(50),
  email VARCHAR(100) UNIQUE,
  password_hash VARCHAR(255),
  phone VARCHAR(20),
  is_active BIT DEFAULT 1,
  created_at DATETIME2,
  FOREIGN KEY (role_id) REFERENCES ROLE(role_id)
);

CREATE TABLE CUSTOMER_PROFILE (
  profile_id INT PRIMARY KEY IDENTITY(10,1),
  user_id INT UNIQUE,
  company_name VARCHAR(150),
  country VARCHAR(80),
  preferred_language VARCHAR(30),
  created_at DATETIME2,
  FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_CATEGORY (
  category_id INT PRIMARY KEY IDENTITY(1,1),
  category_name VARCHAR(100) UNIQUE,
  description VARCHAR(255),
  parent_category_id INT,
  is_active BIT DEFAULT 1,
  FOREIGN KEY (parent_category_id) REFERENCES TICKET_CATEGORY(category_id)
);

CREATE TABLE TICKET (
  ticket_id INT PRIMARY KEY IDENTITY(100,1),
  ticket_number VARCHAR(30) UNIQUE,
  requester_id INT,
  category_id INT,
  subject VARCHAR(150),
  description VARCHAR(100),
  channel VARCHAR(20) DEFAULT 'Web' CHECK (channel IN ('Web', 'Email', 'Phone', 'Chat')),
  priority VARCHAR(20) DEFAULT 'Medium' CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
  status VARCHAR(30) DEFAULT 'Open' CHECK (status IN ('Open', 'In Progress', 'Resolved', 'Closed')),
  created_at DATETIME2,
  updated_at DATETIME2,
  closed_at DATETIME2,
  FOREIGN KEY (requester_id) REFERENCES USER_TABLE(user_id),
  FOREIGN KEY (category_id) REFERENCES TICKET_CATEGORY(category_id)
);

CREATE TABLE TICKET_ASSIGNMENT (
  assignment_id INT PRIMARY KEY IDENTITY(1,1),
  ticket_id INT,
  agent_id INT,
  assigned_by INT,
  assigned_at DATETIME2,
  responsibility VARCHAR(50),
  is_active BIT DEFAULT 1,
  UNIQUE (ticket_id, agent_id),
  FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
  FOREIGN KEY (agent_id) REFERENCES USER_TABLE(user_id),
  FOREIGN KEY (assigned_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TAG (
  tag_id INT PRIMARY KEY IDENTITY(1,1),
  tag_name VARCHAR(50) UNIQUE,
  description VARCHAR(255),
  created_at DATETIME2
);

CREATE TABLE TICKET_TAG (
  ticket_tag_id INT PRIMARY KEY IDENTITY(1,1),
  ticket_id INT,
  tag_id INT,
  tagged_by INT,
  tagged_at DATETIME2,
  UNIQUE (ticket_id, tag_id),
  FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
  FOREIGN KEY (tag_id) REFERENCES TAG(tag_id),
  FOREIGN KEY (tagged_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_MESSAGE (
  message_id INT PRIMARY KEY IDENTITY(1,1),
  ticket_id INT,
  author_id INT,
  message_body VARCHAR(100),
  is_internal BIT DEFAULT 0,
  created_at DATETIME2,
  updated_at DATETIME2,
  FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
  FOREIGN KEY (author_id) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_ATTACHMENT (
  attachment_id INT PRIMARY KEY IDENTITY(1,1),
  message_id INT,
  uploaded_by INT,
  file_name VARCHAR(255),
  file_path VARCHAR(500),
  file_type VARCHAR(50),
  file_size_bytes BIGINT,
  uploaded_at DATETIME2,
  FOREIGN KEY (message_id) REFERENCES TICKET_MESSAGE(message_id),
  FOREIGN KEY (uploaded_by) REFERENCES USER_TABLE(user_id)
);
GO

-- =====================================================
-- SAMPLE RECORDS
-- =====================================================
INSERT INTO ROLE (role_name, created_at) VALUES
('Admin', '2026-12-01 09:00'),
('Agent', '2026-12-01 09:00'),
('Customer', '2026-12-01 09:00');

INSERT INTO USER_TABLE (role_id, first, email, is_active, created_at) VALUES
(2, 'Ana', 'ana@example.com', 1, '2026-12-02 09:00'),
(2, 'Ben', 'ben@example.com', 1, '2026-12-02 09:00'),
(3, 'Cara', 'cara@example.com', 1, '2026-12-02 09:00'),
(3, 'Dan', 'dan@example.com', 1, '2026-12-02 09:00');

INSERT INTO CUSTOMER_PROFILE (user_id, company_name, created_at) VALUES
(3, 'Acme', '2026-12-02 10:00'),
(4, 'Globex', '2026-12-02 10:00');

INSERT INTO TICKET_CATEGORY (category_name, parent_category_id) VALUES ('Billing', NULL);
INSERT INTO TICKET_CATEGORY (category_name, parent_category_id) VALUES ('Invoice', 1);
INSERT INTO TICKET_CATEGORY (category_name, parent_category_id) VALUES ('Technical', NULL);

INSERT INTO TICKET (ticket_number, requester_id, category_id, subject, channel, priority, status, created_at, closed_at) VALUES
('T-100', 3, 2, 'Wrong amount on invoice', 'Email', 'High', 'Open', '2026-12-20 09:00', NULL),
('T-101', 4, 3, 'App does not load', 'Web', 'Medium', 'Closed', '2026-12-20 10:00', NULL);

INSERT INTO TICKET_ASSIGNMENT (ticket_id, agent_id, assigned_by, assigned_at, responsibility) VALUES
(100, 1, 1, '2026-12-20 09:30', 'Owner'),
(101, 2, 1, '2026-12-20 10:30', 'Owner');

INSERT INTO TAG (tag_name, created_at) VALUES
('urgent', '2026-12-01 09:00'),
('billing', '2026-12-01 09:00'),
('vip', '2026-12-01 09:00');

INSERT INTO TICKET_TAG (ticket_id, tag_id, tagged_by, tagged_at) VALUES
(100, 1, 1, '2026-12-20 09:35'),
(100, 2, 1, '2026-12-20 09:35'),
(101, 3, 2, '2026-12-20 10:35');

INSERT INTO TICKET_MESSAGE (ticket_id, author_id, message_body, is_internal, created_at) VALUES
(100, 3, 'The invoice total is wrong', 0, '2026-12-20 09:05'),
(100, 1, 'Checking with the billing team', 1, '2026-12-20 09:40');

INSERT INTO TICKET_ATTACHMENT (message_id, uploaded_by, file_name, file_path, uploaded_at) VALUES
(1, 3, 'invoice.pdf', '/files/invoice.pdf', '2026-12-20 09:05'),
(2, 1, 'notes.txt', '/files/notes.txt', '2026-12-20 09:40');
GO

-- =====================================================
-- TASKS 1-7: INSERTS
-- =====================================================

-- TASK 1: customer user (5) and their profile (12)
INSERT INTO USER_TABLE (role_id, first, email, is_active, created_at)
VALUES (3, 'Eve', 'eve@example.com', 1, '2026-12-28 09:00');

INSERT INTO CUSTOMER_PROFILE (user_id, company_name, created_at)
VALUES (5, 'Initech', '2026-12-28 09:00');

-- TASK 2: parent category (4), then a child category (5)
INSERT INTO TICKET_CATEGORY (category_name, parent_category_id) VALUES ('Account', NULL);
INSERT INTO TICKET_CATEGORY (category_name, parent_category_id) VALUES ('Login', 4);

-- TASK 3: ticket (102) with requester and category
INSERT INTO TICKET (ticket_number, requester_id, category_id, subject, channel, priority, status, created_at)
VALUES ('T-102', 5, 5, 'Cannot log in', 'Chat', 'High', 'Open', '2026-12-28 10:00');

-- A ticket (103) with no agents and no tags, to test tasks 8 and 9
INSERT INTO TICKET (ticket_number, requester_id, category_id, subject, channel, priority, status, created_at)
VALUES ('T-103', 3, 3, 'Page is slow', 'Phone', 'Low', 'Open', '2026-12-28 10:10');

-- TASK 4: two agents on one ticket
INSERT INTO TICKET_ASSIGNMENT (ticket_id, agent_id, assigned_by, assigned_at, responsibility) VALUES
(102, 1, 1, '2026-12-28 10:15', 'Owner'),
(102, 2, 1, '2026-12-28 10:15', 'Helper');

-- TASK 5: tag (4) linked to two tickets
INSERT INTO TAG (tag_name, created_at) VALUES ('follow-up', '2026-12-28 10:20');

INSERT INTO TICKET_TAG (ticket_id, tag_id, tagged_by, tagged_at) VALUES
(100, 4, 1, '2026-12-28 10:25'),
(102, 4, 1, '2026-12-28 10:25');

-- TASK 6: public message (3) and internal message (4)
INSERT INTO TICKET_MESSAGE (ticket_id, author_id, message_body, is_internal, created_at) VALUES
(102, 5, 'My password is not accepted', 0, '2026-12-28 10:30'),
(102, 1, 'Account may be locked', 1, '2026-12-28 10:40');

-- TASK 7: attachment on message 3, uploaded by Eve
INSERT INTO TICKET_ATTACHMENT (message_id, uploaded_by, file_name, file_path, uploaded_at)
VALUES (3, 5, 'error.png', '/files/error.png', '2026-12-28 10:30');
GO

-- =====================================================
-- TASKS 8-10: REPORTS
-- =====================================================

-- TASK 8: tickets with requester email, category name and agent count
SELECT t.ticket_number, u.email AS requester_email, c.category_name, COUNT(ta.agent_id) AS agent_count
FROM TICKET t
JOIN USER_TABLE u ON u.user_id = t.requester_id
JOIN TICKET_CATEGORY c ON c.category_id = t.category_id
LEFT JOIN TICKET_ASSIGNMENT ta ON ta.ticket_id = t.ticket_id
GROUP BY t.ticket_number, u.email, c.category_name
ORDER BY t.ticket_number;

-- TASK 9: tag count per ticket. LEFT JOIN keeps tickets with 0 tags
SELECT t.ticket_number, COUNT(tt.tag_id) AS tag_count
FROM TICKET t
LEFT JOIN TICKET_TAG tt ON tt.ticket_id = t.ticket_id
GROUP BY t.ticket_number
ORDER BY t.ticket_number;

-- TASK 10: messages for ticket 102, oldest first
SELECT m.message_id, u.first AS author, m.message_body, m.is_internal, m.created_at
FROM TICKET_MESSAGE m
JOIN USER_TABLE u ON u.user_id = m.author_id
WHERE m.ticket_id = 102
ORDER BY m.created_at;
GO

-- =====================================================
-- TASK 11: UPDATE
-- =====================================================

-- Set closed_at on closed tickets that don't have it (1 row: T-101)
UPDATE TICKET SET closed_at = '2026-12-28 11:00', updated_at = '2026-12-28 11:00'
WHERE status = 'Closed' AND closed_at IS NULL;

SELECT ticket_number, status, closed_at FROM TICKET WHERE status = 'Closed';
GO

-- =====================================================
-- TASK 12: TRANSACTIONS
-- =====================================================

-- Everything works, so COMMIT (ticket 104)
BEGIN TRANSACTION;
INSERT INTO TICKET (ticket_number, requester_id, category_id, subject, channel, priority, status, created_at)
VALUES ('T-104', 4, 1, 'Refund request', 'Email', 'Medium', 'Open', '2026-12-28 12:00');
INSERT INTO TICKET_ASSIGNMENT (ticket_id, agent_id, assigned_by, assigned_at, responsibility)
VALUES (104, 2, 1, '2026-12-28 12:05', 'Owner');
INSERT INTO TICKET_TAG (ticket_id, tag_id, tagged_by, tagged_at)
VALUES (104, 2, 2, '2026-12-28 12:05');
COMMIT;
GO

-- The same tag is linked twice, so it fails and we ROLLBACK (ticket 105)
-- EXPECTED ERROR: Violation of UNIQUE KEY constraint
BEGIN TRANSACTION;
INSERT INTO TICKET (ticket_number, requester_id, category_id, subject, channel, priority, status, created_at)
VALUES ('T-105', 4, 1, 'Test ticket', 'Web', 'Low', 'Open', '2026-12-28 12:30');
INSERT INTO TICKET_ASSIGNMENT (ticket_id, agent_id, assigned_by, assigned_at, responsibility)
VALUES (105, 1, 1, '2026-12-28 12:35', 'Owner');
INSERT INTO TICKET_TAG (ticket_id, tag_id, tagged_by, tagged_at)
VALUES (105, 1, 1, '2026-12-28 12:35');
INSERT INTO TICKET_TAG (ticket_id, tag_id, tagged_by, tagged_at)
VALUES (105, 1, 1, '2026-12-28 12:40');
ROLLBACK;
GO

-- Proof: only T-104 is there
SELECT ticket_id, ticket_number, subject FROM TICKET WHERE ticket_number IN ('T-104', 'T-105');
GO
