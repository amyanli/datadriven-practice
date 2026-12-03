select flag_name, owner, 
case when updated is null or enabled = 1 then 'Yes' else 'No' end as still_enabled,
 CAST(
        (julianday('2026-05-01') - julianday(created)) / 365
        AS INTEGER
    ) AS years_since_creation
from feat_flags
where date_diff('day',created,date('2026-05-01')) > 730
order by 1,2,4 desc, 3
