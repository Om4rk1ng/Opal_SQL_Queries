CREATE TABLE ROLE (
 role_id INT PRIMARY KEY IDENTITY(1,1),
 role_name VARCHAR(50) UNIQUE,
 description VARCHAR(255),
 created_at TIMESTAMP);

 CREATE TABLE DEPARTMENT (
 department_id INT PRIMARY KEY IDENTITY(1,1),
 department_name VARCHAR(100) UNIQUE, location VARCHAR(100), created_at
TIMESTAMP);

 CREATE TABLE USER_TABLE (
 user_id INT PRIMARY KEY IDENTITY(1,1),
 role_id INT,
 department_id INT,
 first VARCHAR(50),
 last VARCHAR(50), 
 email VARCHAR(100) UNIQUE,
password_hash VARCHAR(255),
phone VARCHAR(20), 
is_active BIT DEFAULT(0) ,
created_at TIMESTAMP, 
FOREIGN KEY (role_id) REFERENCES ROLE(role_id),
FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id));

 CREATE TABLE USER_GROUP (
 GROUP_id INT PRIMARY KEY IDENTITY(1,1),
 department_id INT,
 GROUP_name VARCHAR(100) UNIQUE,
 description VARCHAR(255),
created_at TIMESTAMP,
FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id));


 CREATE TABLE folder (
 folder_id INT PRIMARY KEY IDENTITY(1,1) ,
 department_id INT,
 parent_folder_id INT NULL,
 created_by INT,
 folder_name
VARCHAR(150),
folder_path VARCHAR(500),
is_public bit default(0),
created_at DATETIME2, updated_at DATETIME2,
FOREIGN KEY (parent_folder_id) REFERENCES folder(folder_id),
FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id),
FOREIGN KEY (created_by) REFERENCES USER_TABLE(USER_ID) );

 CREATE TABLE DOCUMENT (
    document_id        INT PRIMARY KEY IDENTITY(1,1),
    folder_id          INT NOT NULL,
    created_by         INT NOT NULL,
    title              VARCHAR(200) NOT NULL,
    description        VARCHAR(100),
    status             VARCHAR(30) NOT NULL DEFAULT 'Draft' CHECK (status IN ('Draft', 'Published', 'Archived')),
    current_version_no INT NOT NULL DEFAULT 1,
    created_at         DATETIME2 NOT NULL,
    updated_at         DATETIME2,
    FOREIGN KEY (folder_id) REFERENCES folder(folder_id),
    FOREIGN KEY (created_by) REFERENCES USER_TABLE(user_id)
);

 CREATE TABLE group_member (
group_member_id INT PRIMARY KEY IDENTITY(1,1),
group_id INT unique,
user_id INT unique,
group_role VARCHAR(50),
joined_at DATE,
is_active bit default(0),
FOREIGN KEY (group_id) REFERENCES USER_GROUP(group_id),
FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id));

 CREATE TABLE DOCUMENT_VERSION (
 version_id INT PRIMARY KEY IDENTITY(1,1),
  document_id INT UNIQUE,
  uploaded_by INT,
  version_number INT UNIQUE,
  file_name VARCHAR(255),
  file_path VARCHAR(500),
  file_type VARCHAR(50),
  file_size_bytes BIGINT,
checksum VARCHAR(64),
change_note TEXT,
created_at TIMESTAMP,
FOREIGN KEY (document_id) REFERENCES DOCUMENT(document_id),
 FOREIGN KEY (uploaded_by) REFERENCES USER_TABLE(user_id));

 CREATE TABLE DOCUMENT_SHARE (
    share_id         INT PRIMARY KEY IDENTITY(1,1),
    document_id      INT NOT NULL UNIQUE,
    user_id          INT NOT NULL UNIQUE,
    permission_level VARCHAR(20) NOT NULL,
    shared_by        INT NOT NULL,
    shared_at        DATETIME2 NOT NULL,
    expires_at       DATETIME2 NULL,
    is_active        BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (document_id) REFERENCES DOCUMENT(document_id),
    FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id),
    FOREIGN KEY (shared_by) REFERENCES USER_TABLE(user_id));

 CREATE TABLE DOCUMENT_LOCK (
    lock_id     INT PRIMARY KEY IDENTITY(1,1),
    document_id INT NOT NULL UNIQUE,
    locked_by   INT NOT NULL,
    locked_at   DATETIME2 NOT NULL,
    expires_at  DATETIME2 NULL,
    reason      VARCHAR(255),
    FOREIGN KEY (document_id) REFERENCES DOCUMENT(document_id),
    FOREIGN KEY (locked_by) REFERENCES USER_TABLE(user_id)
);