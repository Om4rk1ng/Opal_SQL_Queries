SELECT * FROM USER_TABLE;


SELECT folder_name AS folder_name
FROM FOLDER
ORDER BY folder_name ASC;


SELECT folder_name
FROM FOLDER
WHERE parent_folder_id IS NULL;


SELECT folder_name
FROM FOLDER
WHERE department_id = 1;


SELECT title
FROM DOCUMENT
WHERE created_by = 2
ORDER BY title;


SELECT title, current_version_no
FROM DOCUMENT
WHERE current_version_no > 0;

SELECT title
FROM DOCUMENT
WHERE title LIKE 'A%';

SELECT title
FROM DOCUMENT
WHERE title LIKE '%o%';

SELECT first
FROM USER_TABLE
WHERE first LIKE '%n';

SELECT document_id, user_id, permission_level
FROM DOCUMENT_SHARE
WHERE permission_level = 'view'
ORDER BY document_id;

SELECT TOP 2 title, current_version_no
FROM DOCUMENT
ORDER BY current_version_no DESC;

SELECT TOP 1 version_id, document_id, version_number
FROM DOCUMENT_VERSION
WHERE document_id = 200
ORDER BY version_number DESC;