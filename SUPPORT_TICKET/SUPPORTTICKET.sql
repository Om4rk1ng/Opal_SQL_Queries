CREATE TABLE ROLE (
    role_id     INT PRIMARY KEY IDENTITY(1,1),
    role_name   VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at  DATETIME2 NOT NULL
);

CREATE TABLE USER_TABLE (
    user_id       INT PRIMARY KEY IDENTITY(1,1),
    role_id       INT NOT NULL,
    first         VARCHAR(50) NOT NULL,
    last          VARCHAR(50) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone         VARCHAR(20),
    is_active     BIT NOT NULL DEFAULT 1,
    created_at    DATETIME2 NOT NULL,
    FOREIGN KEY (role_id) REFERENCES ROLE(role_id)
);

CREATE TABLE CUSTOMER_PROFILE (
    profile_id         INT PRIMARY KEY IDENTITY(1,1),
    user_id            INT NOT NULL UNIQUE,
    company_name       VARCHAR(150),
    country            VARCHAR(80),
    preferred_language VARCHAR(30),
    created_at         DATETIME2 NOT NULL,
    FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_CATEGORY (
    category_id        INT PRIMARY KEY IDENTITY(1,1),
    category_name      VARCHAR(100) NOT NULL UNIQUE,
    description        VARCHAR(255),
    parent_category_id INT NULL,
    is_active          BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (parent_category_id) REFERENCES TICKET_CATEGORY(category_id)
);

CREATE TABLE TICKET (
    ticket_id     INT PRIMARY KEY IDENTITY(1,1),
    ticket_number VARCHAR(30) NOT NULL UNIQUE,
    requester_id  INT NOT NULL,
    category_id   INT NOT NULL,
    subject       VARCHAR(150) NOT NULL,
    description   VARCHAR(100),
    channel       VARCHAR(20) NOT NULL DEFAULT 'Web' CHECK (channel IN ('Web', 'Email', 'Phone', 'Chat')),
    priority      VARCHAR(20) NOT NULL DEFAULT 'Medium' CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    status        VARCHAR(30) NOT NULL DEFAULT 'Open' CHECK (status IN ('Open', 'In Progress', 'Resolved', 'Closed')),
    created_at    DATETIME2 NOT NULL,
    updated_at    DATETIME2,
    closed_at     DATETIME2,
    FOREIGN KEY (requester_id) REFERENCES USER_TABLE(user_id),
    FOREIGN KEY (category_id) REFERENCES TICKET_CATEGORY(category_id)
);

CREATE TABLE TICKET_ASSIGNMENT (
    assignment_id  INT PRIMARY KEY IDENTITY(1,1),
    ticket_id      INT NOT NULL UNIQUE,
    agent_id       INT NOT NULL UNIQUE,
    assigned_by    INT NOT NULL,
    assigned_at    DATETIME2 NOT NULL,
    responsibility VARCHAR(50),
    is_active      BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
    FOREIGN KEY (agent_id) REFERENCES USER_TABLE(user_id),
    FOREIGN KEY (assigned_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TAG (
    tag_id      INT PRIMARY KEY IDENTITY(1,1),
    tag_name    VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at  DATETIME2 NOT NULL
);

CREATE TABLE TICKET_TAG (
    ticket_tag_id INT PRIMARY KEY IDENTITY(1,1),
    ticket_id     INT NOT NULL UNIQUE,
    tag_id        INT NOT NULL UNIQUE,
    tagged_by     INT NOT NULL,
    tagged_at     DATETIME2 NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
    FOREIGN KEY (tag_id) REFERENCES TAG(tag_id),
    FOREIGN KEY (tagged_by) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_MESSAGE (
    message_id   INT PRIMARY KEY IDENTITY(1,1),
    ticket_id    INT NOT NULL,
    author_id    INT NOT NULL,
    message_body VARCHAR(100) NOT NULL,
    is_internal  BIT NOT NULL DEFAULT 0,
    created_at   DATETIME2 NOT NULL,
    updated_at   DATETIME2,
    FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),
    FOREIGN KEY (author_id) REFERENCES USER_TABLE(user_id)
);

CREATE TABLE TICKET_ATTACHMENT (
    attachment_id   INT PRIMARY KEY IDENTITY(1,1),
    message_id      INT NOT NULL,
    uploaded_by     INT NOT NULL,
    file_name       VARCHAR(255) NOT NULL,
    file_path       VARCHAR(500) NOT NULL,
    file_type       VARCHAR(50),
    file_size_bytes BIGINT,
    uploaded_at     DATETIME2 NOT NULL,
    FOREIGN KEY (message_id) REFERENCES TICKET_MESSAGE(message_id),
    FOREIGN KEY (uploaded_by) REFERENCES USER_TABLE(user_id)
);