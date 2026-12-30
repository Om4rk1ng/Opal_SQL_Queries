USE DOCMANAGEMENT;
GO

select d.title, f.folder_name 
from document d, folder f
 where d.folder_id = f.folder_id;

 select d.title, de.department_name, f.folder_name
 from document d, folder f, DEPARTMENT de
 where d.folder_id = f.folder_id and f.department_id = de.department_id;

 select f.folder_name,d.title
 from folder f LEFT JOIN document d
 ON d.folder_id = f.folder_id;

 select f.folder_name,d.title
 from folder f LEFT JOIN document d
 ON d.folder_id = f.folder_id
 where d.document_id is null;

select u.email, s.permission_level
from document_share s right join user_table u
on u.user_id = s.shared_by;

select f.folder_name,d.title
from folder f full outer join document d 
ON d.folder_id = f.folder_id;

select de.department_name, r.role_name 
from DEPARTMENT de cross join role r
order by de.department_name,r.role_name;

select f1.folder_name as [child_folder], f2.folder_name as [parent_folder]
from folder f1 join folder f2
on f1.parent_folder_id = f2.folder_id;

select g.group_name,u.email AS [member_email],gm.group_role
FROM GROUP_MEMBER gm, USER_GROUP g, USER_TABLE u
where g.group_id = gm.group_id and u.user_id = gm.user_id;

select d.title, v.version_number, u.email AS uploader_email, dep.department_name AS uploader_department
from DOCUMENT_VERSION v,DOCUMENT d,user_table u,DEPARTMENT dep
where d.document_id = v.document_id and u.user_id = v.uploaded_by and dep.department_id = u.department_id;

select d.title, recipient.email AS [share_recipient_email], holder.email AS [lock_holder_email]
FROM DOCUMENT d
LEFT JOIN DOCUMENT_SHARE s ON s.document_id = d.document_id
LEFT JOIN USER_TABLE recipient ON recipient.user_id = s.user_id
LEFT JOIN DOCUMENT_LOCK l ON l.document_id = d.document_id
LEFT JOIN USER_TABLE holder ON holder.user_id = l.locked_by;

SELECT d.title, u.email AS share_recipient_email, s.permission_level
FROM DOCUMENT d
LEFT JOIN DOCUMENT_SHARE s ON s.document_id = d.document_id AND s.is_active = 1
LEFT JOIN USER_TABLE u ON u.user_id = s.user_id;