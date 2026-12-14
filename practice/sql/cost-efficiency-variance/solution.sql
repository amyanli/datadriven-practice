with base as (
select region, count(distinct svc_name) as svc_cnt
from cloud_costs 
group by 1 
)
,
daily as (
select date_format(bill_date, '%Y-%m') as ym,
TRUNC(a.amount)*1.0/NULLIF(svc_cnt,0) as cost_ratio
  from cloud_costs a
  join base b on a.region = b.region 
),
monthly AS (
    -- Attach the monthly average to each billing line
    SELECT
        ym,
        cost_ratio,
        AVG(cost_ratio) OVER (
            PARTITION BY ym
        ) AS monthly_average
    FROM daily
)

SELECT
    ym,
    ROUND(AVG(cost_ratio), 3) AS actual_ratio,
    ROUND(MAX(monthly_average), 3) AS monthly_average,
    ROUND(
        AVG(ABS(cost_ratio - monthly_average)), 3
    ) AS avg_abs_difference
FROM monthly
GROUP BY ym
ORDER BY ym;
