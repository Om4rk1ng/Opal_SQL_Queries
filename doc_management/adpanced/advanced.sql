use DOCMANAGEMENT;

select d.title,f1.folder_name as [parent_folder], f2.folder_name, n.department_name
from document d 
inner join folder f2 on f2.folder_id = d.folder_id
left join folder f1 on  f2.folder_id =  f1.parent_folder_id
inner join department n on n.department_id = f2.department_id;


select permission_level,