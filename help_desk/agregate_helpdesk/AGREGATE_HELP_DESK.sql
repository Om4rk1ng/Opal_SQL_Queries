select count(ticket_id) as [ticket_count] 
from ticket;

select count(ticket_id) 
from ticket 
where status = 'open' 
group by status;

select count(distinct(requester_id)) as [requester_id_count] 
from ticket;

select team_id ,count(ticket_id) as [ticket_count] 
from ticket 
group by team_id 
order by ticket_count;

select min(target_response_min) AS [MIN],MAX(target_response_min) AS [MAX] 
from ticket_sla; 

SELECT TICKET_ID,COUNT(technician_id) 
FROM TICKET_ASSIGNMENT 
GROUP BY TICKET_ID 
HAVING COUNT(*) > 1;

select count(ticket_id) as [ticket_count],team_id 
from ticket 
where priority in('High','critical') 
group by team_id;

select team_id 
from ticket 
group by team_id 
having count(*) > 1;

select team_id,count(ticket_id) as [ticket_count] 
from ticket 
group by team_id 
order by ticket_count desc;

select t.team_id, count(d.ticket_id) as [ticket_count]
from team t 
left join ticket d 
on t.team_id = d.team_id
where status = 'open'
group by t.team_id;

select top 2 team_id 
from ticket 
group by team_id 
order by team_id;

SELECT team_id,count(ticket_id) as [ticket_count]
FROM TICKET
GROUP BY team_id
having COUNT(*) > 1;   -- the failure due to using where with a condition meant for having since where ignores anything that have to do with AGREGATE.
