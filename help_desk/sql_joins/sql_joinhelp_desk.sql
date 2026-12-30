use helpdesk;

select TICKET.ticket_number, team.team_name 
from ticket TICKET, team TEAM
 where TICKET.team_id = TEAM.team_id;

 select ticket_number as [ticket_no], team_name, department_name
 from ticket t, team n, DEPARTMENT d
 where t.team_id = n.team_id and n.department_id = d.department_id;

 select n.ticket_number as [ticket_no], t.team_name
 from team T LEFT JOIN ticket N 
 ON t.team_id = n.team_id;

 select t.team_name,n.ticket_number as [ticket_no]
 from team T LEFT JOIN ticket N 
 ON t.team_id = n.team_id
 where ticket_number is null;

select u.email, t.technician_id
from ticket_assignment t right join user_table u
on u.user_id = t.technician_id;

select n.team_name,t.ticket_number
from team n full outer join ticket t on n.team_id = t.team_id;

select n.team_name, r.role_name from team n cross join role r
order by n.team_name,r.role_name;

select u1.first as [user_1], u2.first as [user_2],u1.role_id 
from user_table u1 join user_table u2
on u1.role_id = u2.role_id
where u1.user_id < u2.user_id;

select n.team_name,u.email,m.team_role from TEAM_MEMBER m, team n, user_table u
where m.user_id = u.user_id and n.team_id = m.team_id;

select t.ticket_number,n.team_name,u.email as [technician_email],a.responsibility as [assignment_role]
from ticket t,team n,user_table u,TICKET_ASSIGNMENT a
where t.ticket_id = a.ticket_id and t.team_id = n.team_id and a.technician_id = u.user_id;

select t.ticket_number,a.asset_Tag,sla.breached 
from ticket t left join asset a on t.asset_id = a.asset_id left join ticket_sla sla
on t.ticket_id = sla.ticket_id;

select t.ticket_number, c.content as [internal_comment],u.email as [author_email] 
from ticket t 
left join ticket_comment c on t.ticket_id = c.ticket_id 
left join user_table u on c.user_id = u.user_id
where is_internal = 1;