--============================
--			help desk DQL
--============================

select * from ticket;

select ticket_number as [ticket_no] from ticket order by ticket_no;

select * from ticket where status= 'open';

select * from ticket where status = 'open' and priority = 'high' or priority = 'critical';

select * from ticket where asset_id is null;

select * from ticket where ticket_number like 'INC%';

select * from asset where asset_tag like '%02';

select * from user_table where first like '%a%';

select * from asset where status = 'Active' and assigned_to is null;

select sla_id,target_resolution_min,target_response_min from ticket_sla where breached = 1 and target_resolution_min is not null and target_response_min is not null;

select top 2 * from ticket order by ticket_id desc;

select top 1 * from ticket_sla where target_response_min is not null order by target_response_min asc;