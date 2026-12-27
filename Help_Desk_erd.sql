CREATE TABLE ROLE (
 role_id INT PRIMARY KEY IDENTITY(1,1), role_name VARCHAR(50) UNIQUE, description VARCHAR(255), created_at TIMESTAMP);

 CREATE TABLE DEPARTMENT (
 department_id INT PRIMARY KEY IDENTITY(1,1), department_name VARCHAR(100) UNIQUE, location VARCHAR(100), created_at
TIMESTAMP);

 CREATE TABLE USER_TABLE (
 user_id INT PRIMARY KEY IDENTITY(1,1),role_id INT, department_id INT, first VARCHAR(50),last VARCHAR(50), email VARCHAR(100) UNIQUE,
password_hash VARCHAR(255), phone VARCHAR(20), is_active BIT DEFAULT(0) , created_at
TIMESTAMP, FOREIGN KEY (role_id) REFERENCES ROLE(role_id),FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id));

 CREATE TABLE TEAM (
 team_id INT PRIMARY KEY IDENTITY(1,1), department_id INT, team_name VARCHAR(100) UNIQUE, description VARCHAR(255),
created_at TIMESTAMP, FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id));

 CREATE TABLE ASSET (
 asset_id INT PRIMARY KEY IDENTITY(1,1),asset_tag VARCHAR(50) unique, asset_type VARCHAR(50), serial_number
VARCHAR(100), model VARCHAR(100), status VARCHAR(30), assigned_to INT NULL,
purchased_at DATE,FOREIGN KEY (assigned_to) REFERENCES USER_TABLE(user_id));

 CREATE TABLE TICKET (
 ticket_id INT PRIMARY KEY IDENTITY(1,1),ticket_number VARCHAR(30) unique, requester_id INT, team_id INT, asset_id INT NULL,
title varchar ,description varchar, category varchar,priority varchar,status VARCHAR, created_at DATETIME2 ,updated_at DATETIME2,closed_at DATETIME2, FOREIGN KEY (requester_id) REFERENCES USER_TABLE(user_id),FOREIGN KEY (asset_id) REFERENCES asset(asset_id),FOREIGN KEY (team_id) REFERENCES team(team_id) );

 CREATE TABLE TEAM_MEMBER (
 team_member_id INT PRIMARY KEY IDENTITY(1,1), team_id INT unique, user_id INT unique, team_role VARCHAR(50), joined_at DATE,
is_active bit default(0), FOREIGN KEY (team_id) REFERENCES team(team_id), FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id));

 CREATE TABLE TICKET_SLA (
 sla_id INT PRIMARY KEY IDENTITY(1,1), ticket_id INT unique, target_response_min INT, target_resolution_min INT, first_response_at DATETIME2 NULL,
resolved_at DATETIME2 NULL, breached bit default(0) ,FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id));

 CREATE TABLE TICKET_ASSIGNMENT (
assignment_id INT PRIMARY KEY IDENTITY(1,1),ticket_id INT unique, technician_id INT unique, assigned_by INT unique, assigned_at DATETIME2,
responsibility VARCHAR(50),status VARCHAR(50),FOREIGN KEY (technician_id) REFERENCES USER_TABLE(user_id),FOREIGN KEY (assigned_by) REFERENCES USER_TABLE(user_id),FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id));

 CREATE TABLE TICKET_COMMENT (
 comment_id INT PRIMARY KEY IDENTITY(1,1), ticket_id INT, user_id INT, content TEXT, is_internal bit default(0), created_at DATETIME2,
updated_at DATETIME2,FOREIGN KEY (user_id) REFERENCES USER_TABLE(user_id),FOREIGN KEY (ticket_id) REFERENCES ticket(ticket_id));