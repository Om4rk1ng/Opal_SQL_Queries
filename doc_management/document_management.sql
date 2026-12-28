-- TABLES
-- =====================================================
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

CREATE TABLE USER_GROUP (
  group_id INT PRIMARY KEY IDENTITY(10,1),
  department_id INT,
  group_name VARCHAR(100) UNIQUE,
  description VARCHAR(255),
  created_at DATETIME2,
  FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);

CREATE TABLE FOLDER (
  folder_id INT PRIMARY KEY IDENTITY(100,1),
  department_id INT,
  parent_folder_id INT,
  created_by INT,
  folder_name VARCHAR(150),
  folder_path VARCHAR(500),
  is_public BIT DEFAULT(0),
  created_at DATETIME2,
  updated_at DATETIME2,
  FOREIGN KEY (parent_folder_id) REFERENCES FOLDER(folder_id),
  FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id),
  FOREIGN KEY (created_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE DOCUMENT (
  document_id INT PRIMARY KEY IDENTITY(200,1),
  folder_id INT,
  created_by INT,
  title VARCHAR(200),
  description VARCHAR(100),
  status VARCHAR(30) DEFAULT 'Draft' CHECK (status IN ('Draft', 'Published', 'Archived')),
  current_version_no INT DEFAULT 1,
  created_at DATETIME2,
  updated_at DATETIME2,
  FOREIGN KEY (folder_id) REFERENCES FOLDER(folder_id),
  FOREIGN KEY (created_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE GROUP_MEMBER (
  group_member_id INT PRIMARY KEY IDENTITY(1,1),
  group_id INT,
  user_id INT,
  group_role VARCHAR(50),
  joined_at DATE,
  is_active BIT DEFAULT(0),
  UNIQUE (group_id, user_id),
  FOREIGN KEY (group_id) REFERENCES USER_GROUP(group_id),
  FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE DOCUMENT_VERSION (
  version_id INT PRIMARY KEY IDENTITY(300,1),
  document_id INT,
  uploaded_by INT,
  version_number INT,
  file_name VARCHAR(255),
  file_path VARCHAR(500),
  file_type VARCHAR(50),
  file_size_bytes BIGINT,
  checksum VARCHAR(64),
  change_note TEXT,
  created_at DATETIME2,
  UNIQUE (document_id, version_number),
  FOREIGN KEY (document_id) REFERENCES DOCUMENT(document_id),
  FOREIGN KEY (uploaded_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE DOCUMENT_SHARE (
  share_id INT PRIMARY KEY IDENTITY(1,1),
  document_id INT,
  user_id INT,
  permission_level VARCHAR(20),
  shared_by INT,
  shared_at DATETIME2,
  expires_at DATETIME2,
  is_active BIT DEFAULT 1,
  UNIQUE (document_id, user_id),
  FOREIGN KEY (document_id) REFERENCES DOCUMENT(document_id),
  FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id),
  FOREIGN KEY (shared_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE DOCUMENT_LOCK (
  lock_id INT PRIMARY KEY IDENTITY(400,1),
  document_id INT UNIQUE,
  locked_by INT,
  locked_at DATETIME2,
  expires_at DATETIME2,
  reason VARCHAR(255),
  FOREIGN KEY (document_id) REFERENCES DOCUMENT(document_id),
  FOREIGN KEY (locked_by) REFERENCES USER_TABLE(user_id)
);
GO


-- SAMPLE RECORDS
-- =====================================================
INSERT INTO ROLE (role_name, created_at) VALUES
('Admin', '2026-12-01 09:00'),
('Manager', '2026-12-01 09:00'),
('Viewer', '2026-12-01 09:00');

INSERT INTO DEPARTMENT (department_name, created_at) VALUES
('Finance', '2026-12-01 09:00'),
('IT', '2026-12-01 09:00');

INSERT INTO USER_TABLE (role_id, department_id, first, email, is_active, created_at) VALUES
(1, 2, 'Ana', 'ana@example.com', 1, '2026-12-02 09:00'),
(2, 1, 'Ben', 'ben@example.com', 1, '2026-12-02 09:00'),
(3, 1, 'Cara', 'cara@example.com', 1, '2026-12-02 09:00');

INSERT INTO USER_GROUP (department_id, group_name, created_at) VALUES
(1, 'Finance', '2026-12-03 09:00'),
(1, 'Auditors', '2026-12-03 09:00');

INSERT INTO GROUP_MEMBER (group_id, user_id, group_role, joined_at, is_active) VALUES
(10, 2, 'Lead', '2026-12-04', 1),
(11, 3, 'Member', '2026-12-04', 1);

INSERT INTO FOLDER (department_id, parent_folder_id, created_by, folder_name, folder_path, created_at)
VALUES (1, NULL, 2, 'Reports', '/Reports', '2026-12-04 09:00');
INSERT INTO FOLDER (department_id, parent_folder_id, created_by, folder_name, folder_path, created_at)
VALUES (1, 100, 2, '2026', '/Reports/2026', '2026-12-04 09:10');
INSERT INTO FOLDER (department_id, parent_folder_id, created_by, folder_name, folder_path, created_at)
VALUES (2, NULL, 1, 'Policies', '/Policies', '2026-12-04 09:20');

INSERT INTO DOCUMENT (folder_id, created_by, title, status, current_version_no, created_at) VALUES
(101, 2, 'Annual Report', 'Published', 2, '2026-12-05 09:00'),
(102, 1, 'IT Policy', 'Draft', 1, '2026-12-05 10:00');

INSERT INTO DOCUMENT_VERSION (document_id, uploaded_by, version_number, file_name, checksum, created_at) VALUES
(200, 2, 1, 'annual_report_v1.pdf', 'abc', '2026-12-05 09:00'),
(200, 2, 2, 'annual_report_v2.pdf', 'def', '2026-12-10 09:00');

INSERT INTO DOCUMENT_SHARE (document_id, user_id, permission_level, shared_by, shared_at, expires_at, is_active) VALUES
(200, 3, 'view', 2, '2026-12-11 09:00', NULL, 1),
(201, 2, 'edit', 1, '2026-12-11 09:00', NULL, 1);

INSERT INTO DOCUMENT_LOCK (document_id, locked_by, locked_at, expires_at, reason)
VALUES (201, 2, '2026-12-20 09:00', NULL, 'Editing');
GO


-- TASKS 1-6: INSERTS
-- =====================================================

-- TASK 1: department (3), user (4), group (12), group member
INSERT INTO DEPARTMENT (department_name, created_at) VALUES ('HR', '2026-12-28 09:00');

INSERT INTO USER_TABLE (role_id, department_id, first, email, is_active, created_at)
VALUES (3, 3, 'Dan', 'dan@example.com', 1, '2026-12-28 09:00');

INSERT INTO USER_GROUP (department_id, group_name, created_at)
VALUES (3, 'HR Team', '2026-12-28 09:00');

INSERT INTO GROUP_MEMBER (group_id, user_id, group_role, joined_at, is_active)
VALUES (12, 4, 'Member', '2026-12-28', 1);

-- TASK 2: root folder (103), then a child folder (104) inside it
INSERT INTO FOLDER (department_id, parent_folder_id, created_by, folder_name, folder_path, created_at)
VALUES (3, NULL, 4, 'Staff', '/Staff', '2026-12-28 09:30');
INSERT INTO FOLDER (department_id, parent_folder_id, created_by, folder_name, folder_path, created_at)
VALUES (3, 103, 4, 'Guides', '/Staff/Guides', '2026-12-28 09:35');

-- TASK 3: document (202) in the child folder
INSERT INTO DOCUMENT (folder_id, created_by, title, status, current_version_no, created_at)
VALUES (104, 4, 'Employee Handbook', 'Draft', 1, '2026-12-28 10:00');

-- TASK 4: two versions, then update the document to match the latest (1 row)
INSERT INTO DOCUMENT_VERSION (document_id, uploaded_by, version_number, file_name, checksum, created_at) VALUES
(202, 4, 1, 'handbook_v1.pdf', 'ghi', '2026-12-28 10:05'),
(202, 4, 2, 'handbook_v2.pdf', 'jkl', '2026-12-28 10:30');

UPDATE DOCUMENT SET current_version_no = 2, updated_at = '2026-12-28 10:30' WHERE document_id = 202;

-- TASK 5: share it with two users
INSERT INTO DOCUMENT_SHARE (document_id, user_id, permission_level, shared_by, shared_at, expires_at, is_active) VALUES
(202, 2, 'edit', 4, '2026-12-28 10:40', NULL, 1),
(202, 3, 'view', 4, '2026-12-28 10:40', NULL, 1);

-- An expired share, to prove that task 10 leaves it out
INSERT INTO DOCUMENT_SHARE (document_id, user_id, permission_level, shared_by, shared_at, expires_at, is_active)
VALUES (201, 3, 'view', 1, '2026-12-06 09:00', '2026-12-10 09:00', 1);

-- TASK 6: lock the document
INSERT INTO DOCUMENT_LOCK (document_id, locked_by, locked_at, expires_at, reason)
VALUES (202, 4, '2026-12-28 11:00', NULL, 'Updating');
GO

-- TASKS 7-11: REPORTS
-- =====================================================

-- TASK 7: folder hierarchy. LEFT JOIN keeps root folders, which have no parent
SELECT child.folder_id, child.folder_name, parent.folder_name AS parent_folder, child.folder_path
FROM FOLDER child
LEFT JOIN FOLDER parent ON parent.folder_id = child.parent_folder_id
ORDER BY child.folder_path;

-- TASK 8: documents with folder name and version count
SELECT d.document_id, d.title, f.folder_name, COUNT(v.version_id) AS version_count
FROM DOCUMENT d
JOIN FOLDER f ON f.folder_id = d.folder_id
LEFT JOIN DOCUMENT_VERSION v ON v.document_id = d.document_id
GROUP BY d.document_id, d.title, f.folder_name
ORDER BY d.document_id;

-- TASK 9: latest version of each document
SELECT d.title, v.version_number, v.checksum
FROM DOCUMENT d
JOIN DOCUMENT_VERSION v ON v.document_id = d.document_id
WHERE v.version_number = (
  SELECT MAX(v2.version_number)
  FROM DOCUMENT_VERSION v2
  WHERE v2.document_id = d.document_id
)
ORDER BY d.title;

-- TASK 10: documents shared with Cara (user 3), active and not expired
SELECT d.title, s.permission_level, u.first AS shared_by
FROM DOCUMENT_SHARE s
JOIN DOCUMENT d ON d.document_id = s.document_id
JOIN USER_TABLE u ON u.user_id = s.shared_by
WHERE s.user_id = 3
  AND s.is_active = 1
  AND (s.expires_at IS NULL OR s.expires_at > SYSDATETIME())
ORDER BY d.title;

-- TASK 11: current locks and their owners
SELECT d.title, u.first AS locked_by, l.locked_at, l.expires_at, l.reason
FROM DOCUMENT_LOCK l
JOIN DOCUMENT d ON d.document_id = l.document_id
JOIN USER_TABLE u ON u.user_id = l.locked_by
WHERE l.expires_at IS NULL OR l.expires_at > SYSDATETIME()
ORDER BY d.title;
GO

-- =====================================================
-- TASK 12: TRANSACTIONS
-- =====================================================


BEGIN TRANSACTION;
INSERT INTO DOCUMENT (folder_id, created_by, title, status, current_version_no, created_at)
VALUES (104, 4, 'Leave Policy', 'Draft', 1, '2026-12-28 12:00');
INSERT INTO DOCUMENT_VERSION (document_id, uploaded_by, version_number, file_name, checksum, created_at)
VALUES (203, 4, 1, 'leave_policy_v1.pdf', 'mno', '2026-12-28 12:00');
INSERT INTO DOCUMENT_SHARE (document_id, user_id, permission_level, shared_by, shared_at, expires_at, is_active)
VALUES (203, 2, 'view', 4, '2026-12-28 12:05', NULL, 1);
COMMIT;
GO


BEGIN TRANSACTION;
INSERT INTO DOCUMENT (folder_id, created_by, title, status, current_version_no, created_at)
VALUES (104, 4, 'Test Document', 'Draft', 1, '2026-12-28 12:30');
INSERT INTO DOCUMENT_VERSION (document_id, uploaded_by, version_number, file_name, checksum, created_at)
VALUES (204, 4, 1, 'test_v1.pdf', 'pqr', '2026-12-28 12:30');
INSERT INTO DOCUMENT_VERSION (document_id, uploaded_by, version_number, file_name, checksum, created_at)
VALUES (204, 4, 1, 'test_v1_again.pdf', 'stu', '2026-12-28 12:35');
ROLLBACK;
GO

SELECT document_id, title FROM DOCUMENT WHERE title IN ('Leave Policy', 'Test Document');
GO
