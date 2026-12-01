-- Atividades industriais com nome limpo, nome curto (para gráficos) e nível hierárquico
with base as (
    select distinct atividade_codigo, atividade as atividade_original
    from {{ ref('stg_pimpf_brasil') }}
),

nomes as (
    select
        atividade_codigo,
        atividade_original,
        regexp_replace(atividade_original, '^[0-9.]+\s+', '') as atividade_nome
    from base
),

curtos as (
    select
        *,
        regexp_replace(atividade_nome, '^Fabricação (de |d[oa]s? )?', '') as sem_prefixo
    from nomes
)

select
    atividade_codigo,
    atividade_original,
    atividade_nome,
    split_part(atividade_original, ' ', 1) as cnae,
    case
        when atividade_codigo = '129314' then 'Indústria geral'
        when atividade_codigo in ('129315', '129316') then 'Seção'
        else 'Divisão da transformação'
    end as nivel,
    upper(left(sem_prefixo, 1)) || substr(sem_prefixo, 2) as atividade_curta
from curtos
