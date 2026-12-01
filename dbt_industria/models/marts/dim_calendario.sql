-- Calendário mensal, de jan/2002 até o último mês da PIM-PF
select
    d::date                     as data,
    extract(year from d)::int   as ano,
    extract(month from d)::int  as mes,
    to_char(d, 'YYYY-MM')       as ano_mes
from generate_series(
    '2002-01-01'::date,
    (select max(data) from {{ ref('stg_pimpf_brasil') }}),
    interval '1 month'
) as d
