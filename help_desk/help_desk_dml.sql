CREATE DATABASE HelpDesk;
GO
USE HelpDesk;
GO

CREATE TABLE ROLE (
  role_id INT PRIMARY KEY IDENTITY(1,1),
  role_name VARCHAR(50) UNIQUE,
  description VARCHAR(255),
  created_at DATETIME2
);

CREATE TABLE DEPARTMENT (
  department_id INT PRIMARY KEY IDENTITY(1,1),
  department_name VARCHAR(100) UNIQUE,
  location VARCHAR(100),
  created_at DATETIME2
);

CREATE TABLE USER_TABLE (
  user_id INT PRIMARY KEY IDENTITY(1,1),
  role_id INT,
  department_id INT,
  first VARCHAR(50),
  last VARCHAR(50),
  email VARCHAR(100) UNIQUE,
  password_hash VARCHAR(255),
  phone VARCHAR(20),
  is_active BIT DEFAULT(0),
  created_at DATETIME2,
  FOREIGN KEY (role_id) REFERENCES ROLE(role_id),
  FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);

CREATE TABLE TEAM (
  team_id INT PRIMARY KEY IDENTITY(10,1),
  department_id INT,
  team_name VARCHAR(100) UNIQUE,
  description VARCHAR(255),
  created_at DATETIME2,
  FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);

CREATE TABLE ASSET (
  asset_id INT PRIMARY KEY IDENTITY(200,1),
  asset_tag VARCHAR(50) UNIQUE,
  asset_type VARCHAR(50),
  serial_number VARCHAR(100),
  model VARCHAR(100),
  status VARCHAR(30),
  assigned_to INT,
  purchased_at DATE,
  FOREIGN KEY (assigned_to) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET (
  ticket_id INT PRIMARY KEY IDENTITY(300,1),
  ticket_number VARCHAR(30) UNIQUE,
  requester_id INT,
  team_id INT,
  asset_id INT,
  title VARCHAR(200),
  description VARCHAR(500),
  category VARCHAR(50),
  priority VARCHAR(20),
  status VARCHAR(30),
  created_at DATETIME2,
  updated_at DATETIME2,
  closed_at DATETIME2,
  FOREIGN KEY (requester_id) REFERENCES USER_TABLE(user_id),
  FOREIGN KEY (team_id) REFERENCES TEAM(team_id),
  FOREIGN KEY (asset_id) REFERENCES ASSET(asset_id)
);

CREATE TABLE TEAM_MEMBER (
  team_member_id INT PRIMARY KEY IDENTITY(1,1),
  team_id INT,
  user_id INT,
  team_role VARCHAR(50),
  joined_at DATE,
  is_active BIT DEFAULT(0),
  UNIQUE (team_id, user_id),
  FOREIGN KEY (team_id) REFERENCES TEAM(team_id),
  FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_SLA (
  sla_id INT PRIMARY KEY IDENTITY(400,1),
  ticket_id INT UNIQUE,
  target_response_min INT,
  target_resolution_min INT,
  first_response_at DATETIME2,
  resolved_at DATETIME2,
  breached BIT DEFAULT(0),
  FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id)
);

CREATE TABLE TICKET_ASSIGNMENT (
  assignment_id INT PRIMARY KEY IDENTITY(1,1),
  ticket_id INT,
  technician_id INT,
  assigned_by INT,
  assigned_at DATETIME2,
  responsibility VARCHAR(50),
  status VARCHAR(50),
  UNIQUE (ticket_id, technician_id),
  FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
  FOREIGN KEY (technician_id) REFERENCES USER_TABLE(user_id),
  FOREIGN KEY (assigned_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_COMMENT (
  comment_id INT PRIMARY KEY IDENTITY(1,1),
  ticket_id INT,
  user_id INT,
  content VARCHAR(1000),
  is_internal BIT DEFAULT(0),
  created_at DATETIME2,
  updated_at DATETIME2,
  FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
  FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id)
);

INSERT INTO ROLE (role_name, created_at) VALUES
('Admin', '2026-12-01 09:00'),
('Manager', '2026-12-01 09:00'),
('Technician', '2026-12-01 09:00'),
('Requester', '2026-12-01 09:00');

INSERT INTO DEPARTMENT (department_name, created_at) VALUES
('IT', '2026-12-01 09:00'),
('Finance', '2026-12-01 09:00'),
('HR', '2026-12-01 09:00');

INSERT INTO USER_TABLE (role_id, department_id, first, email, is_active, created_at) VALUES
(2, 1, 'Ana', 'ana@example.com', 1, '2026-12-02 09:00'),
(3, 1, 'Ben', 'ben@example.com', 1, '2026-12-02 09:00'),
(4, 2, 'Cara', 'cara@example.com', 1, '2026-12-02 09:00');

INSERT INTO TEAM (department_id, team_name, created_at) VALUES
(1, 'Network', '2026-12-03 09:00'),
(1, 'Applications', '2026-12-03 09:00');

INSERT INTO TEAM_MEMBER (team_id, user_id, team_role, joined_at, is_active) VALUES
(10, 2, 'Lead', '2026-12-04', 1),
(11, 1, 'Member', '2026-12-04', 1);

INSERT INTO ASSET (asset_tag, asset_type, status, assigned_to) VALUES
('LAP-01', 'Laptop', 'Active', 3),
('MON-02', 'Monitor', 'Active', NULL);

INSERT INTO TICKET (ticket_number, requester_id, team_id, asset_id, title, priority, status, created_at, closed_at) VALUES
('INC-100', 3, 10, 200, 'Laptop cannot connect', 'High', 'Open', '2026-12-28 09:00', NULL),
('REQ-101', 1, 11, NULL, 'Software access', 'Low', 'Closed', '2026-12-26 10:00', '2026-12-27 15:00');

INSERT INTO TICKET_SLA (ticket_id, target_response_min, target_resolution_min, breached) VALUES
(300, 60, 480, 0),
(301, NULL, NULL, 0);

INSERT INTO TICKET_ASSIGNMENT (ticket_id, technician_id, assigned_by, assigned_at, responsibility) VALUES
(300, 2, 1, '2026-12-28 09:10', 'Owner'),
(301, 2, 1, '2026-12-26 10:10', 'Helper');

INSERT INTO TICKET_COMMENT (ticket_id, user_id, content, is_internal, created_at) VALUES
(300, 2, 'Checking the network adapter', 1, '2026-12-28 09:20'),
(300, 3, 'Still not working', 0, '2026-12-28 09:25');


INSERT INTO DEPARTMENT (department_name, created_at)
VALUES ('Support', '2026-12-28 10:00');

INSERT INTO TEAM (department_id, team_name, created_at)
VALUES (4, 'Help Desk', '2026-12-28 10:00');

INSERT INTO USER_TABLE (role_id, department_id, first, email, is_active, created_at)
VALUES (3, 4, 'Dan', 'dan@example.com', 1, '2026-12-28 10:00');

INSERT INTO TEAM_MEMBER (team_id, user_id, team_role, joined_at, is_active)
VALUES (12, 4, 'Member', '2026-12-28', 1);

INSERT INTO ASSET (asset_tag, asset_type, status, assigned_to)
VALUES ('LAP-03', 'Laptop', 'Active', 3);

INSERT INTO TICKET (ticket_number, requester_id, team_id, asset_id, title, priority, status, created_at)
VALUES ('INC-102', 3, 10, 202, 'Slow laptop', 'Medium', 'Open', '2026-12-28 10:30');

INSERT INTO TICKET (ticket_number, requester_id, team_id, asset_id, title, priority, status, created_at)
VALUES ('REQ-103', 3, 11, NULL, 'New account', 'Low', 'Open', '2026-12-28 11:00');

INSERT INTO TICKET_SLA (ticket_id, target_response_min, target_resolution_min, breached)
VALUES (303, 120, 960, 0);

INSERT INTO TICKET_ASSIGNMENT (ticket_id, technician_id, assigned_by, assigned_at, responsibility) VALUES
(302, 2, 1, '2026-12-28 10:40', 'Owner'),
(302, 4, 1, '2026-12-28 10:40', 'Helper');

INSERT INTO TICKET_COMMENT (ticket_id, user_id, content, is_internal, created_at) VALUES
(302, 2, 'Probably needs more memory', 1, '2026-12-28 10:50'),
(302, 2, 'We are looking into it', 0, '2026-12-28 10:55');

SELECT t.ticket_number, t.title, u.first AS requester, tm.team_name
FROM TICKET t
JOIN USER_TABLE u ON u.user_id = t.requester_id
JOIN TEAM tm ON tm.team_id = t.team_id
WHERE t.status = 'Open' AND t.priority = 'High';

SELECT ticket_id, COUNT(*) AS comment_count
FROM TICKET_COMMENT
GROUP BY ticket_id;

SELECT a.asset_id, a.asset_tag
FROM ASSET a
LEFT JOIN TICKET t ON t.asset_id = a.asset_id
WHERE t.ticket_id IS NULL;

SELECT u.first, COUNT(ta.ticket_id) AS ticket_count
FROM USER_TABLE u
JOIN ROLE r ON r.role_id = u.role_id
LEFT JOIN TICKET_ASSIGNMENT ta ON ta.technician_id = u.user_id
WHERE r.role_name = 'Technician'
GROUP BY u.user_id, u.first;

UPDATE TICKET SET status = 'In Progress', updated_at = '2026-12-28 11:30' WHERE ticket_id = 300;
UPDATE TICKET_SLA SET first_response_at = '2026-12-28 09:20' WHERE ticket_id = 300;

DELETE FROM TICKET_COMMENT WHERE ticket_id = 301;
DELETE FROM TICKET_ASSIGNMENT WHERE ticket_id = 301;
DELETE FROM TICKET_SLA WHERE ticket_id = 301;
DELETE FROM TICKET WHERE ticket_id = 301;

BEGIN TRANSACTION;
INSERT INTO TICKET (ticket_number, requester_id, team_id, title, priority, status, created_at)
VALUES ('INC-104', 3, 10, 'Printer offline', 'High', 'Open', '2026-12-28 12:00');
INSERT INTO TICKET_SLA (ticket_id, target_response_min, target_resolution_min, breached)
VALUES (304, 60, 480, 0);
INSERT INTO TICKET_ASSIGNMENT (ticket_id, technician_id, assigned_by, assigned_at, responsibility)
VALUES (304, 2, 1, '2026-12-28 12:05', 'Owner');
COMMIT;
GO

BEGIN TRANSACTION;
UPDATE TICKET SET priority = 'Low' WHERE ticket_id = 304;
INSERT INTO TICKET_ASSIGNMENT (ticket_id, technician_id, assigned_by, assigned_at, responsibility)
VALUES (304, 2, 1, '2026-12-28 12:10', 'Helper');
ROLLBACK;
GO

SELECT ticket_id, priority FROM TICKET WHERE ticket_id = 304;

SELECT * FROM TICKET_ASSIGNMENT WHERE ticket_id = 304;