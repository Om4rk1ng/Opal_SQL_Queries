use DOCMANAGEMENT;

select count(*) as [document_count] from document;

select count(*) as [document_count] from document
where current_version_no > 0;

select count(distinct(created_by)) as [distinct_created_by] from document;

select count(*) as [document],folder_id
from document
group by folder_id;

SELECT MIN(d.current_version_no) AS [min_version], MAX(d.current_version_no) AS [max_version], CAST(AVG(v.version_number * 1.0) AS DECIMAL(10,2)) AS [avg_version]
FROM DOCUMENT d
LEFT JOIN DOCUMENT_VERSION v 
ON v.document_id = d.document_id;

select document_id
from DOCUMENT_VERSION 
group by document_id 
having avg(cast(version_number as decimal(10,2))) > 1; 

select document_id,count(version_number) as [count_ver]
from DOCUMENT_VERSION
where version_number >=2
group by document_id; 

select document_id 
from DOCUMENT_VERSION 
group by document_id
having count(*) > 1;

select folder_id,count(document_id) as [doc_count] 
from document 
group by folder_id
order by doc_count desc;

select f.folder_id, count(d.document_id) as [ticket_count]
from folder f 
left join document d 
on f.folder_id = d.folder_id
where title like 'A%'
group by f.folder_id;

select top 2 folder_id ,count(document_id) as [document_count]
from document 
group by folder_id 
order by folder_id;

SELECT folder_id, COUNT(document_id) AS document_count
FROM DOCUMENT  
GROUP BY folder_id
having COUNT(*) > 0;
 -- the failure due to using alias before reaching select statment in where .
